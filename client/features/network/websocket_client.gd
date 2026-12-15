extends Node
class_name WebSocketClientTransport

signal connected(handshake: Dictionary)
signal message_received(message: Dictionary)
signal connection_failed(reason: String)

const DEFAULT_CLIENT_VERSION := "0.1.2"

var socket: WebSocketPeer
var state: int = ConnectionState.Value.DISCONNECTED
var client_version := DEFAULT_CLIENT_VERSION
var request_id := ""
var hello_sent := false
var client_tick := 0
var local_player_id := -1
var local_account_id := ""
var account_id := ""
var auth_token := ""
var last_failure_reason := ""

func connect_to_server(url: String, request: String, version := DEFAULT_CLIENT_VERSION, requested_account_id := "", requested_auth_token := "") -> Error:
	if state != ConnectionState.Value.DISCONNECTED and state != ConnectionState.Value.CLOSED:
		return ERR_ALREADY_IN_USE
	client_version = version
	request_id = request
	account_id = requested_account_id
	auth_token = requested_auth_token
	last_failure_reason = ""
	socket = WebSocketPeer.new()
	var result := socket.connect_to_url(url)
	if result != OK:
		state = ConnectionState.Value.CLOSED
		last_failure_reason = "connect_error:%s" % result
		connection_failed.emit(last_failure_reason)
		return result
	state = ConnectionState.Value.CONNECTING
	return OK

func _process(_delta: float) -> void:
	if socket == null:
		return
	socket.poll()
	if socket.get_ready_state() == WebSocketPeer.STATE_CONNECTING:
		return
	match socket.get_ready_state():
		WebSocketPeer.STATE_OPEN:
			_process_open_socket()
		WebSocketPeer.STATE_CLOSED:
			state = ConnectionState.Value.CLOSED

func send_movement_intent(intent: Vector2) -> Error:
	if socket == null or state != ConnectionState.Value.OPEN:
		return ERR_UNAVAILABLE
	client_tick += 1
	return socket.send_text(NetworkProtocol.encode(
		NetworkProtocol.build_movement_intent(intent, client_tick)
	))

func send_attack_intent(enemy_id: int, weapon_family: String) -> Error:
	if socket == null or state != ConnectionState.Value.OPEN:
		return ERR_UNAVAILABLE
	client_tick += 1
	return socket.send_text(NetworkProtocol.encode(
		NetworkProtocol.build_attack_intent(enemy_id, weapon_family, client_tick)
	))

func send_upgrade_intent(upgrade_id: String) -> Error:
	if socket == null or state != ConnectionState.Value.OPEN:
		return ERR_UNAVAILABLE
	client_tick += 1
	return socket.send_text(NetworkProtocol.encode(
		NetworkProtocol.build_upgrade_intent(upgrade_id, client_tick)
	))

func send_revive_intent(target_account_id: String) -> Error:
	if socket == null or state != ConnectionState.Value.OPEN:
		return ERR_UNAVAILABLE
	client_tick += 1
	return socket.send_text(NetworkProtocol.encode(
		NetworkProtocol.build_revive_intent(target_account_id, client_tick)
	))

func send_loot_pickup_intent(item_id: String) -> Error:
	if socket == null or state != ConnectionState.Value.OPEN:
		return ERR_UNAVAILABLE
	return socket.send_text(NetworkProtocol.encode(
		NetworkProtocol.build_loot_pickup_intent(item_id)
	))

func send_equip_intent(item_id: String) -> Error:
	if socket == null or state != ConnectionState.Value.OPEN:
		return ERR_UNAVAILABLE
	client_tick += 1
	return socket.send_text(NetworkProtocol.encode(
		NetworkProtocol.build_equip_intent(item_id, client_tick)
	))

func _process_open_socket() -> void:
	state = ConnectionState.Value.OPEN
	if not hello_sent:
		var hello := NetworkProtocol.build_hello(client_version, request_id, account_id, auth_token)
		socket.send_text(NetworkProtocol.encode(hello))
		hello_sent = true
	while socket.get_available_packet_count() > 0:
		var packet := socket.get_packet()
		if not socket.was_string_packet():
			connection_failed.emit("binary_message")
			continue
		var payload := packet.get_string_from_utf8()
		var message := NetworkProtocol.decode(payload)
		if message.is_empty():
			connection_failed.emit("invalid_message")
			continue
		if message.get("type", "") == NetworkProtocol.MESSAGE_HELLO_ACCEPTED:
			last_failure_reason = ""
			local_player_id = int(message.get("peer_id", -1))
			local_account_id = str(message.get("account_id", ""))
			connected.emit(message)
		elif message.get("type", "") == NetworkProtocol.MESSAGE_HELLO_REJECTED:
			state = ConnectionState.Value.CLOSED
			last_failure_reason = "handshake_rejected:%s" % message.get("reason", "unknown")
			connection_failed.emit(last_failure_reason)
		else:
			message_received.emit(message)
