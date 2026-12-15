extends TestCase

const Presenter = preload("res://client/features/inventory/inventory_grid_presenter.gd")

func run() -> Array[String]:
	var items := [
		{"id": "sword-1", "name": "Oak Sword", "rarity": "common"},
		{"id": "ring-1", "name": "Amber Ring", "rarity": "legendary", "equipped": true, "is_new": true, "affixes": [{"id": "power"}]},
		{"id": "potion-1", "name": "Small Potion", "rarity": "rare"}
	]
	var sorted := Presenter.visible_items(items)
	expect_equal(sorted[0]["id"], "ring-1", "inventory sorts high-rarity items first")
	expect_equal(Presenter.visible_items(items, "sword")[0]["id"], "sword-1", "inventory query filters by item name")
	expect_equal(Presenter.visible_items(items, "", "rare").size(), 1, "inventory rarity filter is presentation-only")
	var details := Presenter.format_details(items[1])
	expect_true(details.contains("Equipped") and details.contains("New") and details.contains("Affixes: 1"), "item details expose readable presentation states")
	expect_equal(Presenter.format_details({}), "Empty slot", "empty inventory slot has a readable fallback")
	return failures
