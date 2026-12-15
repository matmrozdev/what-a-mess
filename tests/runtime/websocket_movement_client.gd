extends SceneTree

const WebSocketClientTransportScript = preload("res://client/features/network/websocket_client.gd")

var client: WebSocketClientTransport
var elapsed := 0.0
var expected_player_id := -1
var sends_movement := false
var movement_sent := false
var movement_vector := Vector2.RIGHT
var expected_max_x := INF

func _initialize() -> void:
	expected_player_id = int(OS.get_environment("CO_ZA_SZPONT_EXPECT_PLAYER_ID"))
	sends_movement = OS.get_environment("CO_ZA_SZPONT_SEND_MOVEMENT") == "1"
	var configured_x := OS.get_environment("CO_ZA_SZPONT_MOVEMENT_X")
	if not configured_x.is_empty():
		movement_vector = Vector2(float(configured_x), 0.0)
	var configured_max_x := OS.get_environment("CO_ZA_SZPONT_EXPECT_MAX_X")
	if not configured_max_x.is_empty():
		expected_max_x = float(configured_max_x)
	client = WebSocketClientTransportScript.new()
	root.add_child(client)
	client.connected.connect(_on_connected)
	client.message_received.connect(_on_message_received)
	client.connection_failed.connect(_on_connection_failed)
	var result := client.connect_to_server("ws://127.0.0.1:8080", OS.get_environment("CO_ZA_SZPONT_CLIENT_NAME"), "0.1.2")
	if result != OK:
		push_error("movement client connect call failed: %s" % result)
		quit(1)

func _process(delta: float) -> bool:
	elapsed += delta
	if elapsed >= 8.0:
		push_error("movement smoke timed out")
		quit(1)
	return false

func _on_connected(_handshake: Dictionary) -> void:
	if sends_movement and not movement_sent:
		movement_sent = true
		for _index in 4:
			client.send_movement_intent(movement_vector)

func _on_message_received(message: Dictionary) -> void:
	if message.get("type", "") != NetworkProtocol.MESSAGE_POSITION_SNAPSHOT:
		return
	if int(message.get("player_id", -1)) != expected_player_id:
		return
	var position: Dictionary = message.get("position", {})
	var observed_x := float(position.get("x", 0.0))
	if observed_x > 0.1 and observed_x <= expected_max_x:
		print("WebSocket movement snapshot observed for peer %d" % expected_player_id)
		quit(0)

func _on_connection_failed(reason: String) -> void:
	push_error("movement client connection failed: %s" % reason)
	quit(1)
