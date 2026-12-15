extends RefCounted
class_name EnemyAiService

const DEFAULT_MOVE_SPEED := 2.0
const MAX_ACTIVE_ENEMIES := 120
const DEFAULT_UPDATE_BUDGET := 64
const TARGET_SWITCH_HYSTERESIS := 1.0
const EnemyCatalogScript = preload("res://shared/features/enemies/enemy_catalog.gd")

var enemies: Dictionary = {}
var update_budget := DEFAULT_UPDATE_BUDGET
var update_cursor := 0
var tick_count := 0
var last_update_count := 0

const ARCHETYPE_PROFILES := {
	"normal": {
		"move_speed": 2.0,
		"attack_range": 1.5,
		"attack_interval": 1.0,
		"behavior": "chase"
	},
	"jumping": {
		"move_speed": 3.5,
		"attack_range": 1.25,
		"attack_interval": 1.25,
		"behavior": "leap"
	},
	"giant": {
		"move_speed": 0.9,
		"attack_range": 2.5,
		"attack_interval": 1.8,
		"behavior": "heavy_chase"
	},
	"archer": {
		"move_speed": 1.75,
		"attack_range": 8.0,
		"attack_interval": 1.5,
		"preferred_range": 5.0,
		"behavior": "ranged"
	}
}


func set_update_budget(max_updates: int) -> void:
	update_budget = clampi(max_updates, 1, MAX_ACTIVE_ENEMIES)

func register_enemy(enemy_id: int, position: Vector3, move_speed := DEFAULT_MOVE_SPEED, damage := 0.0, attack_range := 2.5, attack_interval := 1.0) -> bool:
	if not enemies.has(enemy_id) and enemies.size() >= MAX_ACTIVE_ENEMIES:
		return false
	enemies[enemy_id] = {
		"position": MovementRules.clamp_to_arena(position),
		"move_speed": maxf(move_speed, 0.0),
		"damage": maxf(damage, 0.0),
		"attack_range": maxf(attack_range, 0.0),
		"attack_interval": maxf(attack_interval, 0.01),
		"last_attack": -INF,
		"target_id": null,
		"behavior": "chase",
		"preferred_range": 0.0,
		"archetype": "normal"
	}
	return true

func register_enemy_archetype(
		enemy_id: int,
		family: String,
		variant: String,
		position: Vector3,
		overrides := {}
	) -> bool:
	var definition: Dictionary = EnemyCatalogScript.definition(family, variant)
	if definition.is_empty() or not ARCHETYPE_PROFILES.has(variant):
		return false
	var profile: Dictionary = ARCHETYPE_PROFILES[variant].duplicate(true)
	profile["damage"] = float(definition["damage"])
	profile["family"] = family
	profile["variant"] = variant
	profile["archetype"] = variant
	for key in overrides:
		profile[key] = overrides[key]
	return _register_profile(enemy_id, position, profile)

func profile_for_archetype(variant: String) -> Dictionary:
	return ARCHETYPE_PROFILES.get(variant, {}).duplicate(true)

func unregister_enemy(enemy_id: int) -> void:
	enemies.erase(enemy_id)
	if enemies.is_empty():
		update_cursor = 0

func reset_runtime() -> void:
	enemies.clear()
	update_cursor = 0
	tick_count = 0
	last_update_count = 0

func position_for(enemy_id: int) -> Vector3:
	return enemies.get(enemy_id, {}).get("position", Vector3.ZERO)

func target_for(enemy_id: int, player_positions: Dictionary):
	if not enemies.has(enemy_id):
		return null
	var enemy: Dictionary = enemies[enemy_id]
	var target_id = _locked_target(enemy, player_positions)
	enemy["target_id"] = target_id
	enemies[enemy_id] = enemy
	return target_id

