extends TestCase

const EnemyAiServiceScript = preload("res://server/features/enemies/enemy_ai_service.gd")

func run() -> Array[String]:
	var service := EnemyAiServiceScript.new()
	service.register_enemy(4, Vector3.ZERO, 2.0, 8.0, 0.25, 2.0)
	var players := {
		9: Vector3(3.0, 0.0, 0.0),
		2: Vector3(1.0, 0.0, 0.0)
	}

	expect_equal(service.target_for(4, players), 2, "AI selects the nearest player")
	var first_tick := service.tick(players, 0.25, 0.0)
	expect_equal(first_tick.size(), 0, "enemy does not attack before reaching range")
	expect_approx(service.position_for(4).x, 0.5, "enemy moves toward the nearest player")

	var second_tick := service.tick(players, 0.25, 0.25)
	expect_equal(second_tick.size(), 1, "enemy emits a damage event in attack range")
	expect_equal(second_tick[0]["player_id"], 2, "damage event targets the nearest player")
	expect_equal(second_tick[0]["type"], "enemy_damage", "damage event has a stable type")

	var lock_service := EnemyAiServiceScript.new()
	lock_service.register_enemy(5, Vector3.ZERO, 1.0, 4.0, 0.5, 1.0)
	var lock_players := {1: Vector3(3.0, 0.0, 0.0), 2: Vector3(3.5, 0.0, 0.0)}
	expect_equal(lock_service.target_for(5, lock_players), 1, "initial target lock is nearest")
	lock_players[2] = Vector3(2.5, 0.0, 0.0)
	expect_equal(lock_service.target_for(5, lock_players), 1, "small distance changes do not break target lock")
	lock_players.erase(1)
	expect_equal(lock_service.target_for(5, lock_players), 2, "disconnecting the locked player retargets immediately")

	var boundary_service := EnemyAiServiceScript.new()
	boundary_service.register_enemy(6, Vector3(24.9, 0.0, 0.0), 10.0)
	boundary_service.tick({3: Vector3(100.0, 0.0, 0.0)}, 1.0, 0.0)
	expect_approx(boundary_service.position_for(6).x, 25.0, "enemy movement is clamped to arena bounds")
	return failures
