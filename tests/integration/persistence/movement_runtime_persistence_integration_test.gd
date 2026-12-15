extends TestCase

const PersistenceServiceScript = preload("res://server/features/persistence/persistence_service.gd")
const TEST_PATH := "/tmp/co_za_szpont_movement_runtime_persistence.json"

func run() -> Array[String]:
	_cleanup()
	var first_runtime := PersistenceServiceScript.new(TEST_PATH)
	var position := {"x": 3.5, "y": 1.0, "z": -2.0}
	var stats := {"max_hp": 120.0, "damage_percent": 15.0}
	expect_true(first_runtime.save_account_snapshot("friend-1", {
		"account_id": "friend-1",
		"position": position,
		"stats": stats
	}), "runtime snapshot is persisted on disconnect")
	var restarted_runtime := PersistenceServiceScript.new(TEST_PATH)
	var restored := restarted_runtime.load_account_snapshot("friend-1")
	expect_equal(restored["position"], position, "runtime restores authoritative position")
	expect_equal(restored["stats"], stats, "runtime restores server-owned stats")
	_cleanup()
	return failures

func _cleanup() -> void:
	if FileAccess.file_exists(TEST_PATH):
		DirAccess.remove_absolute(TEST_PATH)
	if FileAccess.file_exists(TEST_PATH + ".tmp"):
		DirAccess.remove_absolute(TEST_PATH + ".tmp")
