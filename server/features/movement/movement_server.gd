extends Node
class_name MovementServer

const WebSocketServerTransportScript = preload("res://server/features/network/websocket_server.gd")
const CombatServiceScript = preload("res://server/features/combat/combat_service.gd")
const ProgressionServiceScript = preload("res://server/features/progression/progression_service.gd")
const LootGeneratorScript = preload("res://server/features/loot/loot_generator.gd")
const InventoryServiceScript = preload("res://server/features/loot/inventory_service.gd")
const UpgradeEffectRulesScript = preload("res://shared/features/progression/upgrade_effect_rules.gd")
const ReviveServiceScript = preload("res://server/features/session/revive_service.gd")
const EnemyDamageServiceScript = preload("res://server/features/combat/enemy_damage_service.gd")
const SpawnDirectorScript = preload("res://server/features/director/spawn_director.gd")
const EnemyCatalogScript = preload("res://shared/features/enemies/enemy_catalog.gd")
const ScalingRulesScript = preload("res://shared/features/scaling/scaling_rules.gd")
const EnemyAiServiceScript = preload("res://server/features/enemies/enemy_ai_service.gd")
const PersistenceServiceScript = preload("res://server/features/persistence/persistence_service.gd")
const EventDirectorScript = preload("res://server/features/director/event_director.gd")
const RunResetServiceScript = preload("res://server/features/session/run_reset_service.gd")

@export var port := 8080

var transport: WebSocketServerTransport
var movement_service := MovementService.new()
var combat_service := CombatServiceScript.new()
var progression_service := ProgressionServiceScript.new(20261215)
var inventory_service := InventoryServiceScript.new()
var player_stats: Dictionary = {}
var defeated_enemies: Dictionary = {}
var server_tick := 0
var configured_accounts: Dictionary = {}
var peer_accounts: Dictionary = {}
var account_peers: Dictionary = {}
var disconnected_positions: Dictionary = {}
var disconnected_stats: Dictionary = {}
var disconnected_at: Dictionary = {}
var revive_service := ReviveServiceScript.new()
var enemy_damage_service := EnemyDamageServiceScript.new()
var spawn_director := SpawnDirectorScript.new(1)
var next_enemy_id := 2
var enemy_ai_service := EnemyAiServiceScript.new()
var enemy_metadata: Dictionary = {}
var enemy_animation_states: Dictionary = {}
var persistence_service: RefCounted
var event_director := EventDirectorScript.new()
var run_reset_service := RunResetServiceScript.new()
var last_event_status := "idle"

func reset_runtime_run(account_ids: Array[String] = []) -> Dictionary:
	var result := run_reset_service.reset_run(
		combat_service, progression_service, inventory_service, event_director, account_ids
	)
	enemy_ai_service.reset_runtime()
	enemy_damage_service.reset_runtime()
	revive_service.reset_runtime()
	defeated_enemies.clear()
	enemy_metadata.clear()
	enemy_animation_states.clear()
	disconnected_positions.clear()
	disconnected_stats.clear()
	disconnected_at.clear()
	last_event_status = "idle"
	next_enemy_id = 2
	return result

func configure_persistence(path: String) -> void:
	if path.is_empty():
		persistence_service = null
		return
	persistence_service = PersistenceServiceScript.new(path)

func configure_accounts(accounts: Dictionary) -> void:
	configured_accounts = accounts.duplicate()

func _ready() -> void:
	transport = WebSocketServerTransportScript.new()
	add_child(transport)
	transport.configure_accounts(configured_accounts)
	transport.peer_ready.connect(_on_peer_ready)
	transport.message_received.connect(_on_message_received)
	transport.peer_closed.connect(_on_peer_closed)
	_register_runtime_enemy(1, "mushroom", "normal", spawn_director.spawn_position(1), 100.0, 12.0)
	var result := transport.start(port)
	if result != OK:
		push_error("Unable to start movement server: %s" % result)

