extends TestCase

const ProgressionServiceScript = preload("res://server/features/progression/progression_service.gd")

func run() -> Array[String]:
	var progression := ProgressionServiceScript.new(123)
	progression.register_player("friend-1")
	progression.register_player("friend-2")
	var leveled := progression.grant_shared_xp(400)
	var first_state := progression.state_for("friend-1")
	var second_state := progression.state_for("friend-2")
	var selected := progression.choose_upgrade("friend-1", first_state["offers"][0])
	var invalid := progression.choose_upgrade("friend-2", "not-offered")
	progression.register_player("friend-1")
	var preserved := progression.state_for("friend-1")

	expect_equal(leveled.size(), 2, "shared XP levels every player")
	expect_equal(first_state["level"], 2, "first player reaches level two")
	expect_equal(second_state["xp"], 400, "second player shares total XP")
	expect_true(selected, "player can choose own offer")
	expect_true(not invalid, "player cannot choose unavailable offer")
	expect_equal(preserved["level"], 2, "re-registering an account preserves progression")
	return failures
