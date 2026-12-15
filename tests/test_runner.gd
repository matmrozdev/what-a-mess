extends SceneTree

const TESTS := [
	preload("res://tests/unit/session/session_rules_test.gd"),
	preload("res://tests/unit/session/invite_account_provisioner_test.gd"),
	preload("res://tests/unit/enemies/enemy_ai_service_test.gd"),
	preload("res://tests/unit/enemies/enemy_archetypes_test.gd"),
	preload("res://tests/unit/enemies/enemy_ai_performance_test.gd"),
	preload("res://tests/unit/session/lobby_rules_test.gd"),
	preload("res://tests/unit/session/death_rules_test.gd"),
	preload("res://tests/unit/scaling/scaling_rules_test.gd"),
	preload("res://tests/unit/progression/xp_rules_test.gd"),
	preload("res://tests/unit/progression/progression_rules_test.gd"),
	preload("res://tests/unit/progression/upgrade_effect_rules_test.gd"),
	preload("res://tests/unit/progression/character_stats_presenter_test.gd"),
	preload("res://tests/unit/loot/weapon_generator_test.gd"),
	preload("res://tests/unit/loot/inventory_rules_test.gd"),
	preload("res://tests/unit/inventory/inventory_grid_presenter_test.gd"),
	preload("res://tests/unit/effects/effects_rules_test.gd"),
	preload("res://tests/unit/effects/effect_hud_presenter_test.gd"),
	preload("res://tests/unit/ui/ui_tokens_test.gd"),
	preload("res://tests/unit/director/director_rules_test.gd"),
	preload("res://tests/unit/characters/character_visual_rules_test.gd"),
	preload("res://tests/unit/world/forest_rules_test.gd"),
	preload("res://tests/unit/tooling/release_reproducibility_test.gd"),
	preload("res://tests/unit/creator/creator_rules_test.gd"),
	preload("res://tests/unit/creator/creator_polish_presenter_test.gd"),
	preload("res://tests/unit/ui/accessibility_presenter_test.gd"),
	preload("res://tests/unit/settings/settings_presenter_test.gd"),
	preload("res://tests/unit/settings/keybinds_presenter_test.gd"),
	preload("res://tests/unit/audio/audio_feedback_presenter_test.gd"),
	preload("res://tests/unit/stats/stat_resolution_coverage_test.gd"),
	preload("res://tests/unit/persistence/persistence_service_test.gd"),
	preload("res://tests/unit/observability/observability_service_test.gd"),
	preload("res://tests/unit/network/protocol_test.gd"),
	preload("res://tests/unit/network/movement_protocol_test.gd"),
	preload("res://tests/unit/network/attack_protocol_test.gd"),
	preload("res://tests/unit/movement/movement_rules_test.gd"),
	preload("res://tests/unit/movement/snapshot_reconciliation_test.gd"),
	preload("res://tests/unit/session/health_hud_presenter_test.gd"),
	preload("res://tests/unit/session/revive_prompt_presenter_test.gd"),
	preload("res://tests/unit/movement/reconnect_status_test.gd"),
	preload("res://tests/unit/combat/combat_rules_test.gd"),
	preload("res://tests/unit/combat/attack_rules_test.gd"),
	preload("res://tests/unit/combat/combat_floating_text_presenter_test.gd"),
	preload("res://tests/integration/session/session_scaling_integration_test.gd"),
	preload("res://tests/integration/session/invite_account_provisioning_integration_test.gd"),
	preload("res://tests/integration/session/session_reconnect_integration_test.gd"),
	preload("res://tests/integration/session/revive_service_integration_test.gd"),
	preload("res://tests/integration/session/new_session_reset_integration_test.gd"),
	preload("res://tests/integration/progression/progression_service_integration_test.gd"),
	preload("res://tests/integration/loot/loot_generator_integration_test.gd"),
	preload("res://tests/integration/loot/inventory_service_integration_test.gd"),
	preload("res://tests/integration/loot/inventory_ttl_cleanup_integration_test.gd"),
	preload("res://tests/integration/effects/effects_integration_test.gd"),
	preload("res://tests/integration/director/director_integration_test.gd"),
	preload("res://tests/integration/characters/visual_contract_integration_test.gd"),
	preload("res://tests/integration/creator/creator_session_integration_test.gd"),
	preload("res://tests/integration/stats/stat_resolution_integration_test.gd"),
	preload("res://tests/integration/creator/creator_profile_persistence_integration_test.gd"),
	preload("res://tests/integration/persistence/persistence_service_integration_test.gd"),
	preload("res://tests/integration/persistence/movement_runtime_persistence_integration_test.gd"),
	preload("res://tests/integration/persistence/inventory_runtime_persistence_integration_test.gd"),
	preload("res://tests/integration/observability/observability_service_integration_test.gd"),
	preload("res://tests/integration/network/handshake_integration_test.gd"),
	preload("res://tests/integration/movement/movement_service_integration_test.gd"),
	preload("res://tests/integration/combat/combat_service_integration_test.gd"),
	preload("res://tests/integration/combat/enemy_damage_service_integration_test.gd"),
	preload("res://tests/integration/enemies/enemy_ai_service_integration_test.gd"),
	preload("res://tests/integration/enemies/enemy_ai_archetypes_integration_test.gd")
]

func _init() -> void:
	var total_failures := 0
	for test_script in TESTS:
		var test_case = test_script.new()
		var failures: Array[String] = test_case.run()
		if failures.is_empty():
			print("PASS %s" % test_script.resource_path)
		else:
			for failure in failures:
				push_error("FAIL %s: %s" % [test_script.resource_path, failure])
			total_failures += failures.size()

	if total_failures == 0:
		print("All tests passed")
		quit(0)
	else:
		push_error("%d test assertion(s) failed" % total_failures)
		quit(1)