func _process(_delta: float) -> void:
	server_tick += 1
	var now_seconds := Time.get_ticks_msec() / 1000.0
	combat_service.tick_effects(_delta)
	event_director.set_player_count(transport.handshaken_peer_ids.size())
	var event_status := event_director.update(now_seconds)
	if event_status != last_event_status:
		last_event_status = event_status
		_broadcast_event_state(event_status)
	_expire_disconnected_accounts(now_seconds)
	spawn_director.set_player_count(transport.handshaken_peer_ids.size())
	spawn_director.tick(_delta)
	if server_tick % 60 == 0:
		_spawn_director_enemies()
		_cleanup_expired_loot(now_seconds)
	revive_service.update(now_seconds)
	for ai_event in enemy_ai_service.tick(movement_service.player_positions, _delta, now_seconds, enemy_damage_service):
		if str(ai_event.get("type", "")) == "attack":
			enemy_animation_states[int(ai_event.get("enemy_id", -1))] = "attacking"
		if ai_event.get("type", "") != "attack":
			continue
		var peer_id := int(ai_event["player_id"])
		var account_id := str(peer_accounts.get(peer_id, ""))
		if not account_id.is_empty():
			revive_service.apply_damage(account_id, float(ai_event["damage"]), now_seconds)
	if server_tick % 3 == 0:
		_broadcast_enemy_states()
	for destination_peer_id in transport.handshaken_peer_ids:
		for player_id in movement_service.player_ids():
			var snapshot := NetworkProtocol.build_position_snapshot(
				player_id, movement_service.position_for(player_id), server_tick
			)
			transport.send_to_peer(destination_peer_id, snapshot)
	if server_tick % 30 == 0:
		_broadcast_player_states()

func _cleanup_expired_loot(now_seconds: float) -> void:
	for item_id in inventory_service.cleanup_expired(now_seconds):
		_broadcast_message(NetworkProtocol.build_loot_despawn(item_id, "expired"), -1)

func _on_peer_ready(peer_id: int, _handshake: Dictionary) -> void:
	var handshake: Dictionary = _handshake
	var account_id := str(handshake.get("account_id", "peer-%d" % peer_id))
	var spawn_position := Vector3(0.0, 1.0, 0.0)
	var persisted_snapshot: Dictionary = _load_persisted_snapshot(account_id)
	var should_restore_progression := not disconnected_at.has(account_id) and not account_peers.has(account_id)
	if not persisted_snapshot.is_empty():
		spawn_position = _vector_from_snapshot(persisted_snapshot.get("position", {}), spawn_position)
	if disconnected_positions.has(account_id):
		spawn_position = disconnected_positions[account_id]
	var restored_stats: Dictionary = disconnected_stats.get(account_id, _dictionary_or_empty(persisted_snapshot.get("stats", {})))
	if account_peers.has(account_id):
		var previous_peer_id: int = account_peers[account_id]
		if movement_service.player_positions.has(previous_peer_id):
			spawn_position = movement_service.position_for(previous_peer_id)
		movement_service.unregister_player(previous_peer_id)
		combat_service.unregister_player(previous_peer_id)
		restored_stats = player_stats.get(previous_peer_id, restored_stats)
		player_stats.erase(previous_peer_id)
	movement_service.register_player(peer_id, spawn_position)
	combat_service.register_player(peer_id)
	progression_service.register_player(account_id)
	if should_restore_progression:
		progression_service.restore_player(account_id, _dictionary_or_empty(persisted_snapshot.get("progression", {})))
	if not inventory_service.has_player(account_id):
		var persisted_inventory := _dictionary_or_empty(persisted_snapshot.get("inventory", {}))
		if persisted_inventory.is_empty() or not inventory_service.restore_player(account_id, persisted_inventory):
			inventory_service.register_player(account_id)
	player_stats[peer_id] = restored_stats if not restored_stats.is_empty() else _stats_for_account(account_id)
	revive_service.register_player(account_id, maxi(1, transport.handshaken_peer_ids.size()), float(player_stats[peer_id].get("max_hp", 100.0)))
	peer_accounts[peer_id] = account_id
	account_peers[account_id] = peer_id
	disconnected_positions.erase(account_id)
	disconnected_stats.erase(account_id)
	disconnected_at.erase(account_id)
	_send_progression_state(peer_id, account_id)
	transport.send_to_peer(peer_id, NetworkProtocol.build_inventory_state(account_id, inventory_service.snapshot_for(account_id)))
	_send_enemy_spawns(peer_id)
	if not event_director.active_event.is_empty():
		transport.send_to_peer(peer_id, NetworkProtocol.build_event_state(event_director.active_event, last_event_status))

