extends RefCounted
class_name CombatService

const StatusRulesScript = preload("res://shared/features/effects/status_rules.gd")
const ReactionRulesScript = preload("res://shared/features/effects/reaction_rules.gd")
const RuneRulesScript = preload("res://shared/features/effects/rune_rules.gd")
const RelicRulesScript = preload("res://shared/features/effects/relic_rules.gd")
const EquipmentRulesScript = preload("res://shared/features/loot/equipment_rules.gd")
const WeaponConditionRulesScript = preload("res://shared/features/loot/weapon_condition_rules.gd")
const WeaponSkillRarityRulesScript = preload("res://shared/features/loot/weapon_skill_rarity_rules.gd")
const MAX_RETAINED_REACTIONS := 16

var enemies: Dictionary = {}
var last_attack_seconds: Dictionary = {}
var last_attack_ticks: Dictionary = {}
var enemy_effects: Dictionary = {}
var player_loadouts: Dictionary = {}

func register_enemy(enemy_id: int, hp: float, resistance := 0.0) -> void:
	enemies[enemy_id] = {"hp": maxf(hp, 0.0), "resistance": maxf(resistance, 0.0)}
	enemy_effects[enemy_id] = {"statuses": {}, "elements": {}, "reactions": []}

func register_player(player_id: int) -> void:
	last_attack_seconds[player_id] = -INF
	last_attack_ticks[player_id] = -1
	player_loadouts[player_id] = {"weapon": {}, "skill_id": "", "rune_id": "", "relic_id": ""}

func unregister_player(player_id: int) -> void:
	last_attack_seconds.erase(player_id)
	last_attack_ticks.erase(player_id)
	player_loadouts.erase(player_id)

func equip_weapon(player_id: int, item: Dictionary) -> Dictionary:
	if not last_attack_seconds.has(player_id):
		return {"accepted": false, "reason": "unknown_player"}
	if not EquipmentRulesScript.is_valid_weapon(item):
		return {"accepted": false, "reason": "invalid_weapon"}
	if not WeaponConditionRulesScript.can_equip(str(item.get("condition", "pristine"))):
		return {"accepted": false, "reason": "broken_item"}
	if not WeaponSkillRarityRulesScript.is_valid_generated_skill(item):
		return {"accepted": false, "reason": "invalid_weapon_skill"}
	player_loadouts[player_id]["weapon"] = item.duplicate(true)
	return {"accepted": true, "item_id": str(item.get("id", "")), "modifiers": EquipmentRulesScript.modifiers_for(item)}

func equip_skill(player_id: int, skill_id: String) -> Dictionary:
	if not last_attack_seconds.has(player_id):
		return {"accepted": false, "reason": "unknown_player"}
	var family := str(player_loadouts[player_id].get("weapon", {}).get("family", ""))
	var equipped_weapon: Dictionary = player_loadouts[player_id].get("weapon", {})
	if family.is_empty() or not WeaponSkillRarityRulesScript.can_equip_skill(equipped_weapon, skill_id):
		return {"accepted": false, "reason": "incompatible_skill"}
	player_loadouts[player_id]["skill_id"] = skill_id
	return {"accepted": true, "skill_id": skill_id}

func loadout_for(player_id: int) -> Dictionary:
	return player_loadouts.get(player_id, {}).duplicate(true)

func restore_loadout(player_id: int, snapshot: Dictionary) -> bool:
	if not last_attack_seconds.has(player_id) or snapshot.is_empty():
		return false
	player_loadouts[player_id] = snapshot.duplicate(true)
	return true

func unregister_enemy(enemy_id: int) -> void:
	enemies.erase(enemy_id)
	enemy_effects.erase(enemy_id)

func reset_runtime() -> void:
	enemies.clear()
	enemy_effects.clear()
	for player_id in last_attack_seconds:
		last_attack_seconds[player_id] = -INF
		last_attack_ticks[player_id] = -1

func equip_rune(player_id: int, rune_id: String) -> Dictionary:
	if not last_attack_seconds.has(player_id):
		return {"accepted": false, "reason": "unknown_player"}
	var result := RuneRulesScript.insert(str(player_loadouts[player_id].get("rune_id", "")), rune_id)
	if bool(result.get("accepted", false)):
		player_loadouts[player_id]["rune_id"] = str(result["rune_id"])
	return result

func equip_relic(player_id: int, relic_id: String) -> Dictionary:
	if not last_attack_seconds.has(player_id):
		return {"accepted": false, "reason": "unknown_player"}
	if relic_id.is_empty() or not RelicRulesScript.can_equip(str(player_loadouts[player_id].get("relic_id", ""))):
		return {"accepted": false, "reason": "relic_slot_occupied"}
	player_loadouts[player_id]["relic_id"] = relic_id
	return {"accepted": true, "relic_id": relic_id}

func effect_state_for(enemy_id: int) -> Dictionary:
	return enemy_effects.get(enemy_id, {}).duplicate(true)

func tick_effects(delta: float) -> void:
	for enemy_id in enemy_effects:
		var effects: Dictionary = enemy_effects[enemy_id]
		effects["statuses"] = StatusRulesScript.tick(effects.get("statuses", {}), delta)
		var reactions: Array = effects.get("reactions", [])
		if reactions.size() > MAX_RETAINED_REACTIONS:
			reactions = reactions.slice(reactions.size() - MAX_RETAINED_REACTIONS)
		effects["reactions"] = reactions
		enemy_effects[enemy_id] = effects

