extends RefCounted
class_name EnemyDamageService

const DEFAULT_ATTACK_RANGE := 2.5
const DEFAULT_ATTACK_INTERVAL := 1.0

var enemies: Dictionary = {}

func register_enemy(enemy_id: int, position: Vector3, damage: float, attack_range := DEFAULT_ATTACK_RANGE, attack_interval := DEFAULT_ATTACK_INTERVAL) -> void:
	enemies[enemy_id] = {
		"position": position,
		"damage": maxf(damage, 0.0),
		"range": maxf(attack_range, 0.0),
		"interval": maxf(attack_interval, 0.01),
		"last_attack": -INF
	}

func tick(player_positions: Dictionary, now_seconds: float) -> Array[Dictionary]:
	var events: Array[Dictionary] = []
	for enemy_id in enemies:
		var enemy: Dictionary = enemies[enemy_id]
		if now_seconds < float(enemy["last_attack"]) + float(enemy["interval"]):
			continue
		for player_id in player_positions:
			var player_position: Vector3 = player_positions[player_id]
			if player_position.distance_to(enemy["position"]) > float(enemy["range"]):
				continue
			enemy["last_attack"] = now_seconds
			enemies[enemy_id] = enemy
			events.append({
			"enemy_id": enemy_id,
			"player_id": player_id,
			"damage": float(enemy["damage"])
		})
			break
	return events
