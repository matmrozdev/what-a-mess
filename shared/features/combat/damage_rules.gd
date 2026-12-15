extends RefCounted
class_name DamageRules

const MIN_DAMAGE := 1.0

static func mitigate(raw_damage: float, resistance: float) -> float:
	var safe_damage := maxf(raw_damage, 0.0)
	var safe_resistance := maxf(resistance, 0.0)
	return maxf(MIN_DAMAGE, safe_damage * 100.0 / (100.0 + safe_resistance))

static func apply_damage(current_hp: float, raw_damage: float, resistance: float) -> Dictionary:
	var damage := mitigate(raw_damage, resistance)
	var remaining_hp := maxf(current_hp - damage, 0.0)
	return {
		"damage": damage,
		"remaining_hp": remaining_hp,
		"defeated": remaining_hp <= 0.0
	}

