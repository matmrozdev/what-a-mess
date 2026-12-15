class_name ForestRules

const DEFAULT_FENCE_HP := 40.0

static func is_valid_fence_segment(segment_id: String) -> bool:
	return not segment_id.strip_edges().is_empty()

static func apply_fence_damage(current_hp: float, damage: float) -> Dictionary:
	var safe_hp := maxf(current_hp, 0.0)
	var safe_damage := maxf(damage, 0.0)
	var remaining_hp := maxf(safe_hp - safe_damage, 0.0)
	return {
		"remaining_hp": remaining_hp,
		"destroyed": remaining_hp <= 0.0,
	}

static func reset_fence(segment_id: String, max_hp: float = DEFAULT_FENCE_HP) -> Dictionary:
	return {
		"segment_id": segment_id,
		"hp": maxf(max_hp, 1.0),
		"max_hp": maxf(max_hp, 1.0),
		"destroyed": false,
	}
