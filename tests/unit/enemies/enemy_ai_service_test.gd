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
	return failures
