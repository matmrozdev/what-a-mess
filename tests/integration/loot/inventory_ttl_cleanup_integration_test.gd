extends TestCase

const InventoryServiceScript = preload("res://server/features/loot/inventory_service.gd")

func run() -> Array[String]:
	var service: InventoryService = InventoryServiceScript.new()
	expect_true(service != null, "inventory service constructs for TTL cleanup")
	service.register_player("owner", 4)
	service.register_player("other", 4)
	service.spawn_item("z-expired", {"name": "old-private"}, "owner", 0.0)
	service.spawn_item("active", {"name": "fresh"}, "owner", 10.0)
	service.spawn_item("a-expired", {"name": "old-public"}, "", 0.0)

	var removed := service.cleanup_expired(60.0)
	expect_equal(removed, ["a-expired", "z-expired"], "expired world items are removed in deterministic order")
	expect_equal(service.world_item_for("a-expired"), {}, "expired public item is removed")
	expect_equal(service.world_item_for("z-expired"), {}, "expired private item is removed")
	expect_true(not service.world_item_for("active").is_empty(), "unexpired item remains available")
	expect_equal(service.cleanup_expired(60.0), [], "cleanup is idempotent at the same timestamp")

	var picked := service.try_pick_up("active", "owner", 11.0)
	expect_true(picked["accepted"], "active item remains pickable before expiry")
	expect_true(service.drop_item("active", "owner", 20.0), "dropped item becomes public")
	expect_equal(service.cleanup_expired(79.9), [], "public item remains before its own TTL")
	expect_equal(service.cleanup_expired(80.0), ["active"], "public item expires from its drop timestamp")
	expect_equal(service.try_pick_up("active", "other", 80.0)["reason"], "already_collected", "collected item cannot be picked again after cleanup")
	return failures
