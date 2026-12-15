extends TestCase

const Presenter = preload("res://client/features/character/player_inspect_presenter.gd")

func run() -> Array[String]:
	var snapshot := Presenter.snapshot_from_message({
		"player_id": 4,
		"display_name": "Mila",
		"class_id": "ranger",
		"level": 6,
		"equipment": {"id": "oak_bow", "skill_id": "volley"},
		"stats": {"damage_percent": 12}
	})
	var text := Presenter.format_inspect(snapshot)
	expect_true(text.contains("Mila · Ranger") and text.contains("Level 6"), "inspect shows player identity and level")
	expect_true(text.contains("Weapon: oak_bow") and text.contains("Skill: volley") and text.contains("damage percent 12"), "inspect shows loadout and stats")
	var stale := Presenter.snapshot_from_message({"stale": true}, {"display_name": "Guest"})
	expect_true(Presenter.format_inspect(stale).contains("Snapshot stale"), "inspect makes stale remote data explicit")
	return failures
