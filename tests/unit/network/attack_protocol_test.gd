extends TestCase

const NetworkProtocolScript = preload("res://shared/features/network/protocol.gd")

func run() -> Array[String]:
	var intent := NetworkProtocolScript.build_attack_intent(1, "sword", 3)
	var skilled_intent := NetworkProtocolScript.build_attack_intent(2, "staff", 4, "fire_bolt")
	var result := NetworkProtocolScript.build_attack_result({"accepted": true, "damage": 25.0})

	expect_equal(intent["type"], NetworkProtocolScript.MESSAGE_ATTACK_INTENT, "attack intent type")
	expect_equal(intent["enemy_id"], 1, "attack target id")
	expect_equal(intent["weapon_family"], "sword", "attack weapon family")
	expect_true(not intent.has("skill_id"), "legacy attack intent omits optional skill")
	expect_equal(skilled_intent["skill_id"], "fire_bolt", "attack skill payload")
	expect_equal(result["type"], NetworkProtocolScript.MESSAGE_ATTACK_RESULT, "attack result type")
	return failures
