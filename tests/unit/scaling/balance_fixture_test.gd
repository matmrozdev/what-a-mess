extends TestCase

const BalanceFixturesScript = preload("res://shared/features/scaling/balance_fixtures.gd")

func run() -> Array[String]:
	var solo := BalanceFixturesScript.profile_for_players(1)
	var party := BalanceFixturesScript.profile_for_players(4)
	expect_true(BalanceFixturesScript.is_valid_profile(solo), "solo fixture is valid")
	expect_true(BalanceFixturesScript.is_valid_profile(party), "four-player fixture is valid")
	expect_equal(solo["expected_waves"], 120, "two-hour fixture contains 120 one-minute waves")
	expect_equal(solo["scaled_enemy_hp"], 35.0, "solo regular enemy HP keeps the catalog baseline")
	expect_equal(party["scaled_enemy_hp"], 50.75, "four-player regular enemy HP follows scaling")
	expect_equal(solo["scaled_kill_xp"], 25, "solo kill XP keeps the MVP baseline")
	expect_equal(party["scaled_kill_xp"], 8, "four-player kill XP follows the existing reward rule")
	expect_equal(solo["planned_kills"], 240, "solo planning fixture is deterministic")
	expect_equal(party["planned_kills"], 960, "four-player planning fixture is deterministic")
	expect_equal(party["planned_xp"], 7680, "four-player projected XP uses scaled kill rewards")
	return failures
