extends TestCase

const EnemyAiServiceScript = preload("res://server/features/enemies/enemy_ai_service.gd")

func run() -> Array[String]:
	var service := EnemyAiServiceScript.new()
	service.register_enemy(1, Vector3.ZERO, 4.0, 10.0, 0.75, 1.0)
	service.register_enemy(2, Vector3(0.0, 0.0, 4.0), 4.0, 6.0, 0.75, 0.5)
	var players := {
		10: Vector3(2.0, 0.0, 0.0),
		20: Vector3(0.0, 0.0, 2.0)
	}

	var first := service.tick(players, 0.5, 0.0)
	expect_equal(first.size(), 2, "multiple enemies can emit independent damage events")
	expect_equal(first[0]["player_id"], 10, "first enemy selects its nearest player")
	expect_equal(first[1]["player_id"], 20, "second enemy selects its nearest player")
	expect_equal(service.tick(players, 0.1, 0.25).size(), 0, "each enemy cooldown is independent")
	var second := service.tick(players, 0.1, 0.5)
	expect_equal(second.size(), 1, "only the shorter cooldown becomes ready")
	expect_equal(second[0]["enemy_id"], 2, "shorter cooldown enemy attacks first")

	var tie_service := EnemyAiServiceScript.new()
	tie_service.register_enemy(7, Vector3.ZERO, 0.0, 1.0, 0.0, 1.0)
	var tie_players := {20: Vector3(1.0, 0.0, 0.0), 10: Vector3(-1.0, 0.0, 0.0)}
	expect_equal(tie_service.target_for(7, tie_players), 10, "equal-distance targets resolve deterministically")
	return failures
