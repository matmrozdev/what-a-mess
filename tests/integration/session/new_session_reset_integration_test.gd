extends TestCase

const NewSessionServiceScript = preload("res://server/features/session/new_session_service.gd")
const CreatorRulesScript = preload("res://shared/features/creator/creator_rules.gd")

func run() -> Array[String]:
	var service := NewSessionServiceScript.new()
	var profile := CreatorRulesScript.create_profile("Mati", "ranger", "blue_hood")
	profile["level"] = 8
	profile["xp"] = 725
	var started := service.start_session("account-1", profile)

	expect_true(started.get("accepted", false), "valid profile starts a server session")
	var session: Dictionary = started.get("session", {})
	expect_equal(session.get("account_id"), "account-1", "session binds to the requested account")
	expect_equal(session.get("profile", {}).get("level"), 1, "new session resets profile level")
	expect_equal(session.get("profile", {}).get("xp"), 0, "new session resets profile XP")
	expect_equal(session.get("profile", {}).get("cosmetic_id"), "blue_hood", "new session preserves cosmetic selection")
	expect_equal(session.get("progression", {}).get("selected_upgrades", []).size(), 0, "new session clears upgrades")
	expect_equal(session.get("player_state"), "alive", "new session starts alive")
	expect_equal(service.snapshot_for(session.get("session_id", "")).get("session_id"), session.get("session_id"), "server stores authoritative session snapshot")

	var invalid_account := service.start_session("", profile)
	expect_true(not invalid_account.get("accepted", false), "empty account cannot start a session")
	var invalid_profile := service.start_session("account-2", {"class_id": "unknown"})
	expect_true(not invalid_profile.get("accepted", false), "invalid profile cannot start a session")
	return failures