func state_for(enemy_id: int) -> Dictionary:
	return enemies.get(enemy_id, {}).duplicate(true)

func try_basic_attack(player_id: int, enemy_id: int, family: String, stats: Dictionary, now_seconds: float, attacker_position = null, enemy_position = null, skill_id := "", client_tick := -1) -> Dictionary:
	if not last_attack_seconds.has(player_id) or not enemies.has(enemy_id):
		return {"accepted": false, "reason": "unknown_actor_or_target"}
	if int(client_tick) >= 0 and int(client_tick) <= int(last_attack_ticks.get(player_id, -1)):
		return {"accepted": false, "reason": "duplicate_request"}
	var loadout: Dictionary = player_loadouts.get(player_id, {})
	var equipped_weapon: Dictionary = loadout.get("weapon", {})
	if not equipped_weapon.is_empty():
		family = str(equipped_weapon.get("family", ""))
	if not WeaponRules.is_supported_family(family):
		return {"accepted": false, "reason": "invalid_weapon_family"}
	var resolved_skill := str(skill_id)
	var equipped_skill := str(loadout.get("skill_id", ""))
	if not equipped_skill.is_empty():
		resolved_skill = equipped_skill
	if not resolved_skill.is_empty():
		if not WeaponRules.is_supported_skill(resolved_skill):
			return {"accepted": false, "reason": "invalid_skill"}
		if not WeaponRules.is_skill_compatible(family, resolved_skill):
			return {"accepted": false, "reason": "incompatible_skill"}
	else:
		var equipped_skill_rarity := str(equipped_weapon.get("skill_rarity", ""))
		if not equipped_weapon.is_empty() and equipped_skill_rarity == WeaponSkillRarityRulesScript.SKILL_NONE:
			resolved_skill = ""
		else:
			resolved_skill = WeaponRules.default_skill(family)
	if attacker_position != null and enemy_position != null:
		var distance: float = attacker_position.distance_to(enemy_position)
		if distance > WeaponRules.basic_range(family):
			return {"accepted": false, "reason": "out_of_range", "distance": distance}
	var attack_stats := stats.duplicate(true)
	var equipment_modifiers := EquipmentRulesScript.modifiers_for(equipped_weapon)
	for modifier in equipment_modifiers:
		attack_stats[modifier] = float(attack_stats.get(modifier, 0.0)) + float(equipment_modifiers[modifier])
	var cooldown := CooldownRules.effective_cooldown(
		WeaponRules.basic_cooldown(family), float(attack_stats.get("cooldown_reduction_percent", 0.0))
	)
	if not AttackRules.can_attack(now_seconds, last_attack_seconds[player_id], cooldown):
		return {"accepted": false, "reason": "cooldown"}
	var enemy: Dictionary = enemies[enemy_id]
	if float(enemy["hp"]) <= 0.0:
		return {"accepted": false, "reason": "enemy_defeated"}
	if str(player_loadouts.get(player_id, {}).get("relic_id", "")) == "relic-might":
		attack_stats["damage_percent"] = float(attack_stats.get("damage_percent", 0.0)) + 10.0
	var result := AttackRules.hit_result(
		enemy_id,
		enemy["hp"],
		WeaponRules.basic_damage(family, attack_stats),
		enemy["resistance"]
	)
	if result["damage"] <= 0.0:
		return {"accepted": false, "reason": "invalid_damage"}
	last_attack_seconds[player_id] = now_seconds
	if int(client_tick) >= 0:
		last_attack_ticks[player_id] = int(client_tick)
	enemy["hp"] = result["remaining_hp"]
	enemies[enemy_id] = enemy
	result["accepted"] = true
	result["skill_id"] = resolved_skill
	_apply_combat_effects(enemy_id, player_id, resolved_skill, result)
	return result

func _apply_combat_effects(enemy_id: int, player_id: int, skill_id: String, result: Dictionary) -> void:
	var effects: Dictionary = enemy_effects.get(enemy_id, {"statuses": {}, "elements": {}, "reactions": []})
	var element := _element_for_skill(skill_id)
	if str(player_loadouts.get(player_id, {}).get("rune_id", "")) == "rune-fire":
		element = "fire"
	if element.is_empty():
		enemy_effects[enemy_id] = effects
		return
	for previous_element in effects["elements"]:
		var reaction := ReactionRulesScript.reaction_for(str(previous_element), element)
		if not reaction.is_empty():
			effects["reactions"].append(reaction)
			result["reaction"] = reaction
	effects["elements"][element] = true
	if element == "fire":
		effects["statuses"] = StatusRulesScript.apply_status(effects["statuses"], "burning", result["damage"] * 0.1, 3.0)
	elif element == "ice":
		effects["statuses"] = StatusRulesScript.apply_status(effects["statuses"], "chilled", 1.0, 2.0)
	enemy_effects[enemy_id] = effects

func _element_for_skill(skill_id: String) -> String:
	match skill_id:
		"fire_bolt", "nova", "arcane_burst":
			return "fire"
		"ice_bolt":
			return "ice"
		"volley":
			return "lightning"
		"slash", "spin", "thrust", "cleave":
			return "impact"
		_:
			return ""