func tick(player_positions: Dictionary, delta: float, now_seconds: float = 0.0, damage_service = null) -> Array[Dictionary]:
	var events: Array[Dictionary] = []
	var enemy_ids := enemies.keys()
	enemy_ids.sort()
	var scheduled_ids := _scheduled_enemy_ids(enemy_ids)
	last_update_count = scheduled_ids.size()
	tick_count += 1
	for enemy_id in scheduled_ids:
		var target_id = target_for(enemy_id, player_positions)
		if target_id == null:
			continue
		var enemy: Dictionary = enemies[enemy_id]
		var current_position: Vector3 = enemy["position"]
		var target_position: Vector3 = player_positions[target_id]
		var distance := current_position.distance_to(target_position)
		var movement_direction := Vector3.ZERO
		var moving_toward_target := true
		if str(enemy.get("behavior", "chase")) == "ranged" and distance < float(enemy.get("preferred_range", 5.0)):
			movement_direction = current_position - target_position
			moving_toward_target = false
		elif distance > 0.01:
			movement_direction = target_position - current_position
		if movement_direction.length() > 0.01:
			var speed_multiplier := 2.0 if str(enemy.get("behavior", "")) == "leap" else 1.0
			var available_distance := distance if moving_toward_target else movement_direction.length()
			var step := minf(available_distance, float(enemy["move_speed"]) * speed_multiplier * maxf(delta, 0.0))
			enemy["position"] = MovementRules.clamp_to_arena(current_position + movement_direction.normalized() * step)
			enemies[enemy_id] = enemy
			if damage_service != null:
				damage_service.set_enemy_position(enemy_id, enemy["position"])
		var attack: Dictionary = {}
		if damage_service != null:
			attack = damage_service.try_attack(enemy_id, int(target_id), target_position, now_seconds)
		else:
			var attack_ready := now_seconds >= float(enemy["last_attack"]) + float(enemy["attack_interval"])
			var in_range: bool = enemy["position"].distance_to(target_position) <= float(enemy["attack_range"])
			if attack_ready and in_range:
				enemy["last_attack"] = now_seconds
				enemies[enemy_id] = enemy
				attack = {"enemy_id": enemy_id, "player_id": int(target_id), "damage": float(enemy["damage"])}
		if damage_service != null:
			events.append({
				"type": "state",
				"enemy_id": enemy_id,
				"position": enemy["position"],
				"target_id": target_id,
				"archetype": enemy.get("archetype", "normal"),
				"behavior": enemy.get("behavior", "chase")
			})
		if not attack.is_empty():
			attack["type"] = "attack" if damage_service != null else "enemy_damage"
			events.append(attack)
	return events

func performance_stats() -> Dictionary:
	return {
		"active_enemies": enemies.size(),
		"max_active_enemies": MAX_ACTIVE_ENEMIES,
		"update_budget": update_budget,
		"updates_last_tick": last_update_count,
		"skipped_last_tick": maxi(enemies.size() - last_update_count, 0),
		"tick_count": tick_count
	}

func _nearest_player(enemy_id: int, player_positions: Dictionary):
	if player_positions.is_empty() or not enemies.has(enemy_id):
		return null
	var nearest_id = null
	var nearest_distance := INF
	var origin: Vector3 = enemies[enemy_id]["position"]
	for player_id in player_positions:
		var distance := origin.distance_squared_to(player_positions[player_id])
		if distance < nearest_distance - 0.0001 or (is_equal_approx(distance, nearest_distance) and (nearest_id == null or int(player_id) < int(nearest_id))):
			nearest_distance = distance
			nearest_id = player_id
	return nearest_id

func _locked_target(enemy: Dictionary, player_positions: Dictionary):
	if player_positions.is_empty():
		return null
	var nearest_id = _nearest_player_from_position(enemy["position"], player_positions)
	var current_id = enemy.get("target_id", null)
	if current_id == null or not player_positions.has(current_id):
		return nearest_id
	if nearest_id == current_id:
		return current_id
	var current_distance: float = enemy["position"].distance_to(player_positions[current_id])
	var nearest_distance: float = enemy["position"].distance_to(player_positions[nearest_id])
	if nearest_distance + TARGET_SWITCH_HYSTERESIS < current_distance:
		return nearest_id
	return current_id

func _nearest_player_from_position(origin: Vector3, player_positions: Dictionary):
	var nearest_id = null
	var nearest_distance := INF
	for player_id in player_positions:
		var distance := origin.distance_squared_to(player_positions[player_id])
		if distance < nearest_distance - 0.0001 or (is_equal_approx(distance, nearest_distance) and (nearest_id == null or _sort_key(player_id) < _sort_key(nearest_id))):
			nearest_distance = distance
			nearest_id = player_id
	return nearest_id

func _register_profile(enemy_id: int, position: Vector3, profile: Dictionary) -> bool:
	if not enemies.has(enemy_id) and enemies.size() >= MAX_ACTIVE_ENEMIES:
		return false
	enemies[enemy_id] = {
		"position": MovementRules.clamp_to_arena(position),
		"move_speed": maxf(float(profile.get("move_speed", DEFAULT_MOVE_SPEED)), 0.0),
		"damage": maxf(float(profile.get("damage", 0.0)), 0.0),
		"attack_range": maxf(float(profile.get("attack_range", 2.5)), 0.0),
		"attack_interval": maxf(float(profile.get("attack_interval", 1.0)), 0.01),
		"last_attack": -INF,
		"target_id": null,
		"behavior": str(profile.get("behavior", "chase")),
		"preferred_range": maxf(float(profile.get("preferred_range", 0.0)), 0.0),
		"archetype": str(profile.get("archetype", "normal")),
		"family": str(profile.get("family", "")),
		"variant": str(profile.get("variant", ""))
	}
	return true

func _scheduled_enemy_ids(enemy_ids: Array) -> Array:
	if enemy_ids.is_empty():
		return []
	update_cursor %= enemy_ids.size()
	var count := mini(update_budget, enemy_ids.size())
	var scheduled: Array = []
	for offset in count:
		scheduled.append(enemy_ids[(update_cursor + offset) % enemy_ids.size()])
	update_cursor = (update_cursor + count) % enemy_ids.size()
	return scheduled

func _sort_key(value: Variant) -> String:
	return "" if value == null else str(value)
