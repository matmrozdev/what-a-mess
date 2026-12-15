extends TestCase

const RegistryScript = preload("res://client/features/enemies/enemy_asset_registry.gd")

func run() -> Array[String]:
	for family in ["mushroom", "wolf", "goblin", "slime"]:
		expect_true(RegistryScript.has_asset(family, "normal"), "%s normal asset is registered" % family)
		expect_true(RegistryScript.has_asset(family, "elite"), "%s elite fallback asset is registered" % family)
		expect_true(RegistryScript.has_asset(family, "boss"), "%s boss fallback asset is registered" % family)
	expect_true(not RegistryScript.has_asset("dragon"), "unknown family has no asset")
	return failures
