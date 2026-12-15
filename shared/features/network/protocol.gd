extends RefCounted
class_name NetworkProtocol

const PROTOCOL_VERSION := 1
const MAX_MESSAGE_BYTES := 4096
const MESSAGE_HELLO := "hello"
const MESSAGE_HELLO_ACCEPTED := "hello_accepted"
const MESSAGE_HELLO_REJECTED := "hello_rejected"
const MESSAGE_MOVEMENT_INTENT := "movement_intent"
const MESSAGE_POSITION_SNAPSHOT := "position_snapshot"
const MESSAGE_ATTACK_INTENT := "attack_intent"
const MESSAGE_ATTACK_RESULT := "attack_result"
const MESSAGE_PROGRESSION_STATE := "progression_state"
const MESSAGE_UPGRADE_INTENT := "upgrade_intent"
const MESSAGE_UPGRADE_RESULT := "upgrade_result"
const MESSAGE_PLAYER_STATE := "player_state"
const MESSAGE_REVIVE_INTENT := "revive_intent"
const MESSAGE_ENEMY_SPAWN := "enemy_spawn"
const MESSAGE_ENEMY_DESPAWN := "enemy_despawn"
const MESSAGE_ENEMY_STATE := "enemy_state"
const MESSAGE_LOOT_SPAWN := "loot_spawn"
const MESSAGE_LOOT_DESPAWN := "loot_despawn"
const MESSAGE_LOOT_PICKUP_INTENT := "loot_pickup_intent"
const MESSAGE_LOOT_PICKUP_RESULT := "loot_pickup_result"
const MESSAGE_EQUIP_INTENT := "equip_intent"
const MESSAGE_EQUIP_RESULT := "equip_result"
const MESSAGE_INVENTORY_STATE := "inventory_state"
const MESSAGE_EVENT_STATE := "event_state"

static func build_hello(client_version: String, request_id: String, account_id := "", auth_token := "") -> Dictionary:
	var hello := {
		"type": MESSAGE_HELLO,
		"protocol_version": PROTOCOL_VERSION,
		"client_version": client_version,
		"request_id": request_id
	}
	if not account_id.is_empty():
		hello["account_id"] = account_id
	if not auth_token.is_empty():
		hello["auth_token"] = auth_token
	return hello

static func build_movement_intent(intent: Vector2, client_tick: int) -> Dictionary:
	return {
		"type": MESSAGE_MOVEMENT_INTENT,
		"input": {"x": intent.x, "y": intent.y},
		"client_tick": client_tick
	}

static func build_position_snapshot(player_id: int, position: Vector3, server_tick: int) -> Dictionary:
	return {
		"type": MESSAGE_POSITION_SNAPSHOT,
		"player_id": player_id,
		"position": {"x": position.x, "y": position.y, "z": position.z},
		"server_tick": server_tick
	}

static func build_attack_intent(enemy_id: int, weapon_family: String, client_tick: int, skill_id := "") -> Dictionary:
	var intent := {
		"type": MESSAGE_ATTACK_INTENT,
		"enemy_id": enemy_id,
		"weapon_family": weapon_family,
		"client_tick": client_tick
	}
	if not str(skill_id).is_empty():
		intent["skill_id"] = str(skill_id)
	return intent

static func build_attack_result(result: Dictionary) -> Dictionary:
	var message := result.duplicate()
	message["type"] = MESSAGE_ATTACK_RESULT
	return message

static func build_progression_state(account_id: String, state: Dictionary, stats := {}) -> Dictionary:
	return {
		"type": MESSAGE_PROGRESSION_STATE,
		"account_id": account_id,
		"level": int(state.get("level", 1)),
		"xp": int(state.get("xp", 0)),
		"offers": state.get("offers", []).duplicate(),
		"stats": stats.duplicate(true)
	}

static func build_upgrade_intent(upgrade_id: String, client_tick: int) -> Dictionary:
	return {
		"type": MESSAGE_UPGRADE_INTENT,
		"upgrade_id": upgrade_id,
		"client_tick": client_tick
	}

static func build_upgrade_result(accepted: bool, upgrade_id: String, reason := "") -> Dictionary:
	return {
		"type": MESSAGE_UPGRADE_RESULT,
		"accepted": accepted,
		"upgrade_id": upgrade_id,
		"reason": reason
	}