func start_director_event(event_type: String, duration := 60.0, base_reward := 100, boss_hp := 0.0, boss_damage := 0.0) -> bool:
	event_director.set_player_count(transport.handshaken_peer_ids.size())
	var started := event_director.start_event(event_type, Time.get_ticks_msec() / 1000.0, duration, base_reward, boss_hp, boss_damage)
	if started:
		last_event_status = "active"
		_broadcast_event_state(last_event_status)
	return started

func complete_director_event() -> bool:
	if not event_director.complete_event():
		return false
	var reward: Dictionary = event_director.claim_reward()
	if not reward.is_empty():
		progression_service.grant_shared_xp(int(reward.get("xp", 0)))
		for peer_id in transport.handshaken_peer_ids:
			var account_id := str(peer_accounts.get(peer_id, ""))
			if account_id.is_empty():
				continue
			_send_progression_state(peer_id, account_id)
			_save_account_snapshot(peer_id, account_id)
	last_event_status = "success"
	_broadcast_event_state(last_event_status)
	return true

func _on_message_received(peer_id: int, message: Dictionary) -> void:
	var message_type: String = str(message.get("type", ""))
	if message_type == NetworkProtocol.MESSAGE_ATTACK_INTENT:
		_handle_attack(peer_id, message)
		return
	if message_type == NetworkProtocol.MESSAGE_UPGRADE_INTENT:
		_handle_upgrade(peer_id, message)
		return
	if message_type == NetworkProtocol.MESSAGE_REVIVE_INTENT:
		_handle_revive(peer_id, message)
		return
	if message_type == NetworkProtocol.MESSAGE_LOOT_PICKUP_INTENT:
		_handle_loot_pickup(peer_id, message)
		return
	if message_type == NetworkProtocol.MESSAGE_EQUIP_INTENT:
		_handle_equip(peer_id, message)
		return
	if message_type != NetworkProtocol.MESSAGE_MOVEMENT_INTENT:
		return
	var input_value = message.get("input", {})
	if typeof(input_value) != TYPE_DICTIONARY:
		return
	var intent := Vector2(
		float(input_value.get("x", 0.0)),
		float(input_value.get("y", 0.0))
	)
	movement_service.apply_intent(peer_id, intent, 1.0 / 60.0)

func _handle_upgrade(peer_id: int, message: Dictionary) -> void:
	var account_id := str(peer_accounts.get(peer_id, ""))
	if account_id.is_empty():
		return
	var upgrade_id := str(message.get("upgrade_id", ""))
	if progression_service.choose_upgrade(account_id, upgrade_id):
		player_stats[peer_id] = UpgradeEffectRulesScript.apply(player_stats.get(peer_id, {}), upgrade_id)
		movement_service.set_player_speed(peer_id, _movement_speed_for(player_stats[peer_id]))
		_save_account_snapshot(peer_id, account_id)
		transport.send_to_peer(peer_id, NetworkProtocol.build_upgrade_result(true, upgrade_id))
		_send_progression_state(peer_id, account_id)
		return
	transport.send_to_peer(peer_id, NetworkProtocol.build_upgrade_result(false, upgrade_id, "invalid_or_unavailable_offer"))

func _handle_revive(peer_id: int, message: Dictionary) -> void:
	var reviver_id := str(peer_accounts.get(peer_id, ""))
	var target_id := str(message.get("target_account_id", ""))
	if not reviver_id.is_empty() and revive_service.revive_by_teammate(reviver_id, target_id):
		_broadcast_player_states()

