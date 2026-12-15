extends TestCase

const CreatorRulesScript = preload("res://shared/features/creator/creator_rules.gd")

func run() -> Array[String]:
	var profile := CreatorRulesScript.create_profile("Mati", "ranger", "blue_hood")
	profile["level"] = 12
	profile["xp"] = 340
	var session_profile := CreatorRulesScript.start_new_session(profile)
	var hud := CreatorRulesScript.hud_snapshot(session_profile, 150.0, 90.0)

	expect_equal(session_profile["level"], 1, "new session resets level")
	expect_equal(session_profile["xp"], 0, "new session resets xp")
	expect_equal(session_profile["cosmetic_id"], "blue_hood", "new session preserves cosmetic")
	expect_equal(hud["health"], 90.0, "HUD clamps health to maximum")
	return failures
