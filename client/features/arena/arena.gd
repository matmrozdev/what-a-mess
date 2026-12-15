extends Node3D

const RemotePlayerViewScript = preload("res://client/features/movement/remote_player_view.gd")

var network_transport: WebSocketClientTransport
var local_player_id := -1
var remote_players: Dictionary = {}
var local_xp := 0

func _process(_delta: float) -> void:
	if network_transport == null:
		return
	var state_name := "connecting"
	if network_transport.state == ConnectionState.Value.OPEN:
		state_name = "connected"
	elif network_transport.state == ConnectionState.Value.CLOSED:
		state_name = "disconnected"
	$HUD/Status.text = "Connection: %s | Player: %s" % [state_name, str(local_player_id)]
	$HUD/Progress.text = "Shared XP: %d" % local_xp

func configure_network(transport: WebSocketClientTransport) -> void:
	network_transport = transport
	network_transport.connected.connect(_on_connected)
	network_transport.message_received.connect(_on_message_received)
	$Player.enable_network(network_transport)

func _on_connected(handshake: Dictionary) -> void:
	local_player_id = int(handshake.get("peer_id", -1))

func _on_message_received(message: Dictionary) -> void:
	var message_type: String = str(message.get("type", ""))
	if message_type == NetworkProtocol.MESSAGE_ATTACK_RESULT:
		_on_attack_result(message)
		return
	if message_type != NetworkProtocol.MESSAGE_POSITION_SNAPSHOT:
		return
	var player_id := int(message.get("player_id", -1))
	var position_data: Dictionary = message.get("position", {})
	var position := Vector3(
		float(position_data.get("x", 0.0)),
		float(position_data.get("y", 0.0)),
		float(position_data.get("z", 0.0))
	)
	if player_id == local_player_id:
		$Player.global_position = position
		return
	var remote := _get_or_create_remote_player(player_id)
	remote.set_snapshot_position(position)

func _get_or_create_remote_player(player_id: int) -> RemotePlayerView:
	if remote_players.has(player_id):
		return remote_players[player_id]
	var remote := RemotePlayerViewScript.new()
	remote.name = "RemotePlayer_%d" % player_id
	$Players.add_child(remote)
	remote_players[player_id] = remote
	return remote

func _on_attack_result(message: Dictionary) -> void:
	if not bool(message.get("accepted", false)):
		return
	var enemy := get_node_or_null("Enemy")
	if enemy == null:
		return
	if float(message.get("remaining_hp", 1.0)) <= 0.0:
		enemy.visible = false
		local_xp += int(message.get("xp_gained", 0))
		print("Enemy defeated; shared XP gained: %d" % int(message.get("xp_gained", 0)))
