extends TestCase

const EnemyAiServiceScript = preload("res://server/features/enemies/enemy_ai_service.gd")

func run() -> Array[String]:
	var service := EnemyAiServiceScript.new()
	service.set_update_budget(2)
	for enemy_id in range(5):
		expect_true(service.register_enemy(enemy_id, Vector3.ZERO, 1.0), "enemy registers under entity budget")

	service.tick({10: Vector3(20.0, 0.0, 0.0)}, 1.0, 0.0)
	var first_stats := service.performance_stats()
	service.tick({10: Vector3(20.0, 0.0, 0.0)}, 1.0, 1.0)
	var second_stats := service.performance_stats()
	service.tick({10: Vector3(20.0, 0.0, 0.0)}, 1.0, 2.0)
	var third_stats := service.performance_stats()

	expect_equal(first_stats["updates_last_tick"], 2, "AI respects per-tick update budget")
	expect_equal(first_stats["skipped_last_tick"], 3, "AI exposes skipped entities for cadence diagnostics")
	expect_equal(second_stats["updates_last_tick"], 2, "AI keeps a bounded update count on the next tick")
	expect_equal(third_stats["updates_last_tick"], 2, "AI continues rotating the update window")
	expect_equal(third_stats["tick_count"], 3, "AI records processed ticks")

	var full_service := EnemyAiServiceScript.new()
	for enemy_id in range(EnemyAiServiceScript.MAX_ACTIVE_ENEMIES):
		expect_true(full_service.register_enemy(enemy_id, Vector3.ZERO), "enemy registers up to active entity cap")
	expect_true(not full_service.register_enemy(EnemyAiServiceScript.MAX_ACTIVE_ENEMIES, Vector3.ZERO), "enemy beyond active entity cap is rejected")
	return failures
