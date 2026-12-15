extends TestCase

const ProgressionServiceScript = preload("res://server/features/progression/progression_service.gd")
const PersistenceServiceScript = preload("res://server/features/persistence/persistence_service.gd")
const TEST_PATH := "/tmp/co_za_szpont_progression_persistence_test.json"

func run() -> Array[String]:
	var progression := ProgressionServiceScript.new(123)
	progression.register_player("friend-1")
	progression.register_player("friend-2")
	var leveled := progression.grant_shared_xp(400)
	var first_state := progression.state_for("friend-1")
	var second_state := progression.state_for("friend-2")
	var selected := progression.choose_upgrade("friend-1", first_state["offers"][0])
	var invalid := progression.choose_upgrade("friend-2", "not-offered")
	progression.register_player("friend-1")
	var preserved := progression.state_for("friend-1")

	expect_equal(leveled.size(), 2, "shared XP levels every player")
	expect_equal(first_state["level"], 2, "first player reaches level two")
	expect_equal(second_state["xp"], 400, "second player shares total XP")
	expect_true(selected, "player can choose own offer")
	expect_true(not invalid, "player cannot choose unavailable offer")
	expect_equal(preserved["level"], 2, "re-registering an account preserves progression")
	var persistence := PersistenceServiceScript.new(TEST_PATH)
	var snapshot := progression.snapshot_for("friend-1")
	expect_true(persistence.save_account_snapshot("friend-1", {"progression": snapshot}), "progression snapshot persists")
	var restored := ProgressionServiceScript.new(123)
	restored.register_player("friend-1")
	expect_true(restored.restore_player("friend-1", persistence.load_account_snapshot("friend-1")["progression"]), "progression snapshot restores")
	expect_equal(restored.state_for("friend-1")["level"], 2, "restored level survives restart")
	expect_equal(restored.state_for("friend-1")["xp"], 400, "restored XP survives restart")
	expect_equal(restored.state_for("friend-1")["selected_upgrades"].size(), 1, "selected upgrade survives restart")
	_cleanup()
	return failures

func _cleanup() -> void:
	if FileAccess.file_exists(TEST_PATH):
		DirAccess.remove_absolute(TEST_PATH)
	if FileAccess.file_exists(TEST_PATH + ".tmp"):
		DirAccess.remove_absolute(TEST_PATH + ".tmp")
