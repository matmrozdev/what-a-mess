extends RefCounted
class_name AttackRules

static func can_attack(now_seconds: float, last_attack_seconds: float, cooldown_seconds: float) -> bool:
	return now_seconds >= last_attack_seconds + maxf(cooldown_seconds, CooldownRules.MIN_COOLDOWN_SECONDS)

static func hit_result(enemy_id: int, enemy_hp: float, raw_damage: float, resistance: float) -> Dictionary:
	var result := DamageRules.apply_damage(enemy_hp, raw_damage, resistance)
	result["enemy_id"] = enemy_id
	return result

