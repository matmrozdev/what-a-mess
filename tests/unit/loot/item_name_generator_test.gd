extends TestCase

const GeneratorScript = preload("res://shared/features/loot/item_name_generator.gd")

func run() -> Array[String]:
	var item := {
		"type_id": "sword",
		"rarity": "rare",
		"condition": "pristine",
		"material_id": "jade",
		"affixes": ["damage", "max_hp"]
	}
	expect_equal(GeneratorScript.generate(item), "Rare Pristine Jade Sword of Might, Vitality", "name tokens use stable readable ordering")
	expect_equal(GeneratorScript.generate(item), GeneratorScript.generate(item), "same item metadata produces same name")
	expect_equal(GeneratorScript.generate({"type_id": "unknown", "rarity": "unknown"}), "Item", "unknown values use safe fallback labels")
	return failures
