extends RefCounted
class_name InventoryService

var capacities: Dictionary = {}
var inventories: Dictionary = {}
var world_items: Dictionary = {}
var item_catalog: Dictionary = {}
var pickup_results: Dictionary = {}
var pickup_result_order: Array[String] = []
var collected_items: Dictionary = {}
const MAX_CACHED_PICKUP_RESULTS := 256

func register_player(account_id: String, capacity := InventoryRules.DEFAULT_CAPACITY) -> void:
	if inventories.has(account_id):
		capacities[account_id] = InventoryRules.normalized_capacity(capacity)
		return
	capacities[account_id] = InventoryRules.normalized_capacity(capacity)
	inventories[account_id] = []

func spawn_item(item_id: String, item: Dictionary, owner_account_id: String, created_at: float, position = null) -> bool:
	if world_items.has(item_id):
		return false
	var stored_item := item.duplicate(true)
	stored_item["id"] = item_id
	item_catalog[item_id] = stored_item
	world_items[item_id] = {
		"item": stored_item,
		"owner_account_id": owner_account_id,
		"created_at": created_at,
		"public": false,
		"position": position
	}
	return true

func drop_item(item_id: String, account_id: String, now: float) -> bool:
	if not inventories.has(account_id) or item_id not in inventories[account_id]:
		return false
	if world_items.has(item_id):
		return false
	var index: int = inventories[account_id].find(item_id)
	inventories[account_id].remove_at(index)
	world_items[item_id] = {
		"item": item_catalog.get(item_id, {"id": item_id}).duplicate(true),
		"owner_account_id": account_id,
		"created_at": now,
		"public": true
	}
	return true

func try_pick_up(item_id: String, account_id: String, now: float) -> Dictionary:
	var cache_key := _pickup_cache_key(item_id, account_id)
	if pickup_results.has(cache_key):
		return pickup_results[cache_key].duplicate(true)
	if not world_items.has(item_id) or not inventories.has(account_id):
		if collected_items.has(item_id) and inventories.has(account_id):
			return {"accepted": false, "reason": "already_collected"}
		return {"accepted": false, "reason": "unknown_item_or_player"}
	var world_item: Dictionary = world_items[item_id]
	if LootRules.is_expired(world_item["created_at"], now):
		world_items.erase(item_id)
		return {"accepted": false, "reason": "expired"}
	if not LootRules.can_pick_up(world_item["owner_account_id"], account_id, world_item["public"]):
		return {"accepted": false, "reason": "private_item"}
	if not InventoryRules.can_add(inventories[account_id].size(), capacities[account_id]):
		return {"accepted": false, "reason": "inventory_full"}
	inventories[account_id].append(item_id)
	world_items.erase(item_id)
	var result := {
		"accepted": true,
		"item_id": item_id,
		"item": world_item["item"].duplicate(true),
		"inventory": inventory_for(account_id)
	}
	collected_items[item_id] = account_id
	_remember_pickup_result(cache_key, result)
	return result

func cleanup_expired(now: float) -> Array[String]:
	var expired: Array[String] = []
	for item_id in world_items:
		var world_item: Dictionary = world_items[item_id]
		if LootRules.is_expired(float(world_item.get("created_at", 0.0)), now):
			expired.append(str(item_id))
	expired.sort()
	for item_id in expired:
		world_items.erase(item_id)
	return expired

func world_item_for(item_id: String) -> Dictionary:
	return world_items.get(item_id, {}).duplicate(true)

func inventory_for(account_id: String) -> Dictionary:
	return {
		"items": inventories.get(account_id, []).duplicate(),
		"capacity": int(capacities.get(account_id, 0))
	}

func _pickup_cache_key(item_id: String, account_id: String) -> String:
	return "%s|%s" % [item_id, account_id]

func _remember_pickup_result(cache_key: String, result: Dictionary) -> void:
	pickup_results[cache_key] = result.duplicate(true)
	pickup_result_order.append(cache_key)
	while pickup_result_order.size() > MAX_CACHED_PICKUP_RESULTS:
		var oldest: String = str(pickup_result_order.pop_front())
		pickup_results.erase(oldest)
