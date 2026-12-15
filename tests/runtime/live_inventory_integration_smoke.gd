extends SceneTree

const InventoryPanel = preload("res://client/features/inventory/inventory_panel.gd")

func _init() -> void:
	var panel := InventoryPanel.new()
	panel.set_inventory([{"id": "sword-1", "seed": 42, "family": "sword", "rarity": "rare", "condition": "pristine", "affixes": ["damage"], "basic_skill": "slash"}], 12)
	if panel.items.size() != 1 or str(panel.items[0].get("rarity", "")) != "rare":
		push_error("live inventory integration did not retain authoritative item metadata")
		quit(1)
		return
	print("Live inventory integration accepted")
	quit(0)
