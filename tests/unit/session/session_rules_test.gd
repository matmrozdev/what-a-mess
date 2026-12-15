extends TestCase

const SessionRulesScript = preload("res://shared/features/session/session_rules.gd")

func run() -> Array[String]:
	expect_equal(SessionRulesScript.normalize_player_count(0), 1, "player count has lower bound")
	expect_equal(SessionRulesScript.normalize_player_count(9), 4, "player count has upper bound")
	expect_equal(SessionRulesScript.token_capacity(1), 1, "solo has one token")
	expect_equal(SessionRulesScript.token_capacity(4), 4, "four players have four tokens")
	expect_equal(SessionRulesScript.solo_revive_delay_seconds(), 5.0, "solo revive delay")
	expect_approx(SessionRulesScript.team_revive_hp_fraction(), 0.5, "team revive restores half HP")
	expect_equal(SessionRulesScript.token_regeneration_interval_seconds(), 180.0, "token regenerates every three minutes")
	expect_equal(SessionRulesScript.reconnect_protection_seconds(), 15.0, "temporary disconnect has a grace period")
	return failures
