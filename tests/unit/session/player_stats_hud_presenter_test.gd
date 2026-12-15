extends TestCase

const PresenterScript = preload("res://client/features/session/player_stats_hud_presenter.gd")

func run() -> Array[String]:
	var text := PresenterScript.format_snapshot(
		{"level": 4, "xp": 135, "class_id": "ranger"},
		{"hp": 75.0, "max_hp": 120.0, "tokens": 2}
	)
	expect_true(text.contains("Class: Ranger"), "HUD uses the authoritative class when available")
	expect_true(text.contains("Level: 4") and text.contains("XP: 135"), "HUD uses authoritative progression values")
	expect_true(text.contains("HP: 75/120") and text.contains("Revive tokens: 2"), "HUD includes authoritative health and revive values")
	var fallback := PresenterScript.format_snapshot({}, {"hp": 100.0, "max_hp": 100.0, "tokens": 0})
	expect_true(fallback.contains("Class: Unavailable"), "HUD does not invent a class when protocol data is absent")
	return failures
