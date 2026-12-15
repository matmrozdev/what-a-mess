extends TestCase

const GeneratorScript = preload("res://shared/features/loot/weapon_generator.gd")
const RulesScript = preload("res://shared/features/loot/weapon_skill_rarity_rules.gd")

func run() -> Array[String]:
	var common := GeneratorScript.generate(42, "sword", "common")
	var magic := GeneratorScript.generate(42, "sword", "magic")
	var rare := GeneratorScript.generate(42, "sword", "rare")
	var repeat := GeneratorScript.generate(42, "sword", "rare")

	expect_equal(RulesScript.grant_rarity_for("common"), "none", "common weapons may have no skill")
	expect_equal(common["basic_skill"], "", "common weapon has no generated skill")
	expect_equal(common["skill_rarity"], "none", "common weapon records no-skill rarity")
	expect_equal(magic["skill_rarity"], "common", "magic weapon grants a common skill")
	expect_true(not str(magic["basic_skill"]).is_empty(), "magic weapon receives a skill")
	expect_equal(rare["skill_rarity"], "rare", "rare weapon grants a rare skill")
	expect_true(not str(rare["basic_skill"]).is_empty(), "rare weapon receives a skill")
	expect_equal(rare, repeat, "skill grant is deterministic for the same seed")
	expect_true(RulesScript.is_valid_generated_skill(common), "no-skill weapon remains valid")
	expect_true(RulesScript.is_valid_generated_skill(rare), "compatible generated skill is valid")
	expect_true(not RulesScript.is_valid_generated_skill({"family": "sword", "basic_skill": "fire_bolt", "skill_rarity": "rare"}), "incompatible generated skill is rejected")
	return failures
