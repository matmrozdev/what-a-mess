extends TestCase

const UpgradeEffectRulesScript = preload("res://shared/features/progression/upgrade_effect_rules.gd")

func run() -> Array[String]:
	var base := {"max_hp": 100.0, "damage_percent": 0.0, "cooldown_reduction_percent": 0.0, "movement_speed_percent": 0.0}
	var damage := UpgradeEffectRulesScript.apply(base, "damage")
	var speed := UpgradeEffectRulesScript.apply(damage, "attack_speed")
	var movement := UpgradeEffectRulesScript.apply(speed, "movement_speed")

	expect_equal(damage["damage_percent"], 10.0, "damage upgrade increases damage")
	expect_equal(speed["cooldown_reduction_percent"], 10.0, "attack speed upgrade reduces cooldown")
	expect_equal(movement["movement_speed_percent"], 10.0, "movement upgrade increases speed")
	expect_equal(base["damage_percent"], 0.0, "upgrade application does not mutate base stats")
	return failures
