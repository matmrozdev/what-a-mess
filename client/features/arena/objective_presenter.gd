extends RefCounted
class_name ObjectivePresenter

static func snapshot_from_message(message: Dictionary, fallback := {}) -> Dictionary:
	var current := maxi(int(message.get("progress", message.get("current", fallback.get("progress", 0)))), 0)
	var target := maxi(int(message.get("target", message.get("required", fallback.get("target", 0)))), 0)
	if target > 0:
		current = mini(current, target)
	var reward_payload: Dictionary = message.get("reward", {}) if message.get("reward", {}) is Dictionary else {}
	return {
		"event_id": int(message.get("event_id", fallback.get("event_id", -1))),
		"status": str(message.get("status", fallback.get("status", "inactive"))).to_lower(),
		"objective": str(message.get("objective", fallback.get("objective", "No active objective"))),
		"progress": current,
		"target": target,
		"reward_xp": maxi(int(reward_payload.get("xp", message.get("reward_xp", fallback.get("reward_xp", 0)))), 0)
	}

static func progress_ratio(snapshot: Dictionary) -> float:
	var target := int(snapshot.get("target", 0))
	if target <= 0:
		return 0.0
	return clampf(float(snapshot.get("progress", 0)) / float(target), 0.0, 1.0)

static func format_objective(snapshot: Dictionary) -> String:
	var status := str(snapshot.get("status", "inactive")).capitalize()
	var text := "%s — %s" % [status, str(snapshot.get("objective", "No active objective"))]
	var target := int(snapshot.get("target", 0))
	if target > 0:
		text += "  |  %d/%d" % [int(snapshot.get("progress", 0)), target]
	var reward_xp := int(snapshot.get("reward_xp", 0))
	if status.to_lower() == "success" and reward_xp > 0:
		text += "  |  Reward: %d XP" % reward_xp
	return text
