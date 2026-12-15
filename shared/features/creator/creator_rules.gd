extends RefCounted
class_name CreatorRules

const MAX_NAME_LENGTH := 16
const CLASSES := {
	"fighter": {"skill": "cleave", "health": 120.0, "power": 1.0},
	"ranger": {"skill": "volley", "health": 90.0, "power": 1.15},
	"mage": {"skill": "arcane_burst", "health": 80.0, "power": 1.3}
}

static func is_valid_class(class_id: String) -> bool:
	return CLASSES.has(class_id)

static func is_valid_name(display_name: String) -> bool:
	var normalized := display_name.strip_edges()
	return not normalized.is_empty() and normalized.length() <= MAX_NAME_LENGTH

static func create_profile(display_name: String, class_id: String, cosmetic_id: String) -> Dictionary:
	if not is_valid_name(display_name) or not is_valid_class(class_id):
		return {}
	return {
		"display_name": display_name.strip_edges(),
		"class_id": class_id,
		"cosmetic_id": cosmetic_id,
		"level": 1,
		"xp": 0
	}

static func start_new_session(profile: Dictionary) -> Dictionary:
	if profile.is_empty() or not is_valid_class(profile.get("class_id", "")):
		return {}
	var session_profile := profile.duplicate(true)
	session_profile["level"] = 1
	session_profile["xp"] = 0
	return session_profile

static func hud_snapshot(profile: Dictionary, health: float, max_health: float) -> Dictionary:
	return {
		"display_name": profile.get("display_name", ""),
		"class_id": profile.get("class_id", ""),
		"level": profile.get("level", 1),
		"health": clampf(health, 0.0, max_health),
		"max_health": maxf(max_health, 1.0)
	}