func _handle_attack(peer_id: int, message: Dictionary) -> void:
	var account_id := str(peer_accounts.get(peer_id, ""))
	var enemy_id := int(message.get("enemy_id", -1))
	var result: Dictionary = combat_service.try_basic_attack(
		peer_id,
		enemy_id,
		str(message.get("weapon_family", "")),
		player_stats.get(peer_id, {}),
		Time.get_ticks_msec() / 1000.0,
		movement_service.position_for(peer_id),
		enemy_ai_service.position_for(enemy_id),
		str(message.get("skill_id", "")),
		int(message.get("client_tick", -1))
	)
	result["attacker_id"] = peer_id
	if bool(result.get("defeated", false)) and not defeated_enemies.has(enemy_id):
		var loot_position := enemy_ai_service.position_for(enemy_id)
		defeated_enemies[enemy_id] = true
		spawn_director.register_despawn(1)
		_broadcast_enemy_despawn(enemy_id)
		enemy_ai_service.unregister_enemy(enemy_id)
		enemy_damage_service.unregister_enemy(enemy_id)
		combat_service.unregister_enemy(enemy_id)
		var xp_gained := ScalingRulesScript.xp_reward_for_kill(25, transport.handshaken_peer_ids.size())
		var leveled_accounts := progression_service.grant_shared_xp(xp_gained)
		for leveled_account in leveled_accounts:
			if account_peers.has(leveled_account):
				_save_account_snapshot(account_peers[leveled_account], leveled_account)
		result["xp_gained"] = xp_gained
		result["leveled_accounts"] = leveled_accounts
		result["reward"] = {
			"type": "enemy_defeat",
			"enemy_id": enemy_id,
			"xp_gained": xp_gained,
			"killer_id": peer_id
		}
		result["loot"] = LootGeneratorScript.generate_weapon(1000 + enemy_id, WeaponRules.FAMILY_SWORD, "common")
		result["reward"]["loot"] = result["loot"]
		var loot_item_id := "loot-%d" % enemy_id
		if inventory_service.spawn_item(loot_item_id, result["loot"], account_id, Time.get_ticks_msec() / 1000.0, loot_position):
			result["loot_item_id"] = loot_item_id
			_broadcast_message(NetworkProtocol.build_loot_spawn(loot_item_id, result["loot"], account_id, loot_position), peer_id)
	var response := NetworkProtocol.build_attack_result(result)
	for destination_peer_id in transport.handshaken_peer_ids:
		transport.send_to_peer(destination_peer_id, response)
		_send_progression_state(destination_peer_id, str(peer_accounts.get(destination_peer_id, "")))

func _handle_loot_pickup(peer_id: int, message: Dictionary) -> void:
	var account_id := str(peer_accounts.get(peer_id, ""))
	var item_id := str(message.get("item_id", ""))
	if account_id.is_empty():
		transport.send_to_peer(peer_id, NetworkProtocol.build_loot_pickup_result({"accepted": false, "reason": "unknown_item_or_player"}))
		return
	var world_item := inventory_service.world_item_for(item_id)
	var had_world_item := not world_item.is_empty()
	var item_position = world_item.get("position") if not world_item.is_empty() else null
	if item_position != null and movement_service.position_for(peer_id).distance_to(item_position) > 3.0:
		transport.send_to_peer(peer_id, NetworkProtocol.build_loot_pickup_result({"accepted": false, "reason": "out_of_range"}))
		return
	var result := inventory_service.try_pick_up(item_id, account_id, Time.get_ticks_msec() / 1000.0)
	transport.send_to_peer(peer_id, NetworkProtocol.build_loot_pickup_result(result))
	if bool(result.get("accepted", false)):
		if had_world_item:
			_broadcast_message(NetworkProtocol.build_loot_despawn(item_id, "picked_up"), -1)
		_broadcast_message(NetworkProtocol.build_inventory_state(account_id, result["inventory"]), peer_id)
	elif str(result.get("reason", "")) == "expired" and not world_item.is_empty():
		_broadcast_message(NetworkProtocol.build_loot_despawn(item_id, "expired"), -1)