static func build_player_state(account_id: String, state: Dictionary, tokens: int, session_ended: bool) -> Dictionary:
	return {
		"type": MESSAGE_PLAYER_STATE,
		"account_id": account_id,
		"state": state.get("state", DeathRules.STATE_ALIVE),
		"hp": float(state.get("hp", 0.0)),
		"max_hp": float(state.get("max_hp", 0.0)),
		"downed_at": float(state.get("downed_at", -1.0)),
		"tokens": tokens,
		"session_ended": session_ended
	}

static func build_revive_intent(target_account_id: String, client_tick: int) -> Dictionary:
	return {
		"type": MESSAGE_REVIVE_INTENT,
		"target_account_id": target_account_id,
		"client_tick": client_tick
	}

static func build_enemy_spawn(enemy_id: int, family: String, variant: String, position: Vector3, hp: float, max_hp: float) -> Dictionary:
	return {
		"type": MESSAGE_ENEMY_SPAWN,
		"enemy_id": enemy_id,
		"family": family,
		"variant": variant,
		"position": {"x": position.x, "y": position.y, "z": position.z},
		"hp": hp,
		"max_hp": max_hp
	}

static func build_enemy_despawn(enemy_id: int, reason := "defeated") -> Dictionary:
	return {
		"type": MESSAGE_ENEMY_DESPAWN,
		"enemy_id": enemy_id,
		"reason": reason
	}

static func build_enemy_state(enemy_id: int, position: Vector3, hp: float, max_hp: float, state := "alive") -> Dictionary:
	return {
		"type": MESSAGE_ENEMY_STATE,
		"enemy_id": enemy_id,
		"position": {"x": position.x, "y": position.y, "z": position.z},
		"hp": hp,
		"max_hp": max_hp,
		"state": state
	}

static func build_loot_spawn(item_id: String, item: Dictionary, owner_account_id: String, position: Vector3) -> Dictionary:
	return {
		"type": MESSAGE_LOOT_SPAWN,
		"item_id": item_id,
		"item": item.duplicate(true),
		"owner_account_id": owner_account_id,
		"position": {"x": position.x, "y": position.y, "z": position.z}
	}

static func build_loot_pickup_intent(item_id: String) -> Dictionary:
	return {"type": MESSAGE_LOOT_PICKUP_INTENT, "item_id": item_id}

static func build_loot_pickup_result(result: Dictionary) -> Dictionary:
	var message := result.duplicate(true)
	message["type"] = MESSAGE_LOOT_PICKUP_RESULT
	return message

static func build_loot_despawn(item_id: String, reason := "picked_up") -> Dictionary:
	return {"type": MESSAGE_LOOT_DESPAWN, "item_id": item_id, "reason": reason}

static func build_equip_intent(item_id: String, client_tick: int) -> Dictionary:
	return {"type": MESSAGE_EQUIP_INTENT, "item_id": item_id, "client_tick": client_tick}

static func build_equip_result(result: Dictionary) -> Dictionary:
	var message := result.duplicate(true)
	message["type"] = MESSAGE_EQUIP_RESULT
	return message

static func build_inventory_state(account_id: String, inventory: Dictionary) -> Dictionary:
	return {
		"type": MESSAGE_INVENTORY_STATE,
		"account_id": account_id,
		"items": inventory.get("items", []).duplicate(true),
		"capacity": int(inventory.get("capacity", 0))
	}

static func build_event_state(event: Dictionary, status: String) -> Dictionary:
	var message := {
		"type": MESSAGE_EVENT_STATE,
		"status": status,
		"event_id": int(event.get("event_id", 0)),
		"event_type": str(event.get("type", "")),
		"objective": str(event.get("objective", "")),
		"started_at": float(event.get("started_at", 0.0)),
		"expires_at": float(event.get("expires_at", 0.0)),
		"completed": bool(event.get("completed", false))
	}
	if event.has("reward") and (status == "success" or status == "failed"):
		message["reward"] = event["reward"].duplicate(true)
	return message

static func encode(message: Dictionary) -> String:
	return JSON.stringify(message)

static func decode(payload: String) -> Dictionary:
	if payload.to_utf8_buffer().size() > MAX_MESSAGE_BYTES:
		return {}
	var parsed = JSON.parse_string(payload)
	if typeof(parsed) != TYPE_DICTIONARY:
		return {}
	return parsed

static func is_supported_message(message: Dictionary) -> bool:
	return message.get("type", "") == MESSAGE_HELLO
