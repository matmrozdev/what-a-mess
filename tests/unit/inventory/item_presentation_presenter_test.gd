extends TestCase

const Presenter = preload("res://client/features/inventory/item_presentation_presenter.gd")

func run() -> Array[String]:
	var item := Presenter.normalize({
		"id": "sword-1",
		"name": "Oak Sword",
		"type": "sword",
		"rarity": "rare",
		"equipped": true,
		"affixes": [{"id": "power", "name": "+Damage"}]
	})
	expect_true(str(item["icon_path"]).ends_with("assets/weapons/sword.svg"), "known weapon uses authored icon")
	expect_equal(item["icon_fallback"], "SW", "known weapon keeps readable fallback icon")
	expect_equal(item["affixes"].size(), 1, "affixes remain readable")
	expect_true(Presenter.tooltip(item).contains("Equipped") and Presenter.tooltip(item).contains("+Damage"), "tooltip exposes rarity and affix state")
	expect_equal(Presenter.icon_fallback("mystery"), "?", "unknown item has safe icon fallback")
	expect_equal(Presenter.pickup_toast({"accepted": false, "reason": "inventory_full"}), "Pickup unavailable: inventory_full", "rejected pickup stays explicit")
	return failures
