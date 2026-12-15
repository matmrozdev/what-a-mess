extends TestCase

const InventoryServiceScript = preload("res://server/features/loot/inventory_service.gd")
const PersistenceServiceScript = preload("res://server/features/persistence/persistence_service.gd")
const TEST_PATH := "/tmp/co_za_szpont_inventory_runtime_persistence.json"

func run() -> Array[String]:
	_cleanup()
	var inventory := InventoryServiceScript.new()
	inventory.register_player("friend-1", 2)
	inventory.spawn_item("sword-1", {"name": "Miecz"}, "friend-1", 0.0)
	inventory.spawn_item("rune-1", {"name": "Rune"}, "friend-1", 0.0)
	expect_true(inventory.try_pick_up("sword-1", "friend-1", 1.0)["accepted"], "first item enters the authoritative inventory")
	expect_true(inventory.try_pick_up("rune-1", "friend-1", 1.0)["accepted"], "second item enters the authoritative inventory")

	var persistence := PersistenceServiceScript.new(TEST_PATH)
	expect_true(persistence.save_account_snapshot("friend-1", {"inventory": inventory.snapshot_for("friend-1")}), "inventory snapshot is persisted")
	var restarted_inventory := InventoryServiceScript.new()
	var snapshot: Dictionary = persistence.load_account_snapshot("friend-1").get("inventory", {})
	expect_true(restarted_inventory.restore_player("friend-1", snapshot), "inventory snapshot restores after restart")
	expect_equal(restarted_inventory.inventory_for("friend-1")["items"], ["sword-1", "rune-1"], "restored inventory keeps authoritative item order")
	expect_equal(restarted_inventory.inventory_for("friend-1")["capacity"], 2, "restored inventory keeps capacity")
	var duplicate := restarted_inventory.restore_player("friend-2", {"capacity": 1, "items": [{"id": "sword-1"}, {"id": "sword-1"}]})
	expect_true(duplicate, "restore accepts a structurally valid snapshot")
	expect_equal(restarted_inventory.inventory_for("friend-2")["items"], ["sword-1"], "restore removes duplicate item IDs and enforces capacity")
	_cleanup()
	return failures

func _cleanup() -> void:
	if FileAccess.file_exists(TEST_PATH):
		DirAccess.remove_absolute(TEST_PATH)
	if FileAccess.file_exists(TEST_PATH + ".tmp"):
		DirAccess.remove_absolute(TEST_PATH + ".tmp")
