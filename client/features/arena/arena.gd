extends Node3D

const RemotePlayerViewScript = preload("res://client/features/movement/remote_player_view.gd")
const EnemyViewScript = preload("res://client/features/enemies/enemy_view.gd")
const InventoryPanelScript = preload("res://client/features/inventory/inventory_panel.gd")
const EquipmentPanelScript = preload("res://client/features/inventory/equipment_panel.gd")
const ReconnectStatusScript = preload("res://client/features/movement/reconnect_status.gd")
const HealthHudPresenterScript = preload("res://client/features/session/health_hud_presenter.gd")
const EffectHudPresenterScript = preload("res://client/features/effects/effect_hud_presenter.gd")
const PlayerStatsHudPresenterScript = preload("res://client/features/session/player_stats_hud_presenter.gd")
const HealthBarPresenterScript = preload("res://client/features/session/health_bar_presenter.gd")
const LevelUpChoicePresenterScript = preload("res://client/features/progression/level_up_choice_presenter.gd")
const LevelUpChoicePanelScript = preload("res://client/features/progression/level_up_choice_panel.gd")
const NetworkProtocol = preload("res://shared/features/network/protocol.gd")

const MESSAGE_ENEMY_SPAWN := "enemy_spawn"
const MESSAGE_ENEMY_DESPAWN := "enemy_despawn"
const MESSAGE_ENEMY_STATE := "enemy_state"
const MESSAGE_INVENTORY_STATE := "inventory_state"
const MESSAGE_EVENT_STATE := "event_state"

var network_transport: WebSocketClientTransport
var local_player_id := -1
var remote_players: Dictionary = {}
var enemy_views: Dictionary = {}
var local_xp := 0
var local_level := 1
var local_offers: Array[String] = []
var local_stats: Dictionary = {}
var local_hp := 100.0
var local_max_hp := 100.0
var local_state := "alive"
var local_tokens := 0
var inventory_items: Array = []
var inventory_capacity := 0
var loot_items: Dictionary = {}
var reward_message := ""
var reward_message_seconds := 0.0
var health_feedback := ""
var health_feedback_seconds := 0.0
var upgrade_feedback := ""
var event_status := ""
var event_objective := ""
var event_reward := ""
var effect_state: Dictionary = {}
var effect_loadout: Dictionary = {}
var inventory_panel: Node
var equipment_panel: Node
var upgrade_panel: Node

func _ready() -> void:
	_create_enemy_view(1, "mushroom", "normal", Vector3(4.0, 0.8, 0.0), 100.0, 100.0)
	inventory_panel = InventoryPanelScript.new()
	inventory_panel.name = "InventoryPanel"
	inventory_panel.position = Vector2(980, 24)
	inventory_panel.equip_requested.connect(_on_equip_requested)
	$HUD.add_child(inventory_panel)
	equipment_panel = EquipmentPanelScript.new()
	equipment_panel.name = "EquipmentPanel"
	equipment_panel.position = Vector2(980, 260)
	$HUD.add_child(equipment_panel)
	upgrade_panel = LevelUpChoicePanelScript.new()
	upgrade_panel.name = "LevelUpChoicePanel"
	upgrade_panel.set_anchors_preset(Control.PRESET_CENTER)
	upgrade_panel.position = Vector2(-320, -125)
	upgrade_panel.upgrade_selected.connect(_on_upgrade_selected)
	$HUD.add_child(upgrade_panel)

func nearest_attack_target(from_position: Vector3) -> int:
	var nearest_id := -1
	var nearest_distance := INF
	for enemy_id in enemy_views:
		var enemy: Node3D = enemy_views[enemy_id]
		if enemy == null or not enemy.visible:
			continue
		if float(enemy.get("hp")) <= 0.0 or str(enemy.get("visual_state")) in ["dead", "despawned"]:
			continue
		var distance := from_position.distance_to(enemy.global_position)
		if distance < nearest_distance:
			nearest_distance = distance
			nearest_id = int(enemy_id)
	return nearest_id

