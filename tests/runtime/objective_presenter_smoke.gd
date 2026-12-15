extends SceneTree

const Presenter = preload("res://client/features/arena/objective_presenter.gd")

func _init() -> void:
	var snapshot := Presenter.snapshot_from_message({
		"status": "success",
		"objective": "Defend the shrine",
		"progress": 10,
		"target": 10,
		"reward": {"xp": 250}
	})
	var text := Presenter.format_objective(snapshot)
	if not text.contains("10/10") or not text.contains("Reward: 250 XP"):
		push_error("objective smoke did not render completion and authoritative reward")
		quit(1)
		return
	print("Objective progress, completion, and reward presentation accepted")
	quit(0)
