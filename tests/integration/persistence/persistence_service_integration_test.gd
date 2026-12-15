extends TestCase

const PersistenceServiceScript = preload("res://server/features/persistence/persistence_service.gd")
const TEST_PATH := "/tmp/co_za_szpont_persistence_integration_test.json"

func run() -> Array[String]:
	_cleanup()
	var first_process = PersistenceServiceScript.new(TEST_PATH)
	var account_state := {
		"account_id": "player-1",
		"progression": {"level": 4.0, "xp": 250.0},
		"inventory": ["sword-1", "rune-1"]
	}
	var session_state := {"session_id": "session-1", "players": ["player-1"], "seed": 99.0}
	expect_true(first_process.save_account_snapshot("player-1", account_state), "first service persists account state")
	expect_true(first_process.save_session_snapshot("session-1", session_state), "first service persists session state")

	var restarted_process = PersistenceServiceScript.new(TEST_PATH)
	expect_equal(restarted_process.load_account_snapshot("player-1"), account_state, "account state survives service restart")
	expect_equal(restarted_process.load_session_snapshot("session-1"), session_state, "session state survives service restart")

	var file := FileAccess.open(TEST_PATH, FileAccess.WRITE)
	if file != null:
		file.store_string(JSON.stringify({"schema_version": 999, "accounts": [], "sessions": []}))
		file.close()
		var corrupted_process = PersistenceServiceScript.new(TEST_PATH)
		expect_equal(corrupted_process.load_account_snapshot("player-1"), {}, "unsupported state schema fails closed")
	else:
		push_warning("Skipping corrupt-file persistence assertion because the test file could not be opened")
	_cleanup()
	return failures

func _cleanup() -> void:
	if FileAccess.file_exists(TEST_PATH):
		DirAccess.remove_absolute(TEST_PATH)
	if FileAccess.file_exists(TEST_PATH + ".tmp"):
		DirAccess.remove_absolute(TEST_PATH + ".tmp")
