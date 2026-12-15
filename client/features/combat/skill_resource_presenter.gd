extends RefCounted
class_name SkillResourcePresenter

static func snapshot_from_message(message: Dictionary, fallback := {}) -> Dictionary:
	return {
		"weapon_id": str(message.get("weapon_id", fallback.get("weapon_id", ""))),
		"skill_id": str(message.get("skill_id", fallback.get("skill_id", ""))),
		"key_binding": str(message.get("key_binding", fallback.get("key_binding", ""))),
		"cooldown": maxf(float(message.get("cooldown", fallback.get("cooldown", 0.0))), 0.0),
		"cooldown_remaining": maxf(float(message.get("cooldown_remaining", fallback.get("cooldown_remaining", 0.0))), 0.0),
		"resource": maxf(float(message.get("resource", fallback.get("resource", 0.0))), 0.0),
		"resource_max": maxf(float(message.get("resource_max", fallback.get("resource_max", 0.0))), 0.0),
		"ready": bool(message.get("ready", fallback.get("ready", false)))
	}

static func format_loadout(snapshot: Dictionary) -> String:
	var lines: Array[String] = []
	var weapon_id := str(snapshot.get("weapon_id", ""))
	var skill_id := str(snapshot.get("skill_id", ""))
	lines.append("Weapon: %s" % weapon_id.capitalize() if not weapon_id.is_empty() else "Weapon: unavailable")
	lines.append("Skill: %s" % skill_id.capitalize() if not skill_id.is_empty() else "Skill: unavailable")
	var key_binding := str(snapshot.get("key_binding", ""))
	if not key_binding.is_empty():
		lines.append("Key: %s" % key_binding)
	if snapshot.has("cooldown") or snapshot.has("cooldown_remaining"):
		var remaining := maxf(float(snapshot.get("cooldown_remaining", 0.0)), 0.0)
		var cooldown := maxf(float(snapshot.get("cooldown", 0.0)), 0.0)
		lines.append("Cooldown: %s/%s" % [_number(remaining), _number(cooldown)])
	if snapshot.has("resource") or snapshot.has("resource_max"):
		lines.append("Resource: %s/%s" % [_number(snapshot.get("resource", 0.0)), _number(snapshot.get("resource_max", 0.0))])
	if snapshot.has("ready"):
		lines.append("Ready" if bool(snapshot.get("ready", false)) else "Not ready")
	return " | ".join(lines)

static func _number(value: Variant) -> String:
	var number := float(value)
	return str(int(number)) if is_equal_approx(number, round(number)) else ("%.1f" % number)
