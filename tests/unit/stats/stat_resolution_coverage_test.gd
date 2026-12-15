extends TestCase

const CreatorRulesScript = preload("res://shared/features/creator/creator_rules.gd")
const StatResolverScript = preload("res://shared/features/combat/stat_resolver.gd")
const UpgradeEffectRulesScript = preload("res://shared/features/progression/upgrade_effect_rules.gd")

func run() -> Array[String]:
	var fighter := CreatorRulesScript.CLASSES["fighter"]
	var ranger := CreatorRulesScript.CLASSES["ranger"]
	var mage := CreatorRulesScript.CLASSES["mage"]
	expect_equal(fighter["health"], 120.0, "fighter class supplies its base health")
	expect_equal(ranger["power"], 1.15, "ranger class supplies its power modifier")
	expect_equal(mage["skill"], "arcane_burst", "mage class supplies its skill")

	var upgraded := UpgradeEffectRulesScript.apply({"max_hp": 80.0, "damage_percent": 0.0}, "damage")
	var resolved := StatResolverScript.resolve(
		{"max_hp": upgraded["max_hp"], "damage": 100.0},
		{"max_hp": 20.0},
		{"damage": upgraded["damage_percent"]}
	)
	expect_approx(resolved["max_hp"], 100.0, "flat equipment health combines with base health")
	expect_approx(resolved["damage"], 110.0, "upgrade damage modifier scales the damage stat")

	var invalid := StatResolverScript.resolve({}, {"armor": 2.0}, {})
	expect_approx(invalid["armor"], 2.0, "missing base stat receives an equipment value")
	expect_true(not invalid.has("strength"), "missing stat combinations do not invent strength")
	return failures
