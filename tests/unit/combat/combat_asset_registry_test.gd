extends TestCase

const RegistryScript = preload("res://client/features/combat/combat_asset_registry.gd")

func run() -> Array[String]:
	expect_true(RegistryScript.has_asset(RegistryScript.weapon_path("sword")), "sword authored asset is registered")
	expect_true(RegistryScript.has_asset(RegistryScript.weapon_path("staff")), "staff authored asset is registered")
	for skill_id in ["slash", "spin", "thrust", "cleave", "volley", "fire_bolt", "ice_bolt", "nova", "arcane_burst"]:
		expect_true(RegistryScript.has_asset(RegistryScript.skill_path(skill_id)), "%s effect asset is registered" % skill_id)
	expect_true(RegistryScript.skill_path("unknown").is_empty(), "unknown skill falls back to procedural visual")
	return failures
