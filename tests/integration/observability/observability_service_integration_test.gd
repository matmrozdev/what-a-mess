extends TestCase

const ObservabilityServiceScript = preload("res://server/features/observability/observability_service.gd")

func run() -> Array[String]:
	var service = ObservabilityServiceScript.new()
	service.record_join("session-a", "player-1", true, "", "join-1")
	service.record_join("session-a", "player-2", false, "not_allowlisted", "join-2")
	service.record_combat("session-a", "player-1", "enemy-7", {"accepted": true, "damage": 20.0, "defeated": true}, "attack-1")
	service.record_reward("session-a", "player-1", {"xp_gained": 25, "enemy_id": "enemy-7", "loot": [{"id": "sword"}]}, "attack-1")
	service.record_disconnect("session-a", "player-2", "transport_closed", "disconnect-1")

	var trace := service.events_for_session("session-a")
	expect_equal(trace.size(), 5, "session trace retains all events")
	expect_equal(trace[0]["event"], "session.join", "trace starts with join")
	expect_equal(trace[1]["data"]["reason"], "not_allowlisted", "rejected join reason is traceable")
	expect_equal(trace[2]["target_id"], "enemy-7", "combat target is traceable")
	expect_equal(trace[3]["data"]["xp_gained"], 25, "reward amount is traceable")
	expect_equal(service.count("session.join"), 2, "join metric counts accepted and rejected attempts")
	expect_equal(service.count("reward.grant"), 1, "reward metric counts grants")
	expect_equal(service.events_for_session("other-session").size(), 0, "session traces are isolated")
	return failures
