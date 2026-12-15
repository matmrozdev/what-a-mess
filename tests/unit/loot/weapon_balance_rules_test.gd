extends TestCase

const GeneratorScript = preload("res://shared/features/loot/weapon_generator.gd")
const RulesScript = preload("res://shared/features/loot/weapon_balance_rules.gd")

func run() -> Array[String]:
	var common := GeneratorScript.generate(42, "sword", "common")
	var rare := GeneratorScript.generate(42, "sword", "rare")
	var common_repeat := GeneratorScript.generate(42, "sword", "common")
	var rare_repeat := GeneratorScript.generate(42, "sword", "rare")

	expect_equal(common, common_repeat, "common balance fixture is seed-stable")
	expect_equal(rare, rare_repeat, "rare balance fixture is seed-stable")
	expect_true(RulesScript.is_weak_common(common), "generated common weapon stays in the weak baseline band")
	expect_true(RulesScript.is_exceptional_rare(rare), "generated rare weapon reaches the exceptional band")
	expect_true(RulesScript.power_score(rare) > RulesScript.power_score(common), "rare fixture outranks common fixture")
	expect_equal(RulesScript.power_score({"rarity": "common", "affixes": [], "skill_rarity": "none"}), 1, "empty common is the minimum baseline")
	expect_equal(RulesScript.power_score({"rarity": "rare", "affixes": ["damage", "max_hp", "movement_speed"], "skill_rarity": "rare"}), 11, "rare score combines rarity, affixes, and skill")
	expect_true(not RulesScript.is_exceptional_rare({"rarity": "magic", "affixes": ["damage"], "skill_rarity": "common"}), "magic item cannot use the rare exceptional fixture")
	return failures
