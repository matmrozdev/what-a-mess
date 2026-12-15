extends TestCase

const RulesScript = preload("res://shared/features/loot/weapon_condition_rules.gd")

func run() -> Array[String]:
	expect_equal(RulesScript.condition_for(100), "pristine", "full durability is pristine")
	expect_equal(RulesScript.condition_for(74), "worn", "mid durability is worn")
	expect_equal(RulesScript.condition_for(24), "damaged", "low durability is damaged")
	expect_equal(RulesScript.condition_for(0), "broken", "zero durability is broken")
	expect_equal(RulesScript.condition_for(60, true), "repaired", "repaired items retain repaired state")
	expect_true(not RulesScript.can_equip("broken"), "broken weapons cannot be equipped")
	expect_true(RulesScript.can_equip("damaged"), "damaged weapons remain equipable")
	expect_equal(RulesScript.repair(0), {"durability": 0, "condition": "broken"}, "repair does not invent durability")
	expect_true(RulesScript.validate("repaired", 60), "valid repaired state is accepted")
	expect_true(not RulesScript.validate("broken", 10), "broken state must have zero durability")
	return failures
