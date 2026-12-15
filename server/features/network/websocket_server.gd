extends Node
class_name WebSocketServerTransport

signal peer_ready(peer_id: int, handshake: Dictionary)
signal message_received(peer_id: int, message: Dictionary)
signal peer_closed(peer_id: int)

var listener := TCPServer.new()
var sockets: Dictionary = {}
var handshake_service := HandshakeService.new()
var connected_peer_ids: Array[int] = []
var handshaken_peer_ids: Array[int] = []

func configure_accounts(accounts: Dictionary) -> void:
	handshake_service = HandshakeService.new(NetworkProtocol.PROTOCOL_VERSION, accounts)

func start(port: int, bind_address := "*") -> Error:
	if listener.is_listening():
		return ERR_ALREADY_IN_USE
	var result := listener.listen(port, bind_address)
	if result != OK:
		return result
	return OK

func _process(_delta: float) -> void:
	if not listener.is_listening():
		return
	while listener.is_connection_available():
		var stream := listener.take_connection()
		var socket := WebSocketPeer.new()
		var result := socket.accept_stream(stream)
		if result == OK:
			var peer_id := _next_peer_id()
			sockets[peer_id] = socket
		else:
			push_error("Unable to accept WebSocket stream: %s" % result)
	for peer_id in sockets.keys().duplicate():
		_process_peer(int(peer_id))

func _process_peer(peer_id: int) -> void:
	var socket: WebSocketPeer = sockets[peer_id]
	if socket == null:
		return
	socket.poll()
	if socket.get_ready_state() == WebSocketPeer.STATE_CLOSED:
		_on_peer_disconnected(peer_id)
		return
	if socket.get_ready_state() != WebSocketPeer.STATE_OPEN:
		return
	if peer_id not in connected_peer_ids:
		_on_peer_connected(peer_id)
	while socket.get_available_packet_count() > 0:
		var message := NetworkProtocol.decode(socket.get_packet().get_string_from_utf8())
		if message.is_empty():
			continue
		if peer_id not in handshaken_peer_ids:
			_handle_hello(peer_id, socket, message)
		else:
			message_received.emit(peer_id, message)

func _handle_hello(peer_id: int, socket: WebSocketPeer, message: Dictionary) -> void:
	var response := handshake_service.handle_hello(message)
	if response.get("accepted", false):
		response["peer_id"] = peer_id
		if not response.has("account_id"):
			response["account_id"] = "peer-%d" % peer_id
	socket.send_text(NetworkProtocol.encode(response))
	if response.get("accepted", false):
		handshaken_peer_ids.append(peer_id)
		peer_ready.emit(peer_id, response)

func _on_peer_connected(peer_id: int) -> void:
	connected_peer_ids.append(peer_id)

func _on_peer_disconnected(peer_id: int) -> void:
	connected_peer_ids.erase(peer_id)
	handshaken_peer_ids.erase(peer_id)
	sockets.erase(peer_id)
	peer_closed.emit(peer_id)

func send_to_peer(peer_id: int, message: Dictionary) -> Error:
	if peer_id not in handshaken_peer_ids or not sockets.has(peer_id):
		return ERR_UNAVAILABLE
	var socket: WebSocketPeer = sockets[peer_id]
	if socket == null:
		return ERR_UNAVAILABLE
	if socket.get_ready_state() != WebSocketPeer.STATE_OPEN:
		return ERR_UNAVAILABLE
	return socket.send_text(NetworkProtocol.encode(message))

func _next_peer_id() -> int:
	var peer_id := 1
	while sockets.has(peer_id):
		peer_id += 1
	return peer_id
