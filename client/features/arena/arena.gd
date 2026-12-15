extends Node3D

const RemotePlayerViewScript = preload("res://client/features/movement/remote_player_view.gd")

var network_transport: WebSocketClientTransport
var local_player_id := -1
var remote_players: Dictionary = {}
var local_xp := 0
var local_level := 1
var local_offers: Array[String] = []
var local_stats: Dictionary = {}
var local_hp := 100.0
var local_max_hp := 100.0
var local_state := "alive"
var local_tokens := 0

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
	$HUD/Offers.text = _offers_text()
	$HUD/Stats.text = _stats_text()
	$HUD/Health.text = "HP: %d/%d | State: %s | Revive tokens: %d" % [local_hp, local_max_hp, local_state, local_tokens]

func _unhandled_input(event: InputEvent) -> void:
	if not event is InputEventKey or not event.pressed or event.echo or network_transport == null:
		return
	var index := -1
	if event.keycode == KEY_1:
		index = 0
	elif event.keycode == KEY_2:
		index = 1
	elif event.keycode == KEY_3:
		index = 2
	if index >= 0 and index < local_offers.size():
		network_transport.send_upgrade_intent(local_offers[index])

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
	if message_type == NetworkProtocol.MESSAGE_PROGRESSION_STATE:
		local_level = int(message.get("level", 1))
		local_xp = int(message.get("xp", 0))
		local_offers.clear()
		for offer in message.get("offers", []):
			local_offers.append(str(offer))
		local_stats = message.get("stats", {}).duplicate(true)
		return
	if message_type == NetworkProtocol.MESSAGE_PLAYER_STATE and str(message.get("account_id", "")) == network_transport.local_account_id:
		local_hp = float(message.get("hp", local_hp))
		local_max_hp = float(message.get("max_hp", local_max_hp))
		local_state = str(message.get("state", local_state))
		local_tokens = int(message.get("tokens", local_tokens))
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

func _offers_text() -> String:
	if local_offers.is_empty():
		return "Level: %d" % local_level
	var formatted: Array[String] = []
	for index in local_offers.size():
		formatted.append("%d: %s" % [index + 1, local_offers[index]])
	return "Level %d — choose upgrade: %s" % [local_level, " | ".join(formatted)]

func _stats_text() -> String:
	if local_stats.is_empty():
		return "Stats: loading"
	return "Damage +%d%% | Attack speed +%d%% | Move +%d%% | Max HP %d" % [
		int(local_stats.get("damage_percent", 0.0)),
		int(local_stats.get("cooldown_reduction_percent", 0.0)),
		int(local_stats.get("movement_speed_percent", 0.0)),
		int(local_stats.get("max_hp", 100.0))
	]
