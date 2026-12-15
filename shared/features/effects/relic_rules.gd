extends RefCounted
class_name RelicRules

static func can_equip(current_relic_id: String) -> bool:
	return current_relic_id.is_empty()

