extends RefCounted
class_name XpRules

const MAX_LEVEL := 100
const FIRST_LEVEL_XP := 100

static func required_total_xp_for_level(level: int) -> int:
	var normalized_level := clampi(level, 1, MAX_LEVEL)
	return FIRST_LEVEL_XP * normalized_level * normalized_level

static func level_from_total_xp(total_xp: int) -> int:
	var safe_xp := maxi(total_xp, 0)
	var level := 1
	while level < MAX_LEVEL and safe_xp >= required_total_xp_for_level(level + 1):
		level += 1
	return level

