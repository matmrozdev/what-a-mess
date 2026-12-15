extends TestCase

const ReviveServiceScript = preload("res://server/features/session/revive_service.gd")

func run() -> Array[String]:
	var team := ReviveServiceScript.new()
	team.register_player("friend-1", 2, 100.0)
	team.register_player("friend-2", 2, 100.0)
	team.down_player("friend-2", 0.0)
	var downed_state: Dictionary = team.players["friend-2"].duplicate(true)
	var revived := team.revive_by_teammate("friend-1", "friend-2")

	expect_true(revived, "teammate can revive downed player")
	expect_equal(downed_state["state"], "downed", "downed state is observable before revive")
	expect_equal(team.tokens, 1, "revive consumes shared token")
	expect_approx(team.players["friend-2"]["hp"], 50.0, "team revive restores half HP")
	team.update(180.0)
	expect_equal(team.tokens, 2, "spent token regenerates after three minutes")

	var solo := ReviveServiceScript.new()
	solo.register_player("solo", 1, 100.0)
	solo.down_player("solo", 0.0)
	solo.update_solo(4.9)
	expect_equal(solo.players["solo"]["state"], "downed", "solo waits five seconds")
	solo.update_solo(5.0)
	expect_equal(solo.players["solo"]["state"], "alive", "solo auto revives")
	expect_approx(solo.players["solo"]["hp"], 50.0, "solo revive restores half HP")

	var exhausted := ReviveServiceScript.new()
	exhausted.register_player("solo", 1, 100.0)
	exhausted.tokens = 0
	exhausted.down_player("solo", 0.0)
	exhausted.update(5.0)
	expect_true(exhausted.session_ended, "solo session ends without a revive token")
	return failures
