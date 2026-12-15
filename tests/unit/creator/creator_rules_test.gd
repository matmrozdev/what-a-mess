extends TestCase

const CreatorRulesScript = preload("res://shared/features/creator/creator_rules.gd")

func run() -> Array[String]:
	expect_true(CreatorRulesScript.is_valid_class("fighter"), "fighter class is available")
	expect_true(CreatorRulesScript.is_valid_class("ranger"), "ranger class is available")
	expect_true(CreatorRulesScript.is_valid_class("mage"), "mage class is available")
	expect_true(not CreatorRulesScript.is_valid_class("healer"), "unsupported class is rejected")
	expect_true(not CreatorRulesScript.is_valid_name(""), "empty display name is rejected")
	return failures
