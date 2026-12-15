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
	if not arena.get_node("HUD/Offers").text.contains("Press Tab to choose"):
		_fail("upgrade offers expose the Tab upgrade panel")
		return
	if int(arena.local_stats.get("damage_percent", 0)) != 15 or int(arena.local_stats.get("max_hp", 0)) != 125:
		_fail("authoritative upgrade stats are stored")
		return

	var open_panel := InputEventKey.new()
	open_panel.pressed = true
	open_panel.keycode = KEY_TAB
	arena._unhandled_input(open_panel)
	if not arena.upgrade_panel.visible:
		_fail("Tab opens the upgrade panel")
		return

	arena._on_upgrade_selected("fortify")
	if transport.sent_upgrade_ids != ["fortify"] or arena.upgrade_panel.visible:
		_fail("upgrade card sends the selected upgrade and closes the panel")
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
