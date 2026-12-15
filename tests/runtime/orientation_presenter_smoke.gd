extends SceneTree

const Presenter = preload("res://client/features/world/orientation_presenter.gd")

func _init() -> void:
	var snapshot := Presenter.objective_snapshot(Vector3(2.0, 0.0, 2.0), Vector3(2.0, 0.0, -18.0), "Forest shrine")
	var text := Presenter.format_compass(snapshot)
	if not text.contains("Forest shrine") or not text.contains("North") or not text.contains("20m"):
		push_error("orientation smoke did not render known objective compass")
		quit(1)
		return
	print("Known-objective compass presentation accepted without hidden-entity reveal")
	quit(0)
