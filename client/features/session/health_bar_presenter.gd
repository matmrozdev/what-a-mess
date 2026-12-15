extends RefCounted
class_name HealthBarPresenter

static func ratio(snapshot: Dictionary) -> float:
	var maximum := maxf(float(snapshot.get("max_hp", 1.0)), 1.0)
	return clampf(float(snapshot.get("hp", 0.0)) / maximum, 0.0, 1.0)

static func state_label(snapshot: Dictionary) -> String:
	return str(snapshot.get("state", "alive")).capitalize()

static func accessible_label(snapshot: Dictionary) -> String:
	return "HP %d of %d — %s" % [
		int(snapshot.get("hp", 0.0)),
		int(snapshot.get("max_hp", 1.0)),
		state_label(snapshot)
	]
