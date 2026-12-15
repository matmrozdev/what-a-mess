extends RefCounted
class_name RuneRules

static func can_insert(current_rune_id: String) -> bool:
	return current_rune_id.is_empty()

static func insert(current_rune_id: String, rune_id: String) -> Dictionary:
	if rune_id.is_empty() or not can_insert(current_rune_id):
		return {"accepted": false, "reason": "rune_slot_occupied"}
	return {"accepted": true, "rune_id": rune_id}

