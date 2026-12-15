extends TestCase

const ProgressionRulesScript = preload("res://shared/features/progression/progression_rules.gd")

func run() -> Array[String]:
	var pool: Array[String] = ["damage", "attack_speed", "max_hp", "movement_speed"]
	var first := ProgressionRulesScript.upgrade_offers(5, "friend-1", 2, pool)
	var second := ProgressionRulesScript.upgrade_offers(5, "friend-1", 2, pool)

	expect_equal(first, second, "same player and level get stable offers")
	expect_equal(first.size(), 3, "level offers contain three upgrades")
	expect_true(
		ProgressionRulesScript.offer_seed(5, "friend-1", 2)
		!= ProgressionRulesScript.offer_seed(5, "friend-2", 2),
		"different players have different offer seeds"
	)
	return failures