func _handle_equip(peer_id: int, message: Dictionary) -> void:
	var account_id := str(peer_accounts.get(peer_id, ""))
	var item_id := str(message.get("item_id", ""))
	var item := inventory_service.item_for(account_id, item_id)
	if account_id.is_empty() or item.is_empty():
		transport.send_to_peer(peer_id, NetworkProtocol.build_equip_result({"accepted": false, "reason": "item_not_owned"}))
		return
	var inventory_validation := inventory_service.validate_equip(account_id, item_id)
	if not bool(inventory_validation.get("accepted", false)):
		transport.send_to_peer(peer_id, NetworkProtocol.build_equip_result(inventory_validation))
		return
	var previous_loadout := combat_service.loadout_for(peer_id)
	var result := combat_service.equip_weapon(peer_id, item)
	if not bool(result.get("accepted", false)):
		transport.send_to_peer(peer_id, NetworkProtocol.build_equip_result(result))
		return
	var inventory_result := inventory_service.equip_item(account_id, item_id)
	if not bool(inventory_result.get("accepted", false)):
		combat_service.restore_loadout(peer_id, previous_loadout)
		transport.send_to_peer(peer_id, NetworkProtocol.build_equip_result(inventory_result))
		return
	transport.send_to_peer(peer_id, NetworkProtocol.build_equip_result(result))
	transport.send_to_peer(peer_id, NetworkProtocol.build_inventory_state(account_id, inventory_result["inventory"]))

func _send_progression_state(peer_id: int, account_id: String) -> void:
	if account_id.is_empty():
		return
	transport.send_to_peer(peer_id, NetworkProtocol.build_progression_state(
		account_id, progression_service.state_for(account_id), player_stats.get(peer_id, {})
	))

func _stats_for_account(account_id: String) -> Dictionary:
	for peer_id in peer_accounts:
		if peer_accounts[peer_id] == account_id and player_stats.has(peer_id):
			return player_stats[peer_id].duplicate(true)
	return {"strength": 10.0, "intelligence": 10.0, "max_hp": 100.0, "damage_percent": 0.0, "cooldown_reduction_percent": 0.0, "movement_speed_percent": 0.0}

func _movement_speed_for(stats: Dictionary) -> float:
	return MovementRules.DEFAULT_SPEED * (1.0 + float(stats.get("movement_speed_percent", 0.0)) / 100.0)

func _spawn_director_enemies() -> void:
	var spawn_count := mini(spawn_director.spawn_budget(), 4)
	for index in spawn_count:
		var definition := EnemyCatalogScript.definition("mushroom", "normal")
		var enemy_id := next_enemy_id
		next_enemy_id += 1
		var position := spawn_director.spawn_position(enemy_id + index)
		_register_runtime_enemy(
			enemy_id,
			"mushroom",
			"normal",
			position,
			float(definition.get("hp", 35.0)),
			float(definition.get("damage", 5.0))
		)
		spawn_director.register_spawn(1)

func _register_runtime_enemy(enemy_id: int, family: String, variant: String, position: Vector3, hp: float, damage: float) -> void:
	combat_service.register_enemy(enemy_id, hp, 0.0)
	enemy_damage_service.register_enemy(enemy_id, position, damage)
	enemy_ai_service.register_enemy(enemy_id, position)
	enemy_metadata[enemy_id] = {"family": family, "variant": variant, "max_hp": hp}
	_broadcast_enemy_spawn(enemy_id)

func _broadcast_enemy_spawn(enemy_id: int, destination_peer_id := -1) -> void:
	if not enemy_metadata.has(enemy_id):
		return
	var metadata: Dictionary = enemy_metadata[enemy_id]
	var state := combat_service.state_for(enemy_id)
	var message := NetworkProtocol.build_enemy_spawn(
		enemy_id,
		str(metadata["family"]),
		str(metadata["variant"]),
		enemy_ai_service.position_for(enemy_id),
		float(state.get("hp", metadata["max_hp"])),
		float(metadata["max_hp"])
	)
	_broadcast_message(message, destination_peer_id)

func _send_enemy_spawns(destination_peer_id: int) -> void:
	for enemy_id in enemy_metadata:
		_broadcast_enemy_spawn(int(enemy_id), destination_peer_id)

func _broadcast_enemy_despawn(enemy_id: int) -> void:
	_broadcast_message(NetworkProtocol.build_enemy_despawn(enemy_id), -1)
	enemy_metadata.erase(enemy_id)

func _broadcast_enemy_states() -> void:
	for enemy_id in enemy_metadata:
		var state: Dictionary = combat_service.state_for(int(enemy_id))
		_broadcast_message(NetworkProtocol.build_enemy_state(
			int(enemy_id),
			enemy_ai_service.position_for(int(enemy_id)),
			float(state.get("hp", 0.0)),
			float(enemy_metadata[enemy_id]["max_hp"]),
			str(enemy_animation_states.get(int(enemy_id), "alive"))
		), -1)
	enemy_animation_states.clear()

