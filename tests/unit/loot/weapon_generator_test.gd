extends TestCase

const WeaponGeneratorScript = preload("res://shared/features/loot/weapon_generator.gd")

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
	return failures

