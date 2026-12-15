extends RefCounted
class_name EnemyAiService

const DEFAULT_MOVE_SPEED := 2.0

var enemies: Dictionary = {}

func register_enemy(enemy_id: int, position: Vector3, move_speed := DEFAULT_MOVE_SPEED, damage := 0.0, attack_range := 2.5, attack_interval := 1.0) -> void:
	enemies[enemy_id] = {
		"position": position,
		"move_speed": maxf(move_speed, 0.0),
		"damage": maxf(damage, 0.0),
		"attack_range": maxf(attack_range, 0.0),
		"attack_interval": maxf(attack_interval, 0.01),
		"last_attack": -INF
	}

func unregister_enemy(enemy_id: int) -> void:
	enemies.erase(enemy_id)

func position_for(enemy_id: int) -> Vector3:
	return enemies.get(enemy_id, {}).get("position", Vector3.ZERO)

func target_for(enemy_id: int, player_positions: Dictionary):
	return _nearest_player(enemy_id, player_positions)

func tick(player_positions: Dictionary, delta: float, now_seconds: float = 0.0, damage_service = null) -> Array[Dictionary]:
	var events: Array[Dictionary] = []
	for enemy_id in enemies:
		var target_id = target_for(enemy_id, player_positions)
		if target_id == null:
			continue
		var enemy: Dictionary = enemies[enemy_id]
		var current_position: Vector3 = enemy["position"]
		var target_position: Vector3 = player_positions[target_id]
		var distance := current_position.distance_to(target_position)
		if distance > 0.01:
			var step := minf(distance, float(enemy["move_speed"]) * maxf(delta, 0.0))
			enemy["position"] = current_position.move_toward(target_position, step)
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
				"target_id": target_id
			})
		if not attack.is_empty():
			attack["type"] = "attack" if damage_service != null else "enemy_damage"
			events.append(attack)
	return events

func _nearest_player(enemy_id: int, player_positions: Dictionary):
	if player_positions.is_empty() or not enemies.has(enemy_id):
		return null
	var nearest_id = null
	var nearest_distance := INF
	var origin: Vector3 = enemies[enemy_id]["position"]
	for player_id in player_positions:
		var distance := origin.distance_to(player_positions[player_id])
		if distance < nearest_distance - 0.0001 or (is_equal_approx(distance, nearest_distance) and (nearest_id == null or int(player_id) < int(nearest_id))):
			nearest_distance = distance
			nearest_id = player_id
	return nearest_id
