extends TestCase

const RegistryScript = preload("res://client/features/forest/forest_asset_registry.gd")

func run() -> Array[String]:
	for prop_id in ["ground", "tree", "bush", "rock", "fence", "shrine_portal"]:
		expect_true(RegistryScript.has_prop(prop_id), "%s authored forest prop is available" % prop_id)
	for slot_id in ["attack.melee", "attack.projectile", "attack.area"]:
		expect_true(RegistryScript.has_vfx(slot_id), "%s authored VFX slot is available" % slot_id)
	expect_true(not RegistryScript.has_prop("unknown"), "unknown prop uses procedural fallback")
	expect_true(not RegistryScript.has_vfx("unknown"), "unknown VFX uses procedural fallback")
	return failures
