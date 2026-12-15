extends RefCounted
class_name EffectHudPresenter

static func format_snapshot(effect_state: Dictionary, loadout: Dictionary = {}) -> String:
	var sections: Array[String] = []
	sections.append("Statuses: %s" % _format_statuses(effect_state.get("statuses", {})))
	sections.append("Rune: %s" % _slot_label(loadout.get("rune_id", ""), "Empty"))
	sections.append("Relic: %s" % _slot_label(loadout.get("relic_id", ""), "Empty"))
	sections.append("Reactions: %s" % _format_reactions(effect_state.get("reactions", [])))
	return " | ".join(sections)

static func _format_statuses(raw_statuses: Variant) -> String:
	if not raw_statuses is Dictionary or raw_statuses.is_empty():
		return "None"
	var status_ids: Array = raw_statuses.keys()
	status_ids.sort()
	var labels: Array[String] = []
	for status_id in status_ids:
		var raw_status: Variant = raw_statuses[status_id]
		var status: Dictionary = raw_status if raw_status is Dictionary else {}
		var stacks := maxi(int(status.get("stacks", 1)), 1)
		var duration := maxf(float(status.get("duration", 0.0)), 0.0)
		labels.append("%s x%d (%.1fs)" % [str(status_id).capitalize(), stacks, duration])
	return ", ".join(labels)

static func _format_reactions(raw_reactions: Variant) -> String:
	if not raw_reactions is Array or raw_reactions.is_empty():
		return "None"
	var labels: Array[String] = []
	for reaction in raw_reactions:
		labels.append(str(reaction).capitalize())
	return ", ".join(labels)

static func _slot_label(slot_id: Variant, empty_label: String) -> String:
	var normalized := str(slot_id).strip_edges()
	return empty_label if normalized.is_empty() else normalized
