extends TestCase

const RegistryScript = preload("res://client/features/characters/character_asset_registry.gd")

func run() -> Array[String]:
	for species_id in ["fox", "boar", "deer", "badger"]:
		expect_true(RegistryScript.has_asset(species_id), "%s authored character asset is available" % species_id)
		expect_equal(RegistryScript.scale_for(species_id), 1.0, "%s keeps shared presentation scale" % species_id)
	expect_true(not RegistryScript.has_asset("dragon"), "unknown species safely falls back")
	expect_equal(RegistryScript.path_for("FOX"), "res://assets/characters/fox.svg", "species lookup is case-insensitive")
	return failures
