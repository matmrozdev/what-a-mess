extends Node
class_name MovementServer

const WebSocketServerTransportScript = preload("res://server/features/network/websocket_server.gd")

@export var port := 8080

var transport: WebSocketServerTransport
var movement_service := MovementService.new()
var server_tick := 0

func _ready() -> void:
	transport = WebSocketServerTransportScript.new()
	add_child(transport)
	transport.peer_ready.connect(_on_peer_ready)
	transport.message_received.connect(_on_message_received)
	transport.peer_closed.connect(_on_peer_closed)
	var result := transport.start(port)
	if result != OK:
		push_error("Unable to start movement server: %s" % result)

func _process(_delta: float) -> void:
	server_tick += 1
	for destination_peer_id in transport.handshaken_peer_ids:
		for player_id in movement_service.player_ids():
			var snapshot := NetworkProtocol.build_position_snapshot(
				player_id, movement_service.position_for(player_id), server_tick
			)
			transport.send_to_peer(destination_peer_id, snapshot)

func _on_peer_ready(peer_id: int, _handshake: Dictionary) -> void:
	movement_service.register_player(peer_id, Vector3(0.0, 1.0, 0.0))

func _on_message_received(peer_id: int, message: Dictionary) -> void:
	if message.get("type", "") != NetworkProtocol.MESSAGE_MOVEMENT_INTENT:
		return
	var input_value = message.get("input", {})
	if typeof(input_value) != TYPE_DICTIONARY:
		return
	var intent := Vector2(
		float(input_value.get("x", 0.0)),
		float(input_value.get("y", 0.0))
	)
	movement_service.apply_intent(peer_id, intent, 1.0 / 60.0)

func _on_peer_closed(peer_id: int) -> void:
	movement_service.unregister_player(peer_id)
