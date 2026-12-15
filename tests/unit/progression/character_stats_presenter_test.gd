extends TestCase

const Presenter = preload("res://client/features/progression/character_stats_presenter.gd")

func run() -> Array[String]:
	var snapshot := Presenter.snapshot_from_message({
		"level": 4,
		"xp": 125,
		"class_id": "ranger",
		"weapon_id": "bow",
		"stats": {
			"max_hp": 140,
			"base": {"max_hp": 100},
			"upgrades": {"damage_percent": 20},
			"items": {"defense": 5}
		}
	})
	var formatted := Presenter.format_sheet(snapshot)
	expect_true(formatted.contains("Level 4 | XP 125"), "sheet presents authoritative progression")
	expect_true(formatted.contains("Class: ranger") and formatted.contains("Weapon: bow"), "sheet presents authoritative identity")
	expect_true(formatted.contains("Max HP: 140"), "sheet presents resolved authoritative stat")
	expect_true(formatted.contains("Base: Max HP 100") and formatted.contains("Upgrades: Damage 20"), "sheet separates stat contributions")
	var fallback := Presenter.snapshot_from_message({}, {"level": 2, "xp": 7, "class_id": "fighter"})
	expect_equal(fallback["level"], 2, "missing message fields use display fallback")
	expect_true(Presenter.format_sheet({}).contains("Level 1 | XP 0"), "empty snapshot remains readable")
	return failures
