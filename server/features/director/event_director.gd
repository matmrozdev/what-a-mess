extends RefCounted
class_name EventDirector

var active_event: Dictionary = {}
var player_count := 1
var next_event_id := 1

func set_player_count(count: int) -> void:
	player_count = SessionRules.normalize_player_count(count)

func start_event(event_type: String, now: float, duration := 60.0, base_reward := 100, boss_hp := 0.0, boss_damage := 0.0) -> bool:
	if not EventRules.is_valid_event(event_type) or not active_event.is_empty():
		return false
	active_event = {
		"event_id": next_event_id,
		"type": event_type,
		"objective": EventRules.objective_for(event_type),
		"started_at": now,
		"expires_at": now + maxf(duration, 1.0),
		"completed": false,
		"reward": {
			"xp": ScalingRules.event_reward_for_players(base_reward, player_count),
			"event_type": event_type
		},
		"reward_claimed": false
	}
	next_event_id += 1
	if boss_hp > 0.0 or boss_damage > 0.0:
		active_event["boss"] = ScalingRules.boss_profile(boss_hp, boss_damage, player_count)
	return true

func complete_event() -> bool:
	if active_event.is_empty():
		return false
	active_event["completed"] = true
	return true

func claim_reward() -> Dictionary:
	if active_event.is_empty() or not bool(active_event.get("completed", false)):
		return {}
	if bool(active_event.get("reward_claimed", false)):
		return {}
	active_event["reward_claimed"] = true
	return active_event["reward"].duplicate(true)

func update(now: float) -> String:
	if active_event.is_empty():
		return "idle"
	if active_event["completed"]:
		return "success"
	if now >= active_event["expires_at"]:
		active_event["failed"] = true
		return "failed"
	return "active"

func reset_runtime() -> void:
	active_event.clear()
	player_count = 1
