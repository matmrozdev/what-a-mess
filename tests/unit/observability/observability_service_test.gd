extends TestCase

const ObservabilityServiceScript = preload("res://server/features/observability/observability_service.gd")

func run() -> Array[String]:
	var service = ObservabilityServiceScript.new(2)
	var join := service.record_join("session-a", "player-1", true, "", "req-1")
	expect_equal(join["event"], "session.join", "join uses the canonical event name")
	expect_equal(join["sequence"], 1, "events receive deterministic sequence numbers")
	expect_equal(join["data"]["accepted"], true, "join acceptance is recorded")
	expect_equal(join["request_id"], "req-1", "request correlation is preserved")

	var combat := service.record_combat("session-a", "player-1", "enemy-4", {
		"accepted": true,
		"damage": 12.5,
		"defeated": false
	}, "req-2")
	expect_approx(combat["data"]["damage"], 12.5, "combat damage is normalized into the event")
	expect_equal(service.count("combat.attack"), 1, "combat counter increments")

	service.record_disconnect("session-a", "player-1", "transport_closed")
	expect_equal(service.all_events().size(), 2, "event buffer is bounded")
	expect_equal(service.all_events()[0]["event"], "combat.attack", "oldest event is evicted first")
	expect_equal(service.events_for_session("session-a").size(), 2, "session query returns retained events")
	expect_equal(service.count("session.disconnect"), 1, "disconnect counter increments after eviction")

	service.clear()
	expect_equal(service.all_events().size(), 0, "clear removes retained events")
	return failures
