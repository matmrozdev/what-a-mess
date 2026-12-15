extends TestCase

const ForestRulesScript = preload("res://shared/features/world/forest_rules.gd")

func run() -> Array[String]:
	expect_true(ForestRulesScript.is_valid_fence_segment("north-01"), "fence segment IDs must be non-empty")
	expect_true(not ForestRulesScript.is_valid_fence_segment("  "), "blank fence segment IDs are invalid")
	var partial := ForestRulesScript.apply_fence_damage(40.0, 15.0)
	expect_equal(partial["remaining_hp"], 25.0, "fence damage subtracts from current HP")
	expect_true(not partial["destroyed"], "partially damaged fence remains standing")
	var destroyed := ForestRulesScript.apply_fence_damage(10.0, 25.0)
	expect_equal(destroyed["remaining_hp"], 0.0, "fence HP is clamped at zero")
	expect_true(destroyed["destroyed"], "fence becomes destroyed at zero HP")
	var reset := ForestRulesScript.reset_fence("east-02")
	expect_equal(reset["hp"], ForestRulesScript.DEFAULT_FENCE_HP, "fence reset uses the default HP")
	return failures
