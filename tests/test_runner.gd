extends SceneTree

const TEST_PATHS := [
	"res://tests/unit/session/session_rules_test.gd",
	"res://tests/unit/session/invite_account_provisioner_test.gd",
	"res://tests/unit/enemies/enemy_ai_service_test.gd",
	"res://tests/unit/enemies/enemy_archetypes_test.gd",
	"res://tests/unit/enemies/enemy_ai_performance_test.gd",
	"res://tests/unit/enemies/enemy_asset_registry_test.gd",
	"res://tests/unit/session/lobby_rules_test.gd",
	"res://tests/unit/session/death_rules_test.gd",
	"res://tests/unit/scaling/scaling_rules_test.gd",
	"res://tests/unit/progression/xp_rules_test.gd",
	"res://tests/unit/progression/progression_rules_test.gd",
	"res://tests/unit/progression/upgrade_effect_rules_test.gd",
	"res://tests/unit/progression/level_up_choice_presenter_test.gd",
	"res://tests/unit/progression/character_stats_presenter_test.gd",
	"res://tests/unit/loot/weapon_generator_test.gd",
	"res://tests/unit/loot/item_identity_test.gd",
	"res://tests/unit/loot/item_name_generator_test.gd",
	"res://tests/unit/loot/weapon_condition_rules_test.gd",
	"res://tests/unit/loot/weapon_skill_rarity_rules_test.gd",
	"res://tests/unit/loot/weapon_balance_rules_test.gd",
	"res://tests/unit/loot/inventory_rules_test.gd",
	"res://tests/unit/inventory/inventory_grid_presenter_test.gd",
	"res://tests/unit/inventory/item_presentation_presenter_test.gd",
	"res://tests/unit/inventory/item_appearance_presenter_test.gd",
	"res://tests/unit/inventory/item_generator_presenter_test.gd",
	"res://tests/unit/loot/equipment_rules_test.gd",
	"res://tests/unit/effects/effects_rules_test.gd",
	"res://tests/unit/effects/effect_hud_presenter_test.gd",
	"res://tests/unit/ui/ui_tokens_test.gd",
	"res://tests/unit/ui/rarity_presenter_test.gd",
	"res://tests/unit/director/director_rules_test.gd",
	"res://tests/unit/characters/character_visual_rules_test.gd",
	"res://tests/unit/characters/character_asset_registry_test.gd",
	"res://tests/unit/world/forest_rules_test.gd",
	"res://tests/unit/world/forest_asset_registry_test.gd",
	"res://tests/unit/tooling/release_reproducibility_test.gd",
	"res://tests/unit/creator/creator_rules_test.gd",
	"res://tests/unit/creator/creator_polish_presenter_test.gd",
	"res://tests/unit/ui/accessibility_presenter_test.gd",
	"res://tests/unit/settings/settings_presenter_test.gd",
	"res://tests/unit/settings/keybinds_presenter_test.gd",
	"res://tests/unit/audio/audio_feedback_presenter_test.gd",
	"res://tests/unit/stats/stat_resolution_coverage_test.gd",
	"res://tests/unit/persistence/persistence_service_test.gd",
	"res://tests/unit/observability/observability_service_test.gd",
	"res://tests/unit/network/protocol_test.gd",
	"res://tests/unit/network/movement_protocol_test.gd",
	"res://tests/unit/network/attack_protocol_test.gd",
	"res://tests/unit/movement/movement_rules_test.gd",
	"res://tests/unit/movement/snapshot_reconciliation_test.gd",
	"res://tests/unit/session/health_hud_presenter_test.gd",
	"res://tests/unit/session/player_stats_hud_presenter_test.gd",
	"res://tests/unit/session/health_bar_presenter_test.gd",
	"res://tests/unit/session/party_frame_presenter_test.gd",
	"res://tests/unit/session/lobby_presenter_test.gd",
	"res://tests/unit/session/revive_prompt_presenter_test.gd",
	"res://tests/unit/movement/reconnect_status_test.gd",
	"res://tests/unit/combat/combat_rules_test.gd",
	"res://tests/unit/combat/attack_rules_test.gd",
	"res://tests/unit/combat/combat_asset_registry_test.gd",
	"res://tests/unit/combat/combat_floating_text_presenter_test.gd",
	"res://tests/unit/combat/skill_resource_presenter_test.gd",
	"res://tests/unit/combat/skill_bar_presenter_test.gd",
	"res://tests/unit/combat/weapon_quality_presenter_test.gd",
	"res://tests/integration/session/session_scaling_integration_test.gd",
	"res://tests/integration/session/invite_account_provisioning_integration_test.gd",
	"res://tests/integration/session/session_reconnect_integration_test.gd",
	"res://tests/integration/session/revive_service_integration_test.gd",
	"res://tests/integration/session/new_session_reset_integration_test.gd",
	"res://tests/integration/session/session_lifecycle_integration_test.gd",
	"res://tests/integration/session/run_reset_integration_test.gd",
	"res://tests/integration/progression/progression_service_integration_test.gd",
	"res://tests/integration/loot/loot_generator_integration_test.gd",
	"res://tests/integration/loot/inventory_service_integration_test.gd",
	"res://tests/integration/loot/inventory_ttl_cleanup_integration_test.gd",
	"res://tests/integration/effects/effects_integration_test.gd",
	"res://tests/integration/director/director_integration_test.gd",
	"res://tests/integration/characters/visual_contract_integration_test.gd",
	"res://tests/integration/creator/creator_session_integration_test.gd",
	"res://tests/integration/stats/stat_resolution_integration_test.gd",
	"res://tests/integration/creator/creator_profile_persistence_integration_test.gd",
	"res://tests/integration/persistence/persistence_service_integration_test.gd",
	"res://tests/integration/persistence/movement_runtime_persistence_integration_test.gd",
	"res://tests/integration/persistence/inventory_runtime_persistence_integration_test.gd",
	"res://tests/integration/observability/observability_service_integration_test.gd",
	"res://tests/integration/network/handshake_integration_test.gd",
	"res://tests/integration/movement/movement_service_integration_test.gd",
	"res://tests/integration/combat/combat_service_integration_test.gd",
	"res://tests/integration/combat/enemy_damage_service_integration_test.gd",
	"res://tests/integration/enemies/enemy_ai_service_integration_test.gd",
	"res://tests/integration/enemies/enemy_ai_archetypes_integration_test.gd"
]

func _init() -> void:
	load("res://tests/support/test_case.gd")
	var total_failures := 0
	for test_path in TEST_PATHS:
		var test_script = load(test_path)
		if test_script == null:
			push_error("FAIL %s: script could not be loaded" % test_path)
			total_failures += 1
			continue
		var test_case = test_script.new()
		var failures: Array[String] = test_case.run()
		if failures.is_empty():
			print("PASS %s" % test_path)
		else:
			for failure in failures:
				push_error("FAIL %s: %s" % [test_path, failure])
			total_failures += failures.size()

	if total_failures == 0:
		print("All tests passed")
		quit(0)
	else:
		push_error("%d test assertion(s) failed" % total_failures)
		quit(1)
