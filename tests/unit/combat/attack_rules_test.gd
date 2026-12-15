extends TestCase

const AttackRulesScript = preload("res://shared/features/combat/attack_rules.gd")
const WeaponRulesScript = preload("res://shared/features/combat/weapon_rules.gd")

func run() -> Array[String]:
	var sword_damage := WeaponRulesScript.basic_damage(WeaponRulesScript.FAMILY_SWORD, {"strength": 10})
	var staff_damage := WeaponRulesScript.basic_damage(WeaponRulesScript.FAMILY_STAFF, {"intelligence": 10})

	expect_approx(sword_damage, 25.0, "sword scales with strength")
	expect_approx(staff_damage, 25.5, "staff scales with intelligence")
	expect_true(AttackRulesScript.can_attack(1.0, 0.0, 0.8), "attack is ready after cooldown")
	expect_true(not AttackRulesScript.can_attack(0.5, 0.0, 0.8), "attack is blocked during cooldown")
	return failures