func _process(_delta: float) -> void:
	if network_transport == null:
		return
	var state_name := "connecting"
	var connection_status := ReconnectStatusScript.describe(network_transport.state, network_transport.last_failure_reason)
	state_name = str(connection_status.get("text", state_name))
	$HUD/Status.text = "Connection: %s | Player: %s" % [state_name, str(local_player_id)]
	$HUD/Progress.text = "Shared XP: %d" % local_xp
	$HUD/Offers.text = LevelUpChoicePresenterScript.format_hud_hint(local_level, local_offers, upgrade_feedback, upgrade_panel != null and upgrade_panel.visible)
	var health_snapshot := {"hp": local_hp, "max_hp": local_max_hp, "state": local_state, "tokens": local_tokens}
	$HUD/Stats.text = PlayerStatsHudPresenterScript.format_snapshot(
		{"level": local_level, "xp": local_xp, "class_id": str(local_stats.get("class_id", ""))},
		health_snapshot
	)
	$HUD/Health.text = HealthHudPresenterScript.format_health(health_snapshot)
	$HUD/Health.text += ("  |  " + health_feedback if health_feedback_seconds > 0.0 else "")
	$HUD/HealthBar.value = HealthBarPresenterScript.ratio(health_snapshot) * 100.0
	$HUD/HealthBar.tooltip_text = HealthBarPresenterScript.accessible_label(health_snapshot)
	$HUD/HealthBar.modulate = Color("E76F51") if local_state in ["downed", "dead"] else Color("8FBF72")
	$HUD/Inventory.text = "Inventory: %d/%d  |  E: pick up" % [inventory_items.size(), inventory_capacity]
	$HUD/Event.text = _event_text()
	$HUD/Effects.text = EffectHudPresenterScript.format_snapshot(effect_state, effect_loadout)
	if reward_message_seconds > 0.0:
		reward_message_seconds = maxf(0.0, reward_message_seconds - _delta)
	if health_feedback_seconds > 0.0:
		health_feedback_seconds = maxf(0.0, health_feedback_seconds - _delta)
	$HUD/Reward.text = reward_message if reward_message_seconds > 0.0 else ""

func _unhandled_input(event: InputEvent) -> void:
	if not event is InputEventKey or not event.pressed or event.echo:
		return
	if event.keycode == KEY_TAB:
		if upgrade_panel != null and not local_offers.is_empty():
			upgrade_panel.visible = not upgrade_panel.visible
			get_viewport().set_input_as_handled()
		return
	if network_transport == null:
		return
	if event.keycode == KEY_E:
		_send_nearest_loot_pickup()

func _on_upgrade_selected(upgrade_id: String) -> void:
	if network_transport == null or upgrade_id not in local_offers:
		return
	upgrade_feedback = "Upgrade pending..."
	network_transport.send_upgrade_intent(upgrade_id)
	upgrade_panel.visible = false

func configure_network(transport: WebSocketClientTransport) -> void:
	network_transport = transport
	network_transport.connected.connect(_on_connected)
	network_transport.message_received.connect(_on_message_received)
	$Player.enable_network(network_transport)

func _on_connected(handshake: Dictionary) -> void:
	local_player_id = int(handshake.get("peer_id", -1))

