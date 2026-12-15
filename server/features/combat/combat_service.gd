extends RefCounted
class_name CombatService

var enemies: Dictionary = {}
var last_attack_seconds: Dictionary = {}

func register_enemy(enemy_id: int, hp: float, resistance := 0.0) -> void:
	enemies[enemy_id] = {"hp": maxf(hp, 0.0), "resistance": maxf(resistance, 0.0)}

func register_player(player_id: int) -> void:
	last_attack_seconds[player_id] = -INF

func unregister_player(player_id: int) -> void:
	last_attack_seconds.erase(player_id)

func unregister_enemy(enemy_id: int) -> void:
	enemies.erase(enemy_id)

func state_for(enemy_id: int) -> Dictionary:
	return enemies.get(enemy_id, {}).duplicate(true)

func try_basic_attack(player_id: int, enemy_id: int, family: String, stats: Dictionary, now_seconds: float, attacker_position = null, enemy_position = null, skill_id := "") -> Dictionary:
	if not last_attack_seconds.has(player_id) or not enemies.has(enemy_id):
		return {"accepted": false, "reason": "unknown_actor_or_target"}
	if not WeaponRules.is_supported_family(family):
		return {"accepted": false, "reason": "invalid_weapon_family"}
	var resolved_skill := str(skill_id)
	if not resolved_skill.is_empty():
		if not WeaponRules.is_supported_skill(resolved_skill):
			return {"accepted": false, "reason": "invalid_skill"}
		if not WeaponRules.is_skill_compatible(family, resolved_skill):
			return {"accepted": false, "reason": "incompatible_skill"}
	else:
		resolved_skill = WeaponRules.default_skill(family)
	if attacker_position != null and enemy_position != null:
		var distance: float = attacker_position.distance_to(enemy_position)
		if distance > WeaponRules.basic_range(family):
			return {"accepted": false, "reason": "out_of_range", "distance": distance}
	var cooldown := CooldownRules.effective_cooldown(
		WeaponRules.basic_cooldown(family), float(stats.get("cooldown_reduction_percent", 0.0))
	)
	if not AttackRules.can_attack(now_seconds, last_attack_seconds[player_id], cooldown):
		return {"accepted": false, "reason": "cooldown"}
	var enemy: Dictionary = enemies[enemy_id]
	if float(enemy["hp"]) <= 0.0:
		return {"accepted": false, "reason": "enemy_defeated"}
	var result := AttackRules.hit_result(
		enemy_id,
		enemy["hp"],
		WeaponRules.basic_damage(family, stats),
		enemy["resistance"]
	)
	if result["damage"] <= 0.0:
		return {"accepted": false, "reason": "invalid_damage"}
	last_attack_seconds[player_id] = now_seconds
	enemy["hp"] = result["remaining_hp"]
	enemies[enemy_id] = enemy
	result["accepted"] = true
	result["skill_id"] = resolved_skill
	return result
