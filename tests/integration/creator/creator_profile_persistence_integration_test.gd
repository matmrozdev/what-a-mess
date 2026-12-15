extends TestCase

const CreatorProfileServiceScript = preload("res://server/features/creator/creator_profile_service.gd")
const PersistenceServiceScript = preload("res://server/features/persistence/persistence_service.gd")
const TEST_PATH := "/tmp/co_za_szpont_creator_profile_persistence_test.json"

func run() -> Array[String]:
	_cleanup()
	var persistence := PersistenceServiceScript.new(TEST_PATH)
	persistence.save_account_snapshot("player-1", {
		"position": {"x": 3.0, "y": 1.0, "z": -2.0},
		"progression": {"level": 4, "xp": 250, "selected_upgrades": ["damage"]}
	})
	var profiles := CreatorProfileServiceScript.new(TEST_PATH)
	var saved := profiles.save_profile("player-1", "Ada", "ranger", "forest_guard")
	var restored := profiles.load_profile("player-1")
	var snapshot := persistence.load_account_snapshot("player-1")

	expect_true(saved.get("accepted", false), "valid creator profile is accepted")
	expect_equal(restored.get("display_name"), "Ada", "creator name survives restart")
	expect_equal(restored.get("class_id"), "ranger", "creator class survives restart")
	expect_equal(restored.get("cosmetic_id"), "forest_guard", "creator cosmetic survives restart")
	expect_equal(snapshot.get("progression", {}).get("level"), 4, "saving profile preserves progression")
	expect_true(not profiles.save_profile("player-1", "Ada", "ranger", "unknown").get("accepted", false), "unknown cosmetic is rejected")
	expect_equal(profiles.load_profile("player-1").get("cosmetic_id"), "forest_guard", "rejected profile does not overwrite saved profile")
	_cleanup()
	return failures

func _cleanup() -> void:
	if FileAccess.file_exists(TEST_PATH):
		DirAccess.remove_absolute(TEST_PATH)
	if FileAccess.file_exists(TEST_PATH + ".tmp"):
		DirAccess.remove_absolute(TEST_PATH + ".tmp")