func _on_message_received(message: Dictionary) -> void:
	var message_type: String = str(message.get("type", ""))
	if message_type == MESSAGE_INVENTORY_STATE:
		inventory_items = message.get("items", []).duplicate(true)
		inventory_capacity = int(message.get("capacity", inventory_capacity))
		if inventory_panel != null:
			inventory_panel.handle_message(message)
		if equipment_panel != null:
			equipment_panel.handle_inventory_message(message)
		return
	if message_type == MESSAGE_EVENT_STATE:
		_on_event_state(message)
		return
	if message_type == MESSAGE_ENEMY_SPAWN:
		_on_enemy_spawn(message)
		return
	if message_type == MESSAGE_ENEMY_STATE:
		_on_enemy_state(message)
		return
	if message_type == MESSAGE_ENEMY_DESPAWN:
		_on_enemy_despawn(message)
		return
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
		if upgrade_panel != null:
			upgrade_panel.set_offers(local_level, local_offers)
		return
	if message_type == NetworkProtocol.MESSAGE_UPGRADE_RESULT:
		upgrade_feedback = LevelUpChoicePresenterScript.feedback_for_result(message)
		if upgrade_panel != null and not bool(message.get("accepted", false)) and not local_offers.is_empty():
			upgrade_panel.visible = true
		return
	if message_type == NetworkProtocol.MESSAGE_LOOT_SPAWN:
		loot_items[str(message.get("item_id", ""))] = message
		return
	if message_type == NetworkProtocol.MESSAGE_LOOT_PICKUP_RESULT:
		if inventory_panel != null:
			inventory_panel.handle_message(message)
		if bool(message.get("accepted", false)):
			loot_items.erase(str(message.get("item_id", "")))
		return
	if message_type == NetworkProtocol.MESSAGE_LOOT_DESPAWN:
		loot_items.erase(str(message.get("item_id", "")))
		return
	if message_type == NetworkProtocol.MESSAGE_EQUIP_RESULT:
		if inventory_panel != null:
			inventory_panel.show_pickup_feedback("Equipped" if bool(message.get("accepted", false)) else "Equip unavailable: %s" % str(message.get("reason", "rejected")))
		return
	if message_type == NetworkProtocol.MESSAGE_PLAYER_STATE and str(message.get("account_id", "")) == network_transport.local_account_id:
		_update_effect_snapshot_from_message(message)
		var previous_state := local_state
		var health_snapshot := HealthHudPresenterScript.snapshot_from_message(message, local_hp, local_max_hp, local_state, local_tokens)
		local_hp = float(health_snapshot["hp"])
		local_max_hp = float(health_snapshot["max_hp"])
		local_state = str(health_snapshot["state"])
		local_tokens = int(health_snapshot["tokens"])
		health_feedback = HealthHudPresenterScript.transition_feedback(previous_state, local_state)
		health_feedback_seconds = 2.5 if not health_feedback.is_empty() else 0.0
		if local_state == "downed":
			$Player.visual.set_animation("downed")
		elif local_state == "dead":
			$Player.visual.set_animation("dead")
		elif local_state == "alive" and $Player.visual.current_animation in ["downed", "dead"]:
			$Player.visual.set_animation("idle")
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

func update_effect_snapshot(next_effect_state: Dictionary, next_loadout: Dictionary = {}) -> void:
	effect_state = next_effect_state.duplicate(true)
	effect_loadout = next_loadout.duplicate(true)
	if has_node("HUD/Effects"):
		$HUD/Effects.text = EffectHudPresenterScript.format_snapshot(effect_state, effect_loadout)

func _update_effect_snapshot_from_message(message: Dictionary) -> void:
	var snapshot: Variant = message.get("effects", message.get("effect_state", null))
	var loadout: Variant = message.get("loadout", null)
	if snapshot is Dictionary:
		var next_loadout: Dictionary = loadout if loadout is Dictionary else effect_loadout
		update_effect_snapshot(snapshot, next_loadout)

func _get_or_create_remote_player(player_id: int) -> RemotePlayerView:
	if remote_players.has(player_id):
		return remote_players[player_id]
	var remote := RemotePlayerViewScript.new()
	remote.name = "RemotePlayer_%d" % player_id
	remote.player_id = player_id
	$Players.add_child(remote)
	remote_players[player_id] = remote
	return remote

func _on_attack_result(message: Dictionary) -> void:
	if not bool(message.get("accepted", false)):
		return
	var attacker_id := int(message.get("attacker_id", -1))
	if attacker_id == local_player_id:
		$Player.visual.play_attack()
	elif remote_players.has(attacker_id):
		remote_players[attacker_id].play_attack()
	if bool(message.get("defeated", false)):
		_show_defeat_reward(message)
	var enemy_id := int(message.get("enemy_id", 1))
	var enemy: Node3D = enemy_views.get(enemy_id)
	if enemy == null:
		return
	var remaining_hp := float(message.get("remaining_hp", 1.0))
	if remaining_hp <= 0.0:
		enemy.play_death()
		_remove_enemy_after_death(enemy_id, enemy)
	else:
		var previous_hp: float = float(enemy.hp)
		enemy.hp = remaining_hp
		enemy.show_damage_delta(previous_hp - remaining_hp)
		enemy.play_hit()

func _show_defeat_reward(message: Dictionary) -> void:
	var reward: Dictionary = message.get("reward", {})
	var xp_gained := int(reward.get("xp_gained", message.get("xp_gained", 0)))
	var loot: Dictionary = reward.get("loot", message.get("loot", {}))
	var loot_name := str(loot.get("name", ""))
	reward_message = "+%d XP" % xp_gained
	if not loot_name.is_empty():
		reward_message += "  |  Loot: %s" % loot_name
	reward_message_seconds = 3.0

