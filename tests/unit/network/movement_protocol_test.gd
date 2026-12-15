extends TestCase

const NetworkProtocolScript = preload("res://shared/features/network/protocol.gd")

func run() -> Array[String]:
	var intent := NetworkProtocolScript.build_movement_intent(Vector2(1.0, -0.5), 12)
	var snapshot := NetworkProtocolScript.build_position_snapshot(7, Vector3(1.0, 2.0, 3.0), 44)

	expect_equal(intent["type"], NetworkProtocolScript.MESSAGE_MOVEMENT_INTENT, "movement intent type")
	expect_equal(intent["input"]["x"], 1.0, "movement intent x")
	expect_equal(intent["client_tick"], 12, "movement intent tick")
	expect_equal(snapshot["type"], NetworkProtocolScript.MESSAGE_POSITION_SNAPSHOT, "snapshot type")
	expect_equal(snapshot["position"]["z"], 3.0, "snapshot z position")
	return failures

