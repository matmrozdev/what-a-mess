extends TestCase

const MovementServiceScript = preload("res://server/features/movement/movement_service.gd")

func run() -> Array[String]:
	var service := MovementServiceScript.new()
	service.register_player(7, Vector3.ZERO, 5.0)
	var accepted := service.apply_intent(7, Vector2(1.0, 0.0), 1.0)
	var rejected := service.apply_intent(99, Vector2(1.0, 0.0), 1.0)

	expect_true(accepted, "registered player intent is accepted")
	expect_equal(service.position_for(7), Vector3(1.25, 0.0, 0.0), "server applies bounded authoritative movement tick")
	expect_true(not rejected, "unknown player intent is rejected")
	expect_equal(service.position_for(99), Vector3.ZERO, "unknown player has no state")
	return failures
