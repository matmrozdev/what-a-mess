extends SceneTree

const ArenaScene = preload("res://client/features/arena/arena.tscn")

func _init() -> void:
	var arena := ArenaScene.instantiate()
	arena.name = "EquipmentHudSmokeArena"
	root.add_child(arena)
	await process_frame
	var panel = arena.get("equipment_panel")
	if panel == null:
		_fail("equipment panel was not created")
		return
	if panel._title.text != "Equipment" or panel._details.text != "No weapon equipped":
		_fail("equipment panel starts with an empty loadout")
		return
	arena._on_message_received({
		"type": "inventory_state",
		"capacity": 4,
		"items": [
			{"id": "sword-1", "name": "Oak Sword", "family": "sword", "basic_skill": "slash", "affixes": ["damage", "max_hp"], "equipped": true},
			{"id": "potion-1", "name": "Potion", "affixes": []}
		]
	})
	await process_frame
	var details: String = panel._details.text
	if panel._title.text != "Equipment: Oak Sword" or not details.contains("Family: sword") or not details.contains("Skill: slash"):
		_fail("equipped weapon identity is rendered")
		return
	if not details.contains("Damage %: +5") or not details.contains("Max HP: +10"):
		_fail("authoritative equipment modifiers are rendered")
		return
	arena._on_message_received({"type": "inventory_state", "capacity": 4, "items": []})
	await process_frame
	if panel._details.text != "No weapon equipped":
		_fail("empty equipment state is rendered after unequip")
		return
	print("Equipment HUD presentation accepted")
	arena.queue_free()
	await process_frame
	quit(0)

func _fail(message: String) -> void:
	push_error(message)
	quit(1)
