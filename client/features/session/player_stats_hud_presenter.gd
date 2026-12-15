extends RefCounted
class_name PlayerStatsHudPresenter

static func format_snapshot(progression: Dictionary, health: Dictionary, fallback_class := "") -> String:
	var class_id := str(progression.get("class_id", fallback_class)).strip_edges()
	var class_label := "Unavailable" if class_id.is_empty() else class_id.capitalize()
	return "Class: %s | Level: %d | XP: %d | HP: %d/%d | Revive tokens: %d" % [
		class_label,
		int(progression.get("level", 1)),
		int(progression.get("xp", 0)),
		int(health.get("hp", 0.0)),
		int(health.get("max_hp", 1.0)),
		int(health.get("tokens", 0))
	]
