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
	expect_equal(duplicate_pickup["reason"], "already_collected", "other-account retry has a stable rejection reason")

	service.spawn_item("item-2", {"name": "Kostur"}, "friend-1", 0.0)
	var private_pickup := service.try_pick_up("item-2", "friend-2", 1.0)
	expect_equal(private_pickup["reason"], "private_item", "private loot is protected")

	service.spawn_item("item-3", {"name": "Buty"}, "", 0.0)
	var full_pickup := service.try_pick_up("item-3", "friend-1", 1.0)
	expect_equal(full_pickup["reason"], "inventory_full", "full inventory rejects pickup")
	return failures
