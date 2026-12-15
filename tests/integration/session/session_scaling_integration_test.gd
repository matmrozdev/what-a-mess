extends TestCase

const SessionRulesScript = preload("res://shared/features/session/session_rules.gd")
const ScalingRulesScript = preload("res://shared/features/scaling/scaling_rules.gd")
const XpRulesScript = preload("res://shared/features/progression/xp_rules.gd")

func run() -> Array[String]:
	var player_count := 4
	var tokens := SessionRulesScript.token_capacity(player_count)
	var xp_multiplier := ScalingRulesScript.xp_per_kill_multiplier(player_count)
	var level := XpRulesScript.level_from_total_xp(1000000)

	expect_equal(tokens, 4, "session creates token capacity for four players")
	expect_true(ScalingRulesScript.spawn_budget_multiplier(player_count) > 1.0, "session scales enemy population")
	expect_true(xp_multiplier < 1.0, "session reduces per-kill XP when population scales")
	expect_equal(level, 100, "session progression respects level cap")
	return failures

