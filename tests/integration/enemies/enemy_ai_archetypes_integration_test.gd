extends TestCase

const EnemyAiServiceScript = preload("res://server/features/enemies/enemy_ai_service.gd")

func run() -> Array[String]:
	var service := EnemyAiServiceScript.new()
	service.register_enemy_archetype(1, "mushroom", "normal", Vector3.ZERO)
	service.register_enemy_archetype(2, "mushroom", "jumping", Vector3.ZERO)
	service.register_enemy_archetype(3, "mushroom", "giant", Vector3.ZERO)
	service.register_enemy_archetype(4, "goblin", "archer", Vector3(2.0, 0.0, 0.0))
	var players := {10: Vector3(4.0, 0.0, 0.0)}
	var first_events := service.tick(players, 0.5, 0.0)

	expect_approx(service.position_for(1).x, 1.0, "normal enemy advances at its profile speed")
	expect_approx(service.position_for(2).x, 3.5, "jumping enemy advances with a leap burst")
	expect_approx(service.position_for(3).x, 0.45, "giant enemy advances slowly")
	expect_true(service.position_for(4).x < 2.0, "archer retreats to maintain preferred range")
	var first_archer_attacks := 0
	for event in first_events:
		if event.get("enemy_id", -1) == 4:
			first_archer_attacks += 1
	expect_equal(first_archer_attacks, 1, "archer can attack from long range")

	var cooldown_events := service.tick(players, 0.1, 1.0)
	var archer_attacks := 0
	for event in cooldown_events:
		if event.get("enemy_id", -1) == 4:
			archer_attacks += 1
	expect_equal(archer_attacks, 0, "archer cooldown blocks an early repeat attack")
	return failures
