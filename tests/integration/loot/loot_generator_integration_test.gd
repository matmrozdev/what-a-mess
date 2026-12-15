extends TestCase

const LootGeneratorScript = preload("res://server/features/loot/loot_generator.gd")

func run() -> Array[String]:
	var weapon := LootGeneratorScript.generate_weapon(7, "staff", "legendary")

	expect_equal(weapon["seed"], 7, "generated item keeps seed")
	expect_equal(weapon["rarity"], "legendary", "generated item keeps rarity")
	expect_equal(weapon["affixes"].size(), 5, "legendary item has five affixes")
	expect_true(weapon["name"].begins_with("Kostur"), "generated name follows family")
	return failures

