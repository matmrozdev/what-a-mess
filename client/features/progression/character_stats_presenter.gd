extends RefCounted
class_name CharacterStatsPresenter

const DISPLAY_NAMES := {
	"damage_percent": "Damage",
	"cooldown_reduction_percent": "Attack speed",
	"movement_speed_percent": "Move speed",
	"max_hp": "Max HP",
	"defense": "Defense",
	"attack_range": "Attack range"
}

const IDENTITY_NAMES := {
	"class_id": "Class",
	"weapon_id": "Weapon",
	"skill_id": "Skill"
}

static func snapshot_from_message(message: Dictionary, fallback := {}) -> Dictionary:
	var stats: Variant = message.get("stats", fallback.get("stats", {}))
	var normalized_stats: Dictionary = stats.duplicate(true) if stats is Dictionary else {}
	return {
		"level": maxi(int(message.get("level", fallback.get("level", 1))), 1),
		"xp": maxi(int(message.get("xp", fallback.get("xp", 0))), 0),
		"class_id": str(message.get("class_id", fallback.get("class_id", ""))),
		"weapon_id": str(message.get("weapon_id", fallback.get("weapon_id", ""))),
		"skill_id": str(message.get("skill_id", fallback.get("skill_id", ""))),
		"stats": normalized_stats,
		"effects": _copy_array(message.get("effects", fallback.get("effects", []))),
		"rune_id": str(message.get("rune_id", fallback.get("rune_id", ""))),
		"relic_id": str(message.get("relic_id", fallback.get("relic_id", "")))
	}

static func format_sheet(snapshot: Dictionary) -> String:
	var lines: Array[String] = []
	lines.append("Level %d | XP %d" % [int(snapshot.get("level", 1)), int(snapshot.get("xp", 0))])
	var identity: Array[String] = []
	for key in ["class_id", "weapon_id", "skill_id"]:
		var value := str(snapshot.get(key, ""))
		if not value.is_empty():
			identity.append("%s: %s" % [IDENTITY_NAMES[key], value])
	if not identity.is_empty():
		lines.append(" | ".join(identity))
	var stats: Dictionary = snapshot.get("stats", {})
	for key in DISPLAY_NAMES:
		if stats.has(key):
			lines.append("%s: %s" % [DISPLAY_NAMES[key], _number(stats[key])])
	for group in ["base", "upgrades", "items"]:
		var contribution: Variant = stats.get(group, {})
		if contribution is Dictionary and not contribution.is_empty():
			lines.append("%s: %s" % [group.capitalize(), _format_contribution(contribution)])
	return "\n".join(lines)

static func _format_contribution(values: Dictionary) -> String:
	var labels: Array[String] = []
	for key in values.keys():
		labels.append("%s %s" % [DISPLAY_NAMES.get(str(key), str(key)), _number(values[key])])
	labels.sort()
	return ", ".join(labels)

static func _number(value: Variant) -> String:
	var number := float(value)
	return str(int(number)) if is_equal_approx(number, round(number)) else ("%.1f" % number)

static func _copy_array(value: Variant) -> Array:
	return value.duplicate(true) if value is Array else []
