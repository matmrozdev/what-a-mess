extends TestCase

const WeaponGeneratorScript = preload("res://shared/features/loot/weapon_generator.gd")
const IdentityScript = preload("res://shared/features/loot/item_identity.gd")
const NameGeneratorScript = preload("res://shared/features/loot/item_name_generator.gd")
const AppearancePresenterScript = preload("res://client/features/inventory/item_appearance_presenter.gd")

func run() -> Array[String]:
	var first := WeaponGeneratorScript.generate(42, "sword", "rare")
	var second := WeaponGeneratorScript.generate(42, "sword", "rare")
	var staff := WeaponGeneratorScript.generate(99, "staff", "magic")
	var invalid := WeaponGeneratorScript.generate(42, "axe", "rare")

	expect_equal(first, second, "same seed produces same weapon")
	expect_equal(first["family"], "sword", "weapon family is preserved")
	expect_equal(first["affixes"].size(), 3, "rare weapon has three affixes")
	expect_true(first["basic_skill"] in ["slash", "spin", "thrust"], "sword skill is compatible")
	expect_true(staff["basic_skill"] in ["fire_bolt", "ice_bolt", "nova"], "staff skill is compatible")
	expect_true(first["name"].begins_with("Miecz"), "weapon name follows family")
	expect_equal(invalid, {}, "unknown family is rejected")

	for rarity in ["common", "magic", "rare", "epic", "legendary"]:
		var generated := WeaponGeneratorScript.generate(700 + rarity.length(), "sword", rarity)
		expect_equal(generated["rarity"], rarity, "%s rarity is preserved" % rarity)
		expect_equal(generated["affixes"].size(), WeaponGeneratorScript.RARITY_AFFIX_COUNT[rarity], "%s rarity has deterministic affix count" % rarity)
		expect_equal(WeaponGeneratorScript.generate(700 + rarity.length(), "sword", rarity), generated, "%s generation is seed-stable" % rarity)

	var identity := IdentityScript.presentation_metadata(first)
	var generated_name := NameGeneratorScript.generate({
		"type_id": identity["type_id"],
		"rarity": identity["rarity_id"],
		"material_id": identity["material_id"],
		"affixes": identity["affix_ids"]
	})
	var appearance := AppearancePresenterScript.appearance_for(identity)
	expect_equal(identity, IdentityScript.presentation_metadata(first), "generated item identity is stable")
	expect_true(generated_name != "Item", "supported generated item has a readable name")
	expect_true(not bool(appearance["is_fallback"]), "supported generated item has authored appearance metadata")

	var unsupported := IdentityScript.presentation_metadata({"seed": 5, "family": "axe", "rarity": "ancient"})
	var fallback_appearance := AppearancePresenterScript.appearance_for(unsupported)
	expect_true(not bool(unsupported["is_supported"]), "unsupported generated identity is explicit")
	expect_equal(NameGeneratorScript.generate(unsupported), "Common Jade Item", "unsupported generated identity uses safe name fallback")
	expect_true(bool(fallback_appearance["is_fallback"]), "unsupported generated identity uses safe appearance fallback")
	return failures
