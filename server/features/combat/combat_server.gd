extends Node
class_name CombatServer

const WebSocketServerTransportScript = preload("res://server/features/network/websocket_server.gd")

@export var port := 8080

var transport: WebSocketServerTransport
var combat_service := CombatService.new()
var player_stats: Dictionary = {}

func _ready() -> void:
	transport = WebSocketServerTransportScript.new()
	add_child(transport)
	transport.peer_ready.connect(_on_peer_ready)
	transport.message_received.connect(_on_message_received)
	transport.peer_closed.connect(_on_peer_closed)
	combat_service.register_enemy(1, 100.0, 0.0)
	var result := transport.start(port)
	if result != OK:
		push_error("Unable to start combat server: %s" % result)

func _on_peer_ready(peer_id: int, _handshake: Dictionary) -> void:
	combat_service.register_player(peer_id)
	player_stats[peer_id] = {"strength": 10.0, "intelligence": 10.0}

func _on_message_received(peer_id: int, message: Dictionary) -> void:
	if message.get("type", "") != NetworkProtocol.MESSAGE_ATTACK_INTENT:
		return
	var enemy_id := int(message.get("enemy_id", -1))
	var weapon_family := str(message.get("weapon_family", ""))
	var skill_id := str(message.get("skill_id", ""))
	var result := combat_service.try_basic_attack(
		peer_id,
		enemy_id,
		weapon_family,
		player_stats.get(peer_id, {}),
		Time.get_ticks_msec() / 1000.0,
		null,
		null,
		skill_id,
		int(message.get("client_tick", -1))
	)
	transport.send_to_peer(peer_id, NetworkProtocol.build_attack_result(result))

func _on_peer_closed(peer_id: int) -> void:
	combat_service.unregister_player(peer_id)
	player_stats.erase(peer_id)
