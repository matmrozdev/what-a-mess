extends RefCounted
class_name EquipmentScreenPresenter

const SLOT_ORDER := ["weapon", "skill", "armor", "cosmetic"]

static func snapshot_from_message(message: Dictionary, fallback := {}) -> Dictionary:
	var slots: Dictionary = {}
	var raw_slots: Variant = message.get("slots", fallback.get("slots", {}))
	if raw_slots is Dictionary:
		for slot_id in SLOT_ORDER:
			var item: Variant = raw_slots.get(slot_id, {})
			if item is Dictionary and not item.is_empty():
				slots[slot_id] = item.duplicate(true)
	var items: Variant = message.get("items", [])
	if slots.is_empty() and items is Array:
		for item in items:
			if item is Dictionary and bool(item.get("equipped", item.get("is_equipped", false))):
				slots["weapon"] = item.duplicate(true)
	return {"slots": slots, "feedback": str(message.get("equip_feedback", fallback.get("feedback", "")))}

static func format_screen(snapshot: Dictionary) -> String:
	var lines: Array[String] = ["Equipment"]
	var slots: Dictionary = snapshot.get("slots", {})
	for slot_id in SLOT_ORDER:
		var item: Dictionary = slots.get(slot_id, {})
		var value := str(item.get("name", item.get("id", "Empty"))) if not item.is_empty() else "Empty"
		lines.append("%s: %s" % [slot_id.capitalize(), value])
	var feedback := str(snapshot.get("feedback", ""))
	if not feedback.is_empty():
		lines.append("Feedback: %s" % feedback)
	return "\n".join(lines)
