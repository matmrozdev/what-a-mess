extends RefCounted
class_name CharacterVisualRules

const RIG_PARTS := ["body", "head", "left_arm", "right_arm", "left_leg", "right_leg"]
const ANIMATIONS := ["idle", "walk", "attack", "hurt", "downed", "dead"]

static func is_valid_rig(parts: Array[String]) -> bool:
	for part in RIG_PARTS:
		if part not in parts:
			return false
	return true

static func is_valid_animation(animation_name: String) -> bool:
	return animation_name in ANIMATIONS

static func camera_height_for_arena(arena_size: float) -> float:
	return clampf(arena_size * 0.36, 14.0, 24.0)
