extends RefCounted
class_name MovementService

var player_positions: Dictionary = {}
var player_speeds: Dictionary = {}

func register_player(player_id: int, position := Vector3.ZERO, speed := MovementRules.DEFAULT_SPEED) -> void:
	player_positions[player_id] = MovementRules.clamp_to_arena(position)
	player_speeds[player_id] = maxf(speed, 0.0)

func unregister_player(player_id: int) -> void:
	player_positions.erase(player_id)
	player_speeds.erase(player_id)

func set_player_speed(player_id: int, speed: float) -> bool:
	if not player_speeds.has(player_id):
		return false
	player_speeds[player_id] = maxf(speed, 0.0)
	return true

func apply_intent(player_id: int, intent: Vector2, delta: float) -> bool:
	if not player_positions.has(player_id):
		return false
	player_positions[player_id] = MovementRules.next_position(
		player_positions[player_id], intent, delta, player_speeds[player_id]
	)
	return true

func position_for(player_id: int) -> Vector3:
	return player_positions.get(player_id, Vector3.ZERO)

func player_ids() -> Array:
	return player_positions.keys()
