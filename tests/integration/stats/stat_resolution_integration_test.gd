extends TestCase

const CreatorRulesScript = preload("res://shared/features/creator/creator_rules.gd")
const StatResolverScript = preload("res://shared/features/combat/stat_resolver.gd")
const DamageRulesScript = preload("res://shared/features/combat/damage_rules.gd")
const UpgradeEffectRulesScript = preload("res://shared/features/progression/upgrade_effect_rules.gd")
const WeaponGeneratorScript = preload("res://shared/features/loot/weapon_generator.gd")
const ReviveServiceScript = preload("res://server/features/session/revive_service.gd")

func run() -> Array[String]:
	var profile := CreatorRulesScript.create_profile("Mati", "fighter", "blue_hood")
	var weapon := WeaponGeneratorScript.generate(42, "sword", "rare")
	var stats := {"strength": 10.0, "max_hp": 120.0, "damage_percent": 0.0}
	for affix in weapon["affixes"]:
		stats = UpgradeEffectRulesScript.apply(stats, str(affix))
	var resolved := StatResolverScript.resolve(stats, {"strength": 5.0}, {"strength": 20.0})

	expect_true(not profile.is_empty(), "valid creator profile enters the stat pipeline")
	expect_equal(weapon["family"], "sword", "generated equipment retains its family")
	expect_true(weapon["affixes"].size() == 3, "rare equipment has the expected affix count")
	expect_true(resolved["strength"] > 17.0, "class base strength and equipment strength resolve together")
	expect_true(resolved["max_hp"] >= 120.0, "equipment upgrades do not lower maximum health")

	var health_stats := StatResolverScript.resolve(
		{"max_hp": profile["level"] * 10.0 + CreatorRulesScript.CLASSES[profile["class_id"]]["health"]},
		{"max_hp": 20.0},
		{}
	)
	expect_approx(health_stats["max_hp"], 150.0, "resolved max HP combines class baseline and equipment health")
	var damaged := DamageRulesScript.apply_damage(health_stats["max_hp"], 50.0, 25.0)
	expect_approx(damaged["damage"], 40.0, "damage stat integration applies resistance mitigation")
	expect_approx(damaged["remaining_hp"], 110.0, "mitigated damage produces authoritative remaining HP")

	var revive := ReviveServiceScript.new()
	revive.register_player("player-1", 1, health_stats["max_hp"])
	expect_true(revive.apply_damage("player-1", damaged["damage"], 1.0), "authoritative service accepts resolved damage")
	expect_approx(revive.players["player-1"]["hp"], damaged["remaining_hp"], "revive state stores HP from the resolved damage pipeline")

	var invalid_weapon := WeaponGeneratorScript.generate(42, "hammer", "rare")
	expect_true(invalid_weapon.is_empty(), "unsupported equipment payload is rejected")
	return failures
