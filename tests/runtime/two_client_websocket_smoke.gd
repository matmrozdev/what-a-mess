extends SceneTree

const WebSocketClientTransportScript = preload("res://client/features/network/websocket_client.gd")

var first: WebSocketClientTransport
var second: WebSocketClientTransport
var elapsed := 0.0
var first_connected := false
var second_connected := false
var movement_observed := false
var attack_count := 0
var attack_sent_at := -10.0
var defeated := false
var second_disconnect_requested := false
var second_last_snapshot_at := -10.0

func _initialize() -> void:
	first = _create_client("browser-one")
	second = _create_client("browser-two")
	var port := int(OS.get_environment("CO_ZA_SZPONT_PORT"))
	if port <= 0:
		port = 8080
	var url := "ws://127.0.0.1:%d" % port
	if first.connect_to_server(url, "two-client-one", "0.1.2") != OK:
		_fail("first client connect call failed")
		return
	if second.connect_to_server(url, "two-client-two", "0.1.2") != OK:
		_fail("second client connect call failed")

func _create_client(client_name: String) -> WebSocketClientTransport:
	var client: WebSocketClientTransport = WebSocketClientTransportScript.new()
	client.name = client_name
	root.add_child(client)
	client.connected.connect(_on_client_connected.bind(client))
	client.message_received.connect(_on_message_received.bind(client))
	client.connection_failed.connect(_on_connection_failed.bind(client))
	return client

func _process(delta: float) -> bool:
	elapsed += delta
	if elapsed >= 12.0:
		_fail("two-client smoke timed out")
		return true
	if first_connected and second_connected and not movement_observed:
		for _index in 50:
			first.send_movement_intent(Vector2.RIGHT)
	if movement_observed and not defeated and attack_count < 4 and elapsed >= attack_sent_at + 0.9:
		first.send_attack_intent(1, WeaponRules.FAMILY_SWORD)
		attack_sent_at = elapsed
	if defeated and not second_disconnect_requested:
		second_disconnect_requested = true
		second.socket.close()
		second_last_snapshot_at = elapsed
	if second_disconnect_requested and elapsed >= second_last_snapshot_at + 1.0:
		print("Two-client handshake, movement, attack, and disconnect accepted")
		quit(0)
	return false

func _on_client_connected(_handshake: Dictionary, client: WebSocketClientTransport) -> void:
	if client == first:
		first_connected = true
	else:
		second_connected = true

func _on_message_received(message: Dictionary, client: WebSocketClientTransport) -> void:
	var message_type := str(message.get("type", ""))
	if message_type == NetworkProtocol.MESSAGE_POSITION_SNAPSHOT:
		var player_id := int(message.get("player_id", -1))
		var position: Dictionary = message.get("position", {})
		if client == first and player_id == first.local_player_id and float(position.get("x", 0.0)) > 2.5:
			movement_observed = true
		if client == second and player_id == second.local_player_id and not second_disconnect_requested:
			second_last_snapshot_at = elapsed
		return
	if message_type != NetworkProtocol.MESSAGE_ATTACK_RESULT or client != first:
		return
	if not bool(message.get("accepted", false)):
		return
	attack_count += 1
	if bool(message.get("defeated", false)):
		defeated = true

func _on_connection_failed(reason: String, _client: WebSocketClientTransport) -> void:
	_fail("client connection failed: %s" % reason)

func _fail(message: String) -> void:
	push_error(message)
	quit(1)
