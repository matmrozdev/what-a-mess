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

	var far_combat := CombatServiceScript.new()
	far_combat.register_player(1)
	far_combat.register_enemy(10, 100.0, 0.0)
	var out_of_range := far_combat.try_basic_attack(
		1, 10, WeaponRulesScript.FAMILY_SWORD, {"strength": 10}, 0.0, Vector3.ZERO, Vector3(5.0, 0.0, 0.0)
	)
	expect_true(not out_of_range["accepted"], "server rejects an attack outside weapon range")
	expect_equal(out_of_range["reason"], "out_of_range", "out-of-range attack has a stable reason")
	far_combat.unregister_enemy(10)
	var despawned := far_combat.try_basic_attack(
		1, 10, WeaponRulesScript.FAMILY_SWORD, {"strength": 10}, 1.0, Vector3.ZERO, Vector3.ZERO
	)
	expect_true(not despawned["accepted"], "server rejects an attack against a despawned enemy")
	expect_equal(despawned["reason"], "unknown_actor_or_target", "despawned target has an invalid-target reason")
	return failures
