extends RefCounted
class_name CooldownRules

const MIN_COOLDOWN_SECONDS := 0.05

static func effective_cooldown(base_seconds: float, reduction_percent: float) -> float:
	var safe_base := maxf(base_seconds, MIN_COOLDOWN_SECONDS)
	var safe_reduction := clampf(reduction_percent, 0.0, 95.0)
	return maxf(MIN_COOLDOWN_SECONDS, safe_base * (1.0 - safe_reduction / 100.0))

static func is_ready(remaining_seconds: float) -> bool:
	return remaining_seconds <= 0.0

