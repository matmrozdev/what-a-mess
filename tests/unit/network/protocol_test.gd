extends TestCase

const NetworkProtocolScript = preload("res://shared/features/network/protocol.gd")

func run() -> Array[String]:
	var hello := NetworkProtocolScript.build_hello("0.1.1", "request-1")
	var encoded := NetworkProtocolScript.encode(hello)
	var decoded := NetworkProtocolScript.decode(encoded)
	var progression := NetworkProtocolScript.build_progression_state("friend-1", {"level": 2, "xp": 400, "offers": ["damage"]})
	var upgrade := NetworkProtocolScript.build_upgrade_intent("damage", 3)
	var player_state := NetworkProtocolScript.build_player_state("friend-1", {"state": "downed", "hp": 50.0, "max_hp": 100.0}, 2, false)
	var enemy_spawn := NetworkProtocolScript.build_enemy_spawn(7, "wolf", "gray", Vector3(1.0, 1.0, 2.0), 40.0, 40.0)
	var enemy_despawn := NetworkProtocolScript.build_enemy_despawn(7)
	var enemy_state := NetworkProtocolScript.build_enemy_state(7, Vector3.ZERO, 20.0, 40.0)
	var reward := NetworkProtocolScript.build_attack_result({"accepted": true, "defeated": true, "xp_gained": 25, "reward": {"xp_gained": 25}})

	expect_equal(decoded["type"], NetworkProtocolScript.MESSAGE_HELLO, "hello message type")
	expect_equal(decoded["protocol_version"], 1, "hello protocol version")
	expect_equal(decoded["request_id"], "request-1", "hello request id")
	expect_true(NetworkProtocolScript.is_supported_message(decoded), "hello is supported")
	expect_equal(progression["offers"][0], "damage", "progression state carries offers")
	expect_equal(upgrade["upgrade_id"], "damage", "upgrade intent carries selected upgrade")
	expect_equal(player_state["state"], "downed", "player state carries downed status")
	expect_equal(enemy_spawn["type"], NetworkProtocolScript.MESSAGE_ENEMY_SPAWN, "enemy spawn has network type")
	expect_equal(enemy_spawn["variant"], "gray", "enemy spawn carries catalog variant")
	expect_equal(enemy_despawn["reason"], "defeated", "enemy despawn carries reason")
	expect_equal(enemy_state["hp"], 20.0, "enemy state carries current HP")
	expect_equal(reward["reward"]["xp_gained"], 25, "attack result carries authoritative reward XP")
	expect_equal(NetworkProtocolScript.decode("not-json"), {}, "invalid JSON is rejected")
	return failures
