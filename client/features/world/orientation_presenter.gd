extends RefCounted
class_name OrientationPresenter

static func objective_snapshot(player_position: Vector3, objective_position: Vector3, objective_name := "Objective") -> Dictionary:
	var offset := objective_position - player_position
	var horizontal := Vector2(offset.x, offset.z)
	return {
		"name": objective_name,
		"direction": _cardinal_direction(horizontal),
		"distance": maxf(horizontal.length(), 0.0),
		"known": not horizontal.is_zero_approx()
	}

static func format_compass(snapshot: Dictionary) -> String:
	if not bool(snapshot.get("known", false)):
		return "Objective unavailable"
	return "%s  |  %s  |  %.0fm" % [str(snapshot.get("name", "Objective")), str(snapshot.get("direction", "Unknown")), float(snapshot.get("distance", 0.0))]

static func _cardinal_direction(horizontal: Vector2) -> String:
	if horizontal.length_squared() <= 0.0001:
		return "Here"
	var angle := atan2(horizontal.x, -horizontal.y)
	var index := posmod(roundi(angle / (PI / 4.0)), 8)
	return ["North", "North-East", "East", "South-East", "South", "South-West", "West", "North-West"][index]
