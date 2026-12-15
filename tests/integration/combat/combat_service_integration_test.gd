extends TestCase

const CombatServiceScript = preload("res://server/features/combat/combat_service.gd")
const WeaponRulesScript = preload("res://shared/features/combat/weapon_rules.gd")

func run() -> Array[String]:
	var combat := CombatServiceScript.new()
	combat.register_player(1)
	combat.register_enemy(10, 100.0, 0.0)

	var first_hit := combat.try_basic_attack(
		1, 10, WeaponRulesScript.FAMILY_SWORD, {"strength": 10}, 0.0
	)
	var blocked_hit := combat.try_basic_attack(
		1, 10, WeaponRulesScript.FAMILY_SWORD, {"strength": 10}, 0.1
	)
	var second_hit := combat.try_basic_attack(
		1, 10, WeaponRulesScript.FAMILY_SWORD, {"strength": 10}, 0.8
	)
	var boosted_hit := combat.try_basic_attack(
		1, 10, WeaponRulesScript.FAMILY_SWORD, {"strength": 10, "damage_percent": 10.0}, 1.6
	)

	expect_true(first_hit["accepted"], "first attack is accepted")
	expect_approx(first_hit["damage"], 25.0, "server calculates sword damage")
	expect_true(not blocked_hit["accepted"], "server enforces cooldown")
	expect_equal(blocked_hit["reason"], "cooldown", "cooldown rejection reason")
	expect_true(second_hit["accepted"], "attack is accepted after cooldown")
	expect_approx(boosted_hit["damage"], 27.5, "damage upgrade affects server damage")
	return failures
