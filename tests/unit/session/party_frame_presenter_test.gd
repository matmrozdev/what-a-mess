extends TestCase

const Presenter = preload("res://client/features/session/party_frame_presenter.gd")

func run() -> Array[String]:
	var snapshot := Presenter.snapshot_from_message({
		"player_id": 4,
		"display_name": "Mila",
		"class_id": "ranger",
		"hp": 35,
		"max_hp": 100,
		"state": "downed",
		"tokens": 2,
		"distance": 6.25
	})
	expect_equal(snapshot["player_id"], 4, "party frame keeps authoritative identity")
	expect_approx(Presenter.health_ratio(snapshot), 0.35, "party frame computes display ratio")
	var formatted := Presenter.format_frame(snapshot)
	expect_true(formatted.contains("Mila · Ranger") and formatted.contains("HP 35/100"), "party frame shows name class and HP")
	expect_true(formatted.contains("Downed") and formatted.contains("Revive available") and formatted.contains("6.") and formatted.contains("m"), "party frame shows state revive cue and distance")
	var fallback := Presenter.snapshot_from_message({}, {"display_name": "Guest", "hp": 10, "max_hp": 20})
	expect_true(Presenter.format_frame(fallback).contains("Guest"), "missing optional fields remain readable")
	return failures
