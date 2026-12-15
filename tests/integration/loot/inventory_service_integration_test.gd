extends TestCase

const InventoryServiceScript = preload("res://server/features/loot/inventory_service.gd")

func run() -> Array[String]:
	var service: InventoryService = InventoryServiceScript.new()
	expect_true(service != null, "inventory service constructs through its declared class")
	service.register_player("friend-1", 1)
	service.register_player("friend-2", 1)
	service.spawn_item("item-1", {"name": "Miecz"}, "friend-1", 0.0)
	var owner_pickup := service.try_pick_up("item-1", "friend-1", 1.0)
	var duplicate_pickup := service.try_pick_up("item-1", "friend-2", 1.0)

	expect_true(owner_pickup["accepted"], "owner pickup is accepted")
	expect_true(not duplicate_pickup["accepted"], "same item cannot be picked twice")
	var owner_retry := service.try_pick_up("item-1", "friend-1", 1.1)
	expect_true(owner_retry["accepted"], "same account retry returns cached pickup success")
	expect_equal(owner_retry["inventory"], owner_pickup["inventory"], "pickup retry returns original inventory state")
	expect_equal(owner_retry["inventory"]["items"].size(), 1, "pickup retry keeps one authoritative item record")
	expect_equal(duplicate_pickup["reason"], "already_collected", "other-account retry has a stable rejection reason")

	service.register_player("friend-equip", 2)
	service.spawn_item("sword-equip", {
		"id": "sword-equip",
		"name": "Oak Sword",
		"family": "sword",
		"rarity": "common",
		"basic_skill": "",
		"skill_rarity": "none",
		"affixes": []
	}, "friend-equip", 0.0)
	var weapon_pickup := service.try_pick_up("sword-equip", "friend-equip", 1.0)
	var equip_result := service.equip_item("friend-equip", "sword-equip")
	expect_true(weapon_pickup["accepted"], "weapon pickup is accepted")
	expect_true(equip_result["accepted"], "owned valid weapon can be equipped")
	expect_true(equip_result["inventory"]["items"][0].get("equipped", false), "equipment snapshot marks the selected weapon")
	expect_equal(service.equip_item("friend-equip", "missing-item")["reason"], "item_not_owned", "unknown item cannot be equipped")
	var equipped_before_rejection := service.snapshot_for("friend-equip")
	service.spawn_item("broken-equip", {
		"id": "broken-equip",
		"family": "sword",
		"rarity": "common",
		"condition": "broken",
		"basic_skill": "",
		"skill_rarity": "none",
		"affixes": []
	}, "friend-equip", 0.0)
	service.try_pick_up("broken-equip", "friend-equip", 1.0)
	var broken_validation := service.validate_equip("friend-equip", "broken-equip")
	expect_true(not broken_validation["accepted"], "inventory validation rejects a broken owned weapon before mutation")
	expect_equal(broken_validation["reason"], "broken_item", "inventory validation exposes the stable broken-item reason")
	var rejected_broken := service.equip_item("friend-equip", "broken-equip")
	expect_true(not rejected_broken["accepted"], "broken weapon equip is rejected")
	expect_equal(rejected_broken["reason"], "broken_item", "broken weapon has a stable rejection reason")
	expect_equal(service.snapshot_for("friend-equip")["items"][0].get("equipped", false), equipped_before_rejection["items"][0].get("equipped", false), "rejected equip preserves the current equipped item")

	service.spawn_item("item-2", {"name": "Kostur"}, "friend-1", 0.0)
	var private_pickup := service.try_pick_up("item-2", "friend-2", 1.0)
	expect_equal(private_pickup["reason"], "private_item", "private loot is protected")

	service.spawn_item("item-3", {"name": "Buty"}, "", 0.0)
	var full_pickup := service.try_pick_up("item-3", "friend-1", 1.0)
	expect_equal(full_pickup["reason"], "inventory_full", "full inventory rejects pickup")
	return failures
