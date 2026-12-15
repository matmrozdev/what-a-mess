extends TestCase

const RegistryScript = preload("res://client/features/enemies/enemy_asset_registry.gd")

func run() -> Array[String]:
	for family in ["mushroom", "wolf", "goblin", "slime"]:
		expect_true(RegistryScript.has_asset(family, "normal"), "%s normal asset is registered" % family)
		expect_true(RegistryScript.has_asset(family, "elite"), "%s elite fallback asset is registered" % family)
		expect_true(RegistryScript.has_asset(family, "boss"), "%s boss fallback asset is registered" % family)
	expect_true(not RegistryScript.has_asset("dragon"), "unknown family has no asset")
	expect_equal(RegistryScript.scale_for("giant"), Vector3(1.45, 1.6, 1.45), "giant variant keeps readable scale cue")
	expect_equal(RegistryScript.scale_for("unknown"), Vector3.ONE, "unknown variant uses normal scale fallback")
	expect_equal(RegistryScript.variant_label("wolf", "elite"), "Wolf · Elite", "variant label stays readable")
	return failures
