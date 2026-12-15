extends SceneTree

const Presenter = preload("res://client/features/world/map_overlay_presenter.gd")

func _init() -> void:
	var snapshot := Presenter.snapshot_from_message({"objective_name": "North shrine", "landmarks": [{"name": "North shrine", "known": true}, {"name": "Secret grove", "known": false}]})
	var text := Presenter.format_overlay(snapshot)
	if not text.contains("North shrine") or text.contains("Secret grove"):
		push_error("map overlay smoke exposed undiscovered content or hid known objective")
		quit(1)
		return
	print("Known-landmark map overlay presentation accepted")
	quit(0)
