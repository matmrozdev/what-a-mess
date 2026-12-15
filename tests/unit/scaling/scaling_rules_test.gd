extends TestCase

const ScalingRulesScript = preload("res://shared/features/scaling/scaling_rules.gd")

func run() -> Array[String]:
	expect_approx(ScalingRulesScript.spawn_budget_multiplier(1), 1.0, "solo spawn budget")
	expect_approx(ScalingRulesScript.spawn_budget_multiplier(4), 3.25, "four-player spawn budget")
	expect_approx(ScalingRulesScript.enemy_hp_multiplier(4), 1.45, "four-player enemy HP")
	expect_approx(ScalingRulesScript.boss_hp_multiplier(4), 2.05, "four-player boss HP")
	expect_approx(ScalingRulesScript.xp_per_kill_multiplier(1), 1.0, "solo XP multiplier")
	expect_approx(ScalingRulesScript.xp_per_kill_multiplier(4), 1.0 / 3.25, "four-player per-kill XP reduction")
	expect_equal(ScalingRulesScript.xp_reward_for_kill(25, 1), 25, "solo kill reward keeps base XP")
	expect_equal(ScalingRulesScript.xp_reward_for_kill(25, 4), 8, "four-player kill reward is scaled")
	expect_equal(ScalingRulesScript.xp_reward_for_kill(0, 4), 0, "zero base XP stays zero")
	return failures
