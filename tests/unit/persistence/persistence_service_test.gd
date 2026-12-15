extends TestCase

const PersistenceServiceScript = preload("res://server/features/persistence/persistence_service.gd")
const TEST_PATH := "/tmp/co_za_szpont_persistence_unit_test.json"

func run() -> Array[String]:
	_cleanup()
	var service = PersistenceServiceScript.new(TEST_PATH)
	expect_true(service.save_account_snapshot("player-1", {"level": 3, "xp": 125}), "account snapshot saves")
	expect_equal(service.load_account_snapshot("player-1").get("level"), 3, "saved account snapshot loads")
	expect_true(service.save_session_snapshot("session-1", {"seed": 42, "active": true}), "session snapshot saves")
	expect_equal(service.load_session_snapshot("session-1").get("seed"), 42, "saved session snapshot loads")
	expect_equal(service.load_session_snapshot("player-1"), {}, "account data is isolated from session namespace")
	expect_true(not service.save_account_snapshot("../escape", {"bad": true}), "path traversal identifier is rejected")
	expect_true(service.delete_account_snapshot("player-1"), "account snapshot deletes")
	expect_equal(service.load_account_snapshot("player-1"), {}, "deleted snapshot is absent")
	_cleanup()
	return failures

func _cleanup() -> void:
	if FileAccess.file_exists(TEST_PATH):
		DirAccess.remove_absolute(TEST_PATH)
	if FileAccess.file_exists(TEST_PATH + ".tmp"):
		DirAccess.remove_absolute(TEST_PATH + ".tmp")
