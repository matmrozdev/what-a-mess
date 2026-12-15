extends TestCase

const EquipmentRulesScript = preload("res://shared/features/loot/equipment_rules.gd")

func run() -> Array[String]:
	var modifiers := EquipmentRulesScript.modifiers_for({"affixes": ["damage", "damage", "attack_speed"]})
	expect_equal(modifiers["damage_percent"], 10.0, "stacked damage affixes are resolved server-side")
	expect_equal(modifiers["cooldown_reduction_percent"], 5.0, "attack speed affix resolves to cooldown reduction")
	expect_true(EquipmentRulesScript.is_valid_weapon({"id": "sword-1", "family": "sword"}), "supported weapon is valid")
	expect_true(not EquipmentRulesScript.is_valid_weapon({"id": "staff-1", "family": "hammer"}), "unsupported weapon family is rejected")
	return failures
