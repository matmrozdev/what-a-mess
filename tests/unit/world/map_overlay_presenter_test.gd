extends TestCase

const Presenter = preload("res://client/features/world/map_overlay_presenter.gd")

func run() -> Array[String]:
	var snapshot := Presenter.snapshot_from_message({
		"title": "Forest map",
		"objective_name": "Shrine",
		"landmarks": [
			{"id": "shrine", "name": "Ancient shrine", "discovered": true},
			{"id": "hidden_cave", "name": "Hidden cave", "discovered": false}
		]
	})
	var text := Presenter.format_overlay(snapshot)
	expect_true(text.contains("Objective: Shrine") and text.contains("Ancient shrine"), "map overlay shows known objective and landmark")
	expect_true(not text.contains("Hidden cave"), "map overlay does not reveal undiscovered landmark")
	var empty := Presenter.snapshot_from_message({})
	expect_true(Presenter.format_overlay(empty).contains("No discovered landmarks"), "empty map has explicit fallback")
	return failures
