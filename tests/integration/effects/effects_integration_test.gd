extends TestCase

const StatusRulesScript = preload("res://shared/features/effects/status_rules.gd")
const ReactionRulesScript = preload("res://shared/features/effects/reaction_rules.gd")
const CombatServiceScript = preload("res://server/features/combat/combat_service.gd")

func run() -> Array[String]:
	var statuses := StatusRulesScript.apply_status({}, "chilled", 2.0, 1.0)
	var reaction := ReactionRulesScript.reaction_for("ice", "impact")
	var expired := StatusRulesScript.tick(statuses, 1.0)

	expect_equal(reaction, "shatter", "impact reaction is resolved")
	expect_true(not expired.has("chilled"), "expired status is removed")
	var combat := CombatServiceScript.new()
	combat.register_player(1)
	combat.register_enemy(9, 200.0)
	expect_true(combat.equip_relic(1, "relic-might")["accepted"], "combat accepts a relic in an empty slot")
	var fire_hit := combat.try_basic_attack(1, 9, "staff", {"intelligence": 10.0}, 0.0, null, null, "fire_bolt")
	expect_true(fire_hit["accepted"], "fire skill applies through combat runtime")
	expect_true(combat.effect_state_for(9)["statuses"].has("burning"), "fire skill applies burning status")
	var lightning_hit := combat.try_basic_attack(1, 9, "sword", {"strength": 10.0}, 1.0, null, null, "volley")
	expect_equal(lightning_hit.get("reaction", ""), "overload", "fire and lightning resolve an overload reaction")
	expect_equal(combat.effect_state_for(9)["reactions"].size(), 1, "reaction is retained in enemy effect state")
	combat.tick_effects(3.0)
	expect_true(not combat.effect_state_for(9)["statuses"].has("burning"), "combat runtime expires burning statuses")
	for reaction_index in 20:
		combat.enemy_effects[9]["reactions"].append("synthetic")
	# Reactions are bounded when the combat tick processes live enemy state.
	combat.tick_effects(0.0)
	expect_true(combat.effect_state_for(9)["reactions"].size() <= 16, "combat runtime bounds retained reactions")
	var rune_combat := CombatServiceScript.new()
	rune_combat.register_player(2)
	rune_combat.register_enemy(10, 100.0)
	expect_true(rune_combat.equip_rune(2, "rune-fire")["accepted"], "combat accepts a rune in an empty slot")
	return failures
