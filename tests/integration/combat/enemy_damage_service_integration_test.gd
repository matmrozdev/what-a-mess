extends TestCase

const EnemyDamageServiceScript = preload("res://server/features/combat/enemy_damage_service.gd")

func run() -> Array[String]:
	var service := EnemyDamageServiceScript.new()
	service.register_enemy(1, Vector3(0.0, 1.0, 0.0), 12.0)
	var players := {7: Vector3(1.0, 1.0, 0.0), 8: Vector3(20.0, 1.0, 0.0)}
	var first_hit := service.tick(players, 0.0)
	expect_equal(first_hit.size(), 1, "enemy hits only a nearby player")
	expect_equal(first_hit[0]["player_id"], 7, "nearby player receives the damage event")
	expect_equal(service.tick(players, 0.5).size(), 0, "enemy respects attack interval")
	expect_equal(service.tick(players, 1.0).size(), 1, "enemy can attack again after interval")
	return failures
