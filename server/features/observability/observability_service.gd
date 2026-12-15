extends RefCounted
class_name ObservabilityService

const DEFAULT_MAX_EVENTS := 256

var max_events: int
var _next_sequence := 1
var _events: Array[Dictionary] = []
var _counts: Dictionary = {}

func _init(event_limit: int = DEFAULT_MAX_EVENTS) -> void:
	max_events = maxi(event_limit, 1)

func record_join(session_id: String, account_id: String, accepted: bool, reason := "", request_id := "") -> Dictionary:
	return _record("session.join", session_id, account_id, "", {
		"accepted": accepted,
		"reason": reason
	}, request_id)

func record_combat(session_id: String, actor_id: String, target_id: String, result: Dictionary, request_id := "") -> Dictionary:
	var data := {
		"accepted": bool(result.get("accepted", false)),
		"reason": str(result.get("reason", "")),
		"damage": maxf(float(result.get("damage", 0.0)), 0.0),
		"defeated": bool(result.get("defeated", false))
	}
	return _record("combat.attack", session_id, actor_id, target_id, data, request_id)

func record_reward(session_id: String, account_id: String, reward: Dictionary, request_id := "") -> Dictionary:
	var data := {
		"xp_gained": maxi(int(reward.get("xp_gained", 0)), 0),
		"enemy_id": str(reward.get("enemy_id", "")),
		"loot_count": maxi(int(reward.get("loot", []).size() if reward.get("loot", []) is Array else 0), 0)
	}
	return _record("reward.grant", session_id, account_id, data["enemy_id"], data, request_id)

func record_disconnect(session_id: String, account_id: String, reason := "", request_id := "") -> Dictionary:
	return _record("session.disconnect", session_id, account_id, "", {"reason": reason}, request_id)

func events_for_session(session_id: String) -> Array[Dictionary]:
	var matching: Array[Dictionary] = []
	for event in _events:
		if event["session_id"] == session_id:
			matching.append(event.duplicate(true))
	return matching

func count(event_name: String) -> int:
	return int(_counts.get(event_name, 0))

func all_events() -> Array[Dictionary]:
	var snapshot: Array[Dictionary] = []
	for event in _events:
		snapshot.append(event.duplicate(true))
	return snapshot

func clear() -> void:
	_events.clear()
	_counts.clear()
	_next_sequence = 1

func _record(event_name: String, session_id: String, actor_id: String, target_id: String, data: Dictionary, request_id: String) -> Dictionary:
	var event := {
		"sequence": _next_sequence,
		"event": event_name,
		"session_id": session_id,
		"actor_id": actor_id,
		"target_id": target_id,
		"request_id": request_id,
		"data": data.duplicate(true)
	}
	_next_sequence += 1
	_events.append(event)
	if _events.size() > max_events:
		_events.pop_front()
	_counts[event_name] = int(_counts.get(event_name, 0)) + 1
	return event.duplicate(true)
