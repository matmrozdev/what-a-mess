extends TestCase

const NetworkProtocolScript = preload("res://shared/features/network/protocol.gd")

func run() -> Array[String]:
	var hello := NetworkProtocolScript.build_hello("0.1.1", "request-1")
	var encoded := NetworkProtocolScript.encode(hello)
	var decoded := NetworkProtocolScript.decode(encoded)
	var progression := NetworkProtocolScript.build_progression_state("friend-1", {"level": 2, "xp": 400, "offers": ["damage"]})
	var upgrade := NetworkProtocolScript.build_upgrade_intent("damage", 3)
	var player_state := NetworkProtocolScript.build_player_state("friend-1", {"state": "downed", "hp": 50.0, "max_hp": 100.0}, 2, false)

	expect_equal(decoded["type"], NetworkProtocolScript.MESSAGE_HELLO, "hello message type")
	expect_equal(decoded["protocol_version"], 1, "hello protocol version")
	expect_equal(decoded["request_id"], "request-1", "hello request id")
	expect_true(NetworkProtocolScript.is_supported_message(decoded), "hello is supported")
	expect_equal(progression["offers"][0], "damage", "progression state carries offers")
	expect_equal(upgrade["upgrade_id"], "damage", "upgrade intent carries selected upgrade")
	expect_equal(player_state["state"], "downed", "player state carries downed status")
	expect_equal(NetworkProtocolScript.decode("not-json"), {}, "invalid JSON is rejected")
	return failures
