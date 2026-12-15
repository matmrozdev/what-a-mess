extends RefCounted
class_name SnapshotReconciliation

const DEFAULT_SMOOTHING_SPEED := 14.0

var current_position := Vector3.ZERO
var target_position := Vector3.ZERO
var last_sequence := -1
var smoothing_speed: float
var connected := true
var initialized := false

func _init(speed := DEFAULT_SMOOTHING_SPEED) -> void:
	smoothing_speed = maxf(speed, 0.0)

func apply_snapshot(sequence: int, server_position: Vector3) -> bool:
	if not connected or sequence <= last_sequence:
		return false
	last_sequence = sequence
	target_position = server_position
	if not initialized:
		current_position = server_position
		initialized = true
	return true

func advance(delta: float) -> Vector3:
	if not initialized:
		return current_position
	var blend := clampf(maxf(delta, 0.0) * smoothing_speed, 0.0, 1.0)
	current_position = current_position.lerp(target_position, blend)
	return current_position

func mark_disconnected() -> void:
	connected = false

func reconcile_after_reconnect(sequence: int, server_position: Vector3) -> bool:
	if sequence < last_sequence:
		return false
	connected = true
	last_sequence = sequence
	current_position = server_position
	target_position = server_position
	initialized = true
	return true

func distance_from_server() -> float:
	return current_position.distance_to(target_position)
