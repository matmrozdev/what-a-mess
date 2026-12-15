extends SceneTree

const ArenaScene = preload("res://client/features/arena/arena.tscn")
const TransportScript = preload("res://client/features/network/websocket_client.gd")

class RecordingTransport extends TransportScript:
	var sent_upgrade_ids: Array[String] = []

	func send_upgrade_intent(upgrade_id: String) -> Error:
		sent_upgrade_ids.append(upgrade_id)
		return OK

func _init() -> void:
	var arena := ArenaScene.instantiate()
	arena.name = "UpgradeHudSmokeArena"
	root.add_child(arena)
	await process_frame

	var transport := RecordingTransport.new()
	arena.network_transport = transport
	arena._on_message_received({
		"type": NetworkProtocol.MESSAGE_PROGRESSION_STATE,
		"level": 4,
		"xp": 120,
		"offers": ["swift", "fortify", "focus"],
		"stats": {"damage_percent": 15, "cooldown_reduction_percent": 10, "movement_speed_percent": 5, "max_hp": 125}
	})
	await process_frame
	if arena.local_level != 4 or arena.local_offers != ["swift", "fortify", "focus"]:
		_fail("progression state stores upgrade offers")
		return
	if not arena.get_node("HUD/Offers").text.contains("1: swift") or not arena.get_node("HUD/Offers").text.contains("3: focus"):
		_fail("upgrade offers are rendered with keyboard choices")
		return
	if not arena.get_node("HUD/Stats").text.contains("Damage +15%") or not arena.get_node("HUD/Stats").text.contains("Max HP 125"):
		_fail("authoritative upgrade stats are rendered")
		return

	var choice := InputEventKey.new()
	choice.pressed = true
	choice.keycode = KEY_2
	arena._unhandled_input(choice)
	if transport.sent_upgrade_ids != ["fortify"]:
		_fail("keyboard choice sends the selected upgrade")
		return

	arena._on_message_received({"type": NetworkProtocol.MESSAGE_UPGRADE_RESULT, "accepted": true, "upgrade_id": "fortify"})
	await process_frame
	if not arena.get_node("HUD/Offers").text.contains("Upgrade applied: fortify"):
		_fail("accepted upgrade feedback is rendered")
		return
	arena._on_message_received({"type": NetworkProtocol.MESSAGE_UPGRADE_RESULT, "accepted": false})
	await process_frame
	if not arena.get_node("HUD/Offers").text.contains("Upgrade unavailable"):
		_fail("rejected upgrade feedback is rendered")
		return

	print("Upgrade HUD presentation accepted")
	arena.queue_free()
	await process_frame
	transport.free()
	quit(0)

func _fail(message: String) -> void:
	push_error(message)
	quit(1)