func _on_event_state(message: Dictionary) -> void:
	event_status = str(message.get("status", ""))
	event_objective = str(message.get("objective", ""))
	event_reward = ""
	if message.has("reward"):
		var reward: Dictionary = message.get("reward", {})
		event_reward = "Reward: %d XP" % int(reward.get("xp", reward.get("xp_gained", 0)))
	$HUD/Event.text = _event_text()

func _event_text() -> String:
	if event_status.is_empty():
		return "Event: waiting for director"
	var text := "Event [%s]" % event_status.capitalize()
	if not event_objective.is_empty():
		text += " — " + event_objective
	if not event_reward.is_empty():
		text += "  |  " + event_reward
	return text

func _send_nearest_loot_pickup() -> void:
	if network_transport == null or loot_items.is_empty():
		return
	var nearest_id := ""
	var nearest_distance := INF
	for item_id in loot_items:
		var position := _vector_from_message(loot_items[item_id].get("position", {}), Vector3.INF)
		var distance: float = $Player.global_position.distance_to(position)
		if distance < nearest_distance:
			nearest_distance = distance
			nearest_id = str(item_id)
	if not nearest_id.is_empty() and nearest_distance <= 3.0:
		network_transport.send_loot_pickup_intent(nearest_id)

func _on_equip_requested(item_id: String) -> void:
	if network_transport != null:
		network_transport.send_equip_intent(item_id)

func _on_enemy_spawn(message: Dictionary) -> void:
	var enemy_id := int(message.get("enemy_id", -1))
	if enemy_id < 0:
		return
	var position := _vector_from_message(message.get("position", {}), Vector3.ZERO)
	var enemy: Node3D = enemy_views.get(enemy_id)
	if enemy == null:
		enemy = _create_enemy_view(
			enemy_id,
			str(message.get("family", "mushroom")),
			str(message.get("variant", "normal")),
			position,
			float(message.get("hp", 1.0)),
			float(message.get("max_hp", message.get("hp", 1.0)))
		)
	else:
		enemy.configure(
			enemy_id,
			str(message.get("family", "mushroom")),
			str(message.get("variant", "normal")),
			float(message.get("hp", 1.0)),
			float(message.get("max_hp", message.get("hp", 1.0)))
		)
		enemy.set_snapshot(position, enemy.hp, enemy.max_hp)
	enemy.visible = true

func _on_enemy_state(message: Dictionary) -> void:
	var enemy_id := int(message.get("enemy_id", -1))
	var enemy: Node3D = enemy_views.get(enemy_id)
	if enemy == null:
		return
	var position := _vector_from_message(message.get("position", {}), enemy.global_position)
	enemy.set_snapshot(
		position,
		float(message.get("hp", enemy.hp)),
		float(message.get("max_hp", enemy.max_hp)),
		str(message.get("state", "alive"))
	)

func _on_enemy_despawn(message: Dictionary) -> void:
	var enemy_id := int(message.get("enemy_id", -1))
	var enemy: Node3D = enemy_views.get(enemy_id)
	if enemy == null:
		return
	enemy.play_death()
	_remove_enemy_after_death(enemy_id, enemy)

func _create_enemy_view(enemy_id: int, family: String, variant: String, position: Vector3, hp: float, max_hp: float) -> Node3D:
	var enemy := EnemyViewScript.new()
	enemy.name = "Enemy_%d" % enemy_id
	enemy.position = position
	$Enemies.add_child(enemy)
	enemy.configure(enemy_id, family, variant, hp, max_hp)
	enemy_views[enemy_id] = enemy
	return enemy

func _remove_enemy_after_death(enemy_id: int, enemy: Node3D) -> void:
	if not enemy_views.has(enemy_id) or enemy_views[enemy_id] != enemy:
		return
	_remove_enemy_later(enemy_id, enemy)

func _remove_enemy_later(enemy_id: int, enemy: Node3D) -> void:
	await get_tree().create_timer(0.55).timeout
	if enemy_views.get(enemy_id) != enemy:
		return
	enemy_views.erase(enemy_id)
	enemy.queue_free()

func _vector_from_message(value: Variant, fallback: Vector3) -> Vector3:
	if typeof(value) != TYPE_DICTIONARY:
		return fallback
	return Vector3(
		float(value.get("x", fallback.x)),
		float(value.get("y", fallback.y)),
		float(value.get("z", fallback.z))
	)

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
