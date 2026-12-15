extends TestCase

const MovementRulesScript = preload("res://shared/features/movement/movement_rules.gd")

func run() -> Array[String]:
	var safe := MovementRulesScript.sanitize_intent(Vector2(3.0, 4.0))
	var invalid := MovementRulesScript.sanitize_intent(Vector2(INF, 0.0))
	var velocity := MovementRulesScript.velocity_from_intent(Vector2(0.0, -1.0), 5.0)
	var outside := MovementRulesScript.clamp_to_arena(Vector3(100.0, 2.0, -100.0))

	expect_approx(safe.length(), 1.0, "intent is normalized to maximum length")
	expect_equal(invalid, Vector2.ZERO, "non-finite intent is rejected")
	expect_equal(velocity, Vector3(0.0, 0.0, -5.0), "intent becomes world velocity")
	expect_equal(outside, Vector3(25.0, 2.0, -25.0), "position is clamped to arena")
	return failures

