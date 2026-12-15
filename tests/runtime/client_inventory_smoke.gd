extends SceneTree

const ArenaScene = preload("res://client/features/arena/arena.tscn")
const NetworkProtocolScript = preload("res://shared/features/network/protocol.gd")

func _init() -> void:
	var arena := ArenaScene.instantiate()
	arena.name = "InventorySmokeArena"
	root.add_child(arena)
	await process_frame
	var panel = arena.get("inventory_panel")
	if panel == null:
		_fail("inventory panel was not created")
		return
	if panel.items.size() != 0 or panel.capacity != 24:
		_fail("inventory starts with the expected empty capacity")
		return
	panel.handle_message({"type": NetworkProtocolScript.MESSAGE_INVENTORY_STATE, "capacity": 3, "items": [
		{"id": "sword-1", "name": "Oak Sword", "rarity": "common", "affixes": []}
	]})
	if panel.items.size() != 1 or panel.capacity != 3:
		_fail("inventory state renders item slots and capacity")
		return
	panel.handle_message({"type": NetworkProtocolScript.MESSAGE_LOOT_PICKUP_RESULT, "accepted": true, "item": {"id": "potion-1", "name": "Potion"}})
	if panel.items.size() != 2 or panel.pickup_feedback != "Picked up Potion":
		_fail("accepted pickup updates slots and feedback")
		return
	panel.handle_message({"type": NetworkProtocolScript.MESSAGE_LOOT_PICKUP_RESULT, "accepted": true, "item": {"id": "potion-1", "name": "Potion"}})
	if panel.items.size() != 2:
		_fail("replayed pickup result does not duplicate an inventory item")
		return
	panel.handle_message({"type": NetworkProtocolScript.MESSAGE_LOOT_PICKUP_RESULT, "accepted": false, "reason": "inventory_full"})
	if panel.pickup_feedback != "Pickup unavailable: inventory_full":
		_fail("rejected pickup shows feedback")
		return
	if panel.add_item({"id": "ring-1", "name": "Ring"}) != true or panel.add_item({"id": "gem-1", "name": "Gem"}) != false:
		_fail("capacity rejects items beyond limit")
		return
	print("Client inventory presentation accepted")
	quit()

func _fail(message: String) -> void:
	push_error(message)
	quit(1)
