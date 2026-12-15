extends RefCounted
class_name EventDirector

var active_event: Dictionary = {}

func start_event(event_type: String, now: float, duration := 60.0) -> bool:
	if not EventRules.is_valid_event(event_type) or not active_event.is_empty():
		return false
	active_event = {
		"type": event_type,
		"objective": EventRules.objective_for(event_type),
		"started_at": now,
		"expires_at": now + maxf(duration, 1.0),
		"completed": false
	}
	return true

func complete_event() -> bool:
	if active_event.is_empty():
		return false
	active_event["completed"] = true
	return true

func update(now: float) -> String:
	if active_event.is_empty():
		return "idle"
	if active_event["completed"]:
		return "success"
	if now >= active_event["expires_at"]:
		active_event["failed"] = true
		return "failed"
	return "active"
