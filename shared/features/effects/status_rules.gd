extends RefCounted
class_name StatusRules

const MAX_STACKS := 5

static func apply_status(current: Dictionary, status_id: String, power: float, duration: float) -> Dictionary:
	var existing: Dictionary = current.get(status_id, {"power": 0.0, "duration": 0.0, "stacks": 0})
	existing["power"] = maxf(float(existing["power"]), power)
	existing["duration"] = maxf(float(existing["duration"]), duration)
	existing["stacks"] = mini(int(existing["stacks"]) + 1, MAX_STACKS)
	var result := current.duplicate(true)
	result[status_id] = existing
	return result

static func tick(current: Dictionary, delta: float) -> Dictionary:
	var result := {}
	for status_id in current:
		var status: Dictionary = current[status_id].duplicate(true)
		status["duration"] = maxf(float(status["duration"]) - maxf(delta, 0.0), 0.0)
		if status["duration"] > 0.0:
			result[status_id] = status
	return result