func _broadcast_message(message: Dictionary, destination_peer_id: int) -> void:
	if destination_peer_id >= 0:
		transport.send_to_peer(destination_peer_id, message)
		return
	for peer_id in transport.handshaken_peer_ids:
		transport.send_to_peer(peer_id, message)

func _broadcast_player_states() -> void:
	for destination_peer_id in transport.handshaken_peer_ids:
		for account_id in revive_service.players:
			transport.send_to_peer(destination_peer_id, NetworkProtocol.build_player_state(
				account_id,
				revive_service.players[account_id],
				revive_service.tokens,
				revive_service.session_ended
			))

func _broadcast_event_state(status: String) -> void:
	if event_director.active_event.is_empty():
		return
	_broadcast_message(NetworkProtocol.build_event_state(event_director.active_event, status), -1)

func _on_peer_closed(peer_id: int) -> void:
	# Keep the authoritative player state alive during a temporary disconnect.
	# A later handshake for the same account replaces this peer without resetting progression.
	var account_id := str(peer_accounts.get(peer_id, ""))
	if account_id.is_empty():
		movement_service.unregister_player(peer_id)
		combat_service.unregister_player(peer_id)
		player_stats.erase(peer_id)
		return
	if account_peers.get(account_id, -1) == peer_id:
		var snapshot_position := Vector3.ZERO
		if movement_service.player_positions.has(peer_id):
			snapshot_position = movement_service.position_for(peer_id)
			disconnected_positions[account_id] = snapshot_position
		if player_stats.has(peer_id):
			disconnected_stats[account_id] = player_stats[peer_id].duplicate(true)
		_save_persisted_snapshot(account_id, snapshot_position, player_stats.get(peer_id, {}))
		disconnected_at[account_id] = Time.get_ticks_msec() / 1000.0
		# Remove the peer from active simulation immediately. The account's revive
		# state and progression remain preserved during the reconnect grace period.
		movement_service.unregister_player(peer_id)
		combat_service.unregister_player(peer_id)
		player_stats.erase(peer_id)
		account_peers.erase(account_id)
	peer_accounts.erase(peer_id)

func _load_persisted_snapshot(account_id: String) -> Dictionary:
	if persistence_service == null or account_id.is_empty():
		return {}
	return persistence_service.load_account_snapshot(account_id)

func _save_persisted_snapshot(account_id: String, position: Vector3, stats: Dictionary) -> void:
	if persistence_service == null or account_id.is_empty():
		return
	persistence_service.save_account_snapshot(account_id, {
		"account_id": account_id,
		"position": {"x": position.x, "y": position.y, "z": position.z},
		"stats": stats.duplicate(true),
		"progression": progression_service.snapshot_for(account_id),
		"inventory": inventory_service.snapshot_for(account_id)
	})

func _save_account_snapshot(peer_id: int, account_id: String) -> void:
	if movement_service.player_positions.has(peer_id):
		_save_persisted_snapshot(account_id, movement_service.position_for(peer_id), player_stats.get(peer_id, {}))

func _vector_from_snapshot(raw_position: Variant, fallback: Vector3) -> Vector3:
	if typeof(raw_position) != TYPE_DICTIONARY:
		return fallback
	return Vector3(
		float(raw_position.get("x", fallback.x)),
		float(raw_position.get("y", fallback.y)),
		float(raw_position.get("z", fallback.z))
	)

func _dictionary_or_empty(value: Variant) -> Dictionary:
	return value.duplicate(true) if typeof(value) == TYPE_DICTIONARY else {}

func _expire_disconnected_accounts(now_seconds: float) -> void:
	var disconnected_accounts := disconnected_at.keys()
	for account_id in disconnected_accounts:
		if now_seconds < float(disconnected_at[account_id]) + SessionRules.reconnect_protection_seconds():
			continue
		disconnected_at.erase(account_id)
		disconnected_positions.erase(account_id)
		disconnected_stats.erase(account_id)
		revive_service.unregister_player(str(account_id))
