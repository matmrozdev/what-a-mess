extends TestCase

const XpRulesScript = preload("res://shared/features/progression/xp_rules.gd")

func run() -> Array[String]:
	expect_equal(XpRulesScript.level_from_total_xp(0), 1, "zero XP starts at level one")
	expect_equal(XpRulesScript.level_from_total_xp(400), 2, "XP reaches level two")
	expect_equal(XpRulesScript.level_from_total_xp(1000000000), 100, "level is capped at one hundred")
	expect_equal(XpRulesScript.required_total_xp_for_level(0), 100, "level requirement has lower bound")
	expect_equal(XpRulesScript.required_total_xp_for_level(101), 1000000, "level requirement has upper bound")
	return failures

