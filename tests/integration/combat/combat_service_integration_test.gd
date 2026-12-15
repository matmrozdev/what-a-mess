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
	var staff_combat := CombatServiceScript.new()
	staff_combat.register_player(1)
	staff_combat.register_enemy(11, 100.0, 0.0)
	var staff_hit := staff_combat.try_basic_attack(
		1, 11, WeaponRulesScript.FAMILY_STAFF, {"intelligence": 10}, 0.0
	)
	expect_true(staff_hit["accepted"], "staff attack is accepted")
	expect_equal(staff_hit["skill_id"], "fire_bolt", "staff attack resolves the staff default skill")
	expect_approx(staff_hit["damage"], 25.5, "server calculates staff damage")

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
	var payload_combat := CombatServiceScript.new()
	payload_combat.register_player(1)
	payload_combat.register_enemy(10, 100.0, 0.0)
	var invalid_family := payload_combat.try_basic_attack(1, 10, "hammer", {}, 0.0)
	expect_true(not invalid_family["accepted"], "server rejects an unknown weapon family")
	expect_equal(invalid_family["reason"], "invalid_weapon_family", "invalid family has a stable reason")
	var invalid_skill := payload_combat.try_basic_attack(1, 10, WeaponRulesScript.FAMILY_SWORD, {}, 0.0, null, null, "teleport")
	expect_true(not invalid_skill["accepted"], "server rejects an unknown skill")
	expect_equal(invalid_skill["reason"], "invalid_skill", "invalid skill has a stable reason")
	var incompatible_skill := payload_combat.try_basic_attack(1, 10, WeaponRulesScript.FAMILY_SWORD, {}, 0.0, null, null, "fire_bolt")
	expect_true(not incompatible_skill["accepted"], "server rejects a skill for the wrong weapon")
	expect_equal(incompatible_skill["reason"], "incompatible_skill", "incompatible skill has a stable reason")
	var legacy_attack := payload_combat.try_basic_attack(1, 10, WeaponRulesScript.FAMILY_SWORD, {"strength": 10}, 0.0)
	expect_true(legacy_attack["accepted"], "legacy attack payload remains compatible")
	expect_equal(legacy_attack["skill_id"], "slash", "legacy attack receives the family default skill")
	var idempotent_combat := CombatServiceScript.new()
	idempotent_combat.register_player(1)
	idempotent_combat.register_enemy(10, 100.0, 0.0)
	var request := idempotent_combat.try_basic_attack(
		1, 10, WeaponRulesScript.FAMILY_SWORD, {"strength": 10}, 0.0, null, null, "", 42
	)
	var duplicate_request := idempotent_combat.try_basic_attack(
		1, 10, WeaponRulesScript.FAMILY_SWORD, {"strength": 10}, 1.0, null, null, "", 42
	)
	expect_true(request["accepted"], "first attack request is accepted")
	expect_true(not duplicate_request["accepted"], "retrying an attack request is rejected")
	expect_equal(duplicate_request["reason"], "duplicate_request", "duplicate attack has a stable reason")
	expect_approx(idempotent_combat.state_for(10)["hp"], 75.0, "duplicate attack does not apply damage twice")
	var equipment_combat := CombatServiceScript.new()
	equipment_combat.register_player(2)
	equipment_combat.register_enemy(20, 100.0, 0.0)
	var equipped := equipment_combat.equip_weapon(2, {"id": "sword-rare", "family": "sword", "affixes": ["damage"]})
	var equipped_skill := equipment_combat.equip_skill(2, "spin")
	var equipment_hit := equipment_combat.try_basic_attack(2, 20, WeaponRulesScript.FAMILY_STAFF, {"strength": 10}, 0.0)
	expect_true(equipped["accepted"], "server accepts a valid weapon loadout")
	expect_true(equipped_skill["accepted"], "server accepts a compatible skill loadout")
	expect_equal(equipment_combat.loadout_for(2)["weapon"]["id"], "sword-rare", "server retains the equipped weapon")
	expect_equal(equipment_hit["skill_id"], "spin", "server ignores client family/skill in favor of equipped loadout")
	expect_approx(equipment_hit["damage"], 26.25, "equipped damage affix modifies authoritative damage")
	var no_skill_combat := CombatServiceScript.new()
	no_skill_combat.register_player(3)
	no_skill_combat.register_enemy(30, 100.0, 0.0)
	var no_skill_weapon := no_skill_combat.equip_weapon(3, {
		"id": "sword-common", "family": "sword", "rarity": "common", "basic_skill": "", "skill_rarity": "none"
	})
	var no_skill_attack := no_skill_combat.try_basic_attack(3, 30, WeaponRulesScript.FAMILY_SWORD, {"strength": 10}, 0.0)
	var rejected_skill := no_skill_combat.equip_skill(3, "slash")
	expect_true(no_skill_weapon["accepted"], "server accepts a valid no-skill weapon")
	expect_true(no_skill_attack["accepted"], "no-skill weapon still performs a basic attack")
	expect_equal(no_skill_attack["skill_id"], "", "no-skill loadout does not receive an implicit skill")
	expect_true(not rejected_skill["accepted"], "server rejects skill equip on a no-skill weapon")
	expect_equal(rejected_skill["reason"], "incompatible_skill", "no-skill rejection has a stable reason")
	var invalid_weapon := no_skill_combat.equip_weapon(3, {
		"id": "sword-invalid", "family": "sword", "rarity": "common", "basic_skill": "slash", "skill_rarity": "common"
	})
	expect_true(not invalid_weapon["accepted"], "server rejects a skill rarity incompatible with weapon rarity")
	expect_equal(invalid_weapon["reason"], "invalid_weapon_skill", "invalid weapon skill has a stable reason")
	var broken_combat := CombatServiceScript.new()
	broken_combat.register_player(4)
	var broken_weapon := broken_combat.equip_weapon(4, {
		"id": "sword-broken", "family": "sword", "condition": "broken", "durability": 0
	})
	expect_true(not broken_weapon["accepted"], "server rejects a broken weapon before loadout mutation")
	expect_equal(broken_weapon["reason"], "broken_item", "broken weapon has a stable rejection reason")
	expect_true(broken_combat.loadout_for(4)["weapon"].is_empty(), "broken weapon cannot replace the current loadout")
	var rollback_snapshot := equipment_combat.loadout_for(2)
	expect_true(equipment_combat.restore_loadout(2, rollback_snapshot), "server can restore a previous loadout snapshot")
	expect_equal(equipment_combat.loadout_for(2), rollback_snapshot, "loadout rollback preserves the full previous snapshot")
	return failures
