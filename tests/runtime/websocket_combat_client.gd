extends SceneTree

const WebSocketClientTransportScript = preload("res://client/features/network/websocket_client.gd")

var client: WebSocketClientTransport
var elapsed := 0.0
var attack_sent := false
var attack_count := 0
var last_attack_elapsed := -10.0

func _initialize() -> void:
	client = WebSocketClientTransportScript.new()
	root.add_child(client)
	client.connected.connect(_on_connected)
	client.message_received.connect(_on_message_received)
	client.connection_failed.connect(_on_connection_failed)
	var result := client.connect_to_server("ws://127.0.0.1:8080", "combat-smoke", "0.1.2")
	if result != OK:
		push_error("combat client connect call failed: %s" % result)
		quit(1)

func _process(delta: float) -> bool:
	elapsed += delta
	if attack_sent and attack_count < 4 and elapsed >= last_attack_elapsed + 0.9:
		client.send_attack_intent(1, WeaponRules.FAMILY_SWORD)
		attack_count += 1
		last_attack_elapsed = elapsed
	if elapsed >= 5.0:
		push_error("combat smoke timed out")
		quit(1)
		return true
	return false

func _on_connected(_handshake: Dictionary) -> void:
	if not attack_sent:
		attack_sent = true
		client.send_attack_intent(1, WeaponRules.FAMILY_SWORD)
		attack_count = 1
		last_attack_elapsed = elapsed

func _on_message_received(message: Dictionary) -> void:
	if message.get("type", "") != NetworkProtocol.MESSAGE_ATTACK_RESULT:
		return
	if bool(message.get("accepted", false)) and not bool(message.get("defeated", false)):
		return
	if bool(message.get("accepted", false)) and float(message.get("damage", 0.0)) > 0.0 and bool(message.get("defeated", false)):
		if int(message.get("xp_gained", 0)) != 25 or message.get("loot", {}).is_empty():
			push_error("defeat result is missing XP or loot: %s" % message)
			quit(1)
			return
		print("WebSocket combat result accepted")
		quit(0)
		return
	push_error("combat result rejected: %s" % message)
	quit(1)

func _on_connection_failed(reason: String) -> void:
	push_error("combat client connection failed: %s" % reason)
	quit(1)
