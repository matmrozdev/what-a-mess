extends Node
class_name WebSocketServerTransport

signal peer_ready(peer_id: int, handshake: Dictionary)
signal message_received(peer_id: int, message: Dictionary)
signal peer_closed(peer_id: int)

var peer: WebSocketMultiplayerPeer
var handshake_service := HandshakeService.new()
var connected_peer_ids: Array[int] = []
var handshaken_peer_ids: Array[int] = []

func start(port: int, bind_address := "*") -> Error:
	if peer != null:
		return ERR_ALREADY_IN_USE
	peer = WebSocketMultiplayerPeer.new()
	var result := peer.create_server(port, bind_address)
	if result != OK:
		peer = null
		return result
	multiplayer.multiplayer_peer = peer
	multiplayer.peer_connected.connect(_on_peer_connected)
	multiplayer.peer_disconnected.connect(_on_peer_disconnected)
	return OK

func _process(_delta: float) -> void:
	if peer == null:
		return
	for peer_id in connected_peer_ids:
		_process_peer(peer_id)

func _process_peer(peer_id: int) -> void:
	var socket := peer.get_peer(peer_id)
	if socket == null:
		return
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
	socket.send_text(NetworkProtocol.encode(response))
	if response.get("accepted", false):
		handshaken_peer_ids.append(peer_id)
		peer_ready.emit(peer_id, response)

func _on_peer_connected(peer_id: int) -> void:
	connected_peer_ids.append(peer_id)

func _on_peer_disconnected(peer_id: int) -> void:
	connected_peer_ids.erase(peer_id)
	handshaken_peer_ids.erase(peer_id)
	peer_closed.emit(peer_id)

func send_to_peer(peer_id: int, message: Dictionary) -> Error:
	if peer == null or peer_id not in handshaken_peer_ids:
		return ERR_UNAVAILABLE
	var socket := peer.get_peer(peer_id)
	if socket == null:
		return ERR_UNAVAILABLE
	return socket.send_text(NetworkProtocol.encode(message))

