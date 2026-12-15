extends RefCounted
class_name PlayerInspectPresenter

static func snapshot_from_message(message: Dictionary, fallback := {}) -> Dictionary:
	var equipment: Dictionary = message.get("equipment", fallback.get("equipment", {})) if message.get("equipment", fallback.get("equipment", {})) is Dictionary else {}
	var stats: Dictionary = message.get("stats", fallback.get("stats", {})) if message.get("stats", fallback.get("stats", {})) is Dictionary else {}
	return {
		"player_id": int(message.get("player_id", fallback.get("player_id", -1))),
		"display_name": str(message.get("display_name", message.get("name", fallback.get("display_name", "Player")))),
		"class_id": str(message.get("class_id", fallback.get("class_id", ""))),
		"level": maxi(int(message.get("level", fallback.get("level", 1))), 1),
		"weapon_id": str(message.get("weapon_id", equipment.get("id", fallback.get("weapon_id", "")))),
		"skill_id": str(message.get("skill_id", equipment.get("skill_id", fallback.get("skill_id", "")))),
		"stats": stats.duplicate(true),
		"stale": bool(message.get("stale", fallback.get("stale", false)))
	}

static func format_inspect(snapshot: Dictionary) -> String:
	var name := str(snapshot.get("display_name", "Player"))
	var class_id := str(snapshot.get("class_id", ""))
	var title := name if class_id.is_empty() else "%s · %s" % [name, class_id.capitalize()]
	var lines: Array[String] = [title, "Level %d" % maxi(int(snapshot.get("level", 1)), 1)]
	var weapon := str(snapshot.get("weapon_id", ""))
	var skill := str(snapshot.get("skill_id", ""))
	lines.append("Weapon: %s" % (weapon if not weapon.is_empty() else "Unavailable"))
	lines.append("Skill: %s" % (skill if not skill.is_empty() else "Unavailable"))
	var stats: Dictionary = snapshot.get("stats", {})
	if not stats.is_empty():
		lines.append("Stats: %s" % _format_stats(stats))
	if bool(snapshot.get("stale", false)):
		lines.append("Snapshot stale — waiting for update")
	return "\n".join(lines)

static func _format_stats(stats: Dictionary) -> String:
	var labels: Array[String] = []
	for key in ["damage_percent", "max_hp", "defense", "movement_speed_percent"]:
		if stats.has(key):
			labels.append("%s %s" % [key.replace("_", " ").capitalize(), str(stats[key])])
	return ", ".join(labels) if not labels.is_empty() else "Unavailable"
