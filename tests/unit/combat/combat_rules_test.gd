extends TestCase

const StatResolverScript = preload("res://shared/features/combat/stat_resolver.gd")
const DamageRulesScript = preload("res://shared/features/combat/damage_rules.gd")
const CooldownRulesScript = preload("res://shared/features/combat/cooldown_rules.gd")
const RequirementRulesScript = preload("res://shared/features/combat/requirement_rules.gd")
const DeterministicRngScript = preload("res://shared/features/combat/deterministic_rng.gd")
const WeaponRulesScript = preload("res://shared/features/combat/weapon_rules.gd")

func run() -> Array[String]:
	var stats := StatResolverScript.resolve(
		{"strength": 10.0},
		{"strength": 5.0, "armor": 2.0},
		{"strength": 20.0}
	)
	expect_approx(stats["strength"], 18.0, "flat and percent stats combine")
	expect_approx(stats["armor"], 2.0, "new flat stat is included")

	var damage := DamageRulesScript.apply_damage(100.0, 50.0, 100.0)
	expect_approx(damage["damage"], 25.0, "resistance mitigates damage")
	expect_approx(damage["remaining_hp"], 75.0, "remaining HP is calculated")
	expect_true(not damage["defeated"], "surviving target is not defeated")

	expect_approx(CooldownRulesScript.effective_cooldown(10.0, 25.0), 7.5, "cooldown reduction applies")
	expect_approx(CooldownRulesScript.effective_cooldown(10.0, 100.0), 0.5, "cooldown reduction is capped")
	expect_true(CooldownRulesScript.is_ready(0.0), "zero cooldown is ready")

	expect_true(RequirementRulesScript.meets_requirements({"strength": 10}, {"strength": 8}), "requirements pass")
	expect_true(not RequirementRulesScript.meets_requirements({"strength": 7}, {"strength": 8}), "requirements fail")

	var first_roll := DeterministicRngScript.roll_int(123, 4, 1, 100)
	var second_roll := DeterministicRngScript.roll_int(123, 4, 1, 100)
	expect_equal(first_roll, second_roll, "same seed produces same integer")
	expect_true(first_roll >= 1 and first_roll <= 100, "integer stays in range")
	expect_approx(WeaponRulesScript.basic_range(WeaponRulesScript.FAMILY_SWORD), 2.5, "sword has a short attack range")
	expect_approx(WeaponRulesScript.basic_range(WeaponRulesScript.FAMILY_STAFF), 8.0, "staff has a longer attack range")
	expect_true(WeaponRulesScript.is_supported_family(WeaponRulesScript.FAMILY_SWORD), "sword family is supported")
	expect_true(WeaponRulesScript.is_skill_compatible(WeaponRulesScript.FAMILY_SWORD, "slash"), "sword accepts slash")
	expect_true(not WeaponRulesScript.is_skill_compatible(WeaponRulesScript.FAMILY_SWORD, "fire_bolt"), "sword rejects staff skill")
	expect_true(not WeaponRulesScript.is_supported_skill("unknown_skill"), "unknown skill is rejected")
	return failures
