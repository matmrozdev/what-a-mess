extends RefCounted
class_name SkillBarPresenter

static func normalize_skills(value: Variant) -> Array[Dictionary]:
	var result: Array[Dictionary] = []
	if not value is Array:
		return result
	for index in value.size():
		if not value[index] is Dictionary:
			continue
		var raw: Dictionary = value[index]
		result.append({
			"skill_id": str(raw.get("skill_id", raw.get("id", ""))),
			"label": str(raw.get("label", raw.get("name", raw.get("skill_id", "Skill")))),
			"key_binding": str(raw.get("key_binding", raw.get("key", ""))),
			"cooldown_remaining": maxf(float(raw.get("cooldown_remaining", 0.0)), 0.0),
			"cooldown": maxf(float(raw.get("cooldown", 0.0)), 0.0),
			"cost": maxf(float(raw.get("cost", 0.0)), 0.0),
			"resource": maxf(float(raw.get("resource", 0.0)), 0.0),
			"resource_max": maxf(float(raw.get("resource_max", 0.0)), 0.0),
			"ready": bool(raw.get("ready", false))
		})
	return result

static func snapshot_from_message(message: Dictionary, fallback := {}) -> Array[Dictionary]:
	var skills: Variant = message.get("skills", message.get("skill_bar", fallback.get("skills", [])))
	return normalize_skills(skills)

static func format_skill(skill: Dictionary) -> String:
	var label := str(skill.get("label", skill.get("skill_id", "Skill")))
	var key := str(skill.get("key_binding", ""))
	var text := ("[%s] " % key if not key.is_empty() else "") + label
	var remaining := maxf(float(skill.get("cooldown_remaining", 0.0)), 0.0)
	if remaining > 0.0:
		text += " — %.1fs" % remaining
	elif bool(skill.get("ready", false)):
		text += " — Ready"
	else:
		text += " — Unavailable"
	var cost := maxf(float(skill.get("cost", 0.0)), 0.0)
	if cost > 0.0:
		text += " (%s)" % _number(cost)
	return text

static func format_bar(skills: Array) -> String:
	var entries: Array[String] = []
	for skill in normalize_skills(skills):
		entries.append(format_skill(skill))
	return " | ".join(entries) if not entries.is_empty() else "Skills unavailable"

static func _number(value: float) -> String:
	return str(int(value)) if is_equal_approx(value, round(value)) else ("%.1f" % value)
