extends TestCase

const SessionLifecycleServiceScript = preload("res://server/features/session/session_lifecycle_service.gd")

func run() -> Array[String]:
	var service := SessionLifecycleServiceScript.new("mvp-session", ["friend-1", "friend-2"])
	var first := service.join("friend-1", {"state": "alive"})
	var second := service.join("friend-2", {"state": "alive"})
	var stranger := service.join("stranger")
	var started := service.start()
	var late_join := service.join("friend-1")
	var finished := service.finish("victory")
	var repeated_finish := service.finish("victory")

	expect_true(first["allowed"], "allowlisted player can join the lobby")
	expect_true(second["allowed"], "second allowlisted player can join the lobby")
	expect_equal(stranger["reason"], "account_not_allowed", "stranger cannot join the lobby")
	expect_true(started["accepted"], "non-empty lobby can start an active session")
	expect_equal(started["player_count"], 2, "session start reports the authoritative player count")
	expect_equal(late_join["reason"], "session_not_in_lobby", "late join is rejected after session start")
	expect_true(finished["accepted"], "active session can reach terminal state")
	expect_equal(service.state_id(), "terminal", "terminal state is authoritative")
	expect_equal(repeated_finish["reason"], "invalid_transition", "terminal session cannot finish twice")
	expect_equal(service.snapshot_for("friend-1")["session_state"], "terminal", "player snapshot carries lifecycle state")
	return failures
