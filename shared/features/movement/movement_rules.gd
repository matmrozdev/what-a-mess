extends RefCounted
class_name MovementRules

const DEFAULT_SPEED := 5.0
const ARENA_HALF_EXTENT := 25.0
const MAX_INTENT_LENGTH := 1.0

static func sanitize_intent(intent: Vector2) -> Vector2:
	if not is_finite(intent.x) or not is_finite(intent.y):
		return Vector2.ZERO
	return intent.limit_length(MAX_INTENT_LENGTH)

static func velocity_from_intent(intent: Vector2, speed := DEFAULT_SPEED) -> Vector3:
	var safe_intent := sanitize_intent(intent)
	return Vector3(safe_intent.x, 0.0, safe_intent.y) * maxf(speed, 0.0)

static func next_position(position: Vector3, intent: Vector2, delta: float, speed := DEFAULT_SPEED) -> Vector3:
	var safe_delta := clampf(delta, 0.0, 0.25)
	var next := position + velocity_from_intent(intent, speed) * safe_delta
	return clamp_to_arena(next)

static func clamp_to_arena(position: Vector3) -> Vector3:
	return Vector3(
		clampf(position.x, -ARENA_HALF_EXTENT, ARENA_HALF_EXTENT),
		position.y,
		clampf(position.z, -ARENA_HALF_EXTENT, ARENA_HALF_EXTENT)
	)

