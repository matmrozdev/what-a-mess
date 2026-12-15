extends SceneTree

const Presenter = preload("res://client/features/arena/run_timer_presenter.gd")

func _init() -> void:
	var snapshot := Presenter.snapshot_from_message({"elapsed_seconds": 305.0, "milestone_seconds": 300})
	var text := Presenter.format_timer(snapshot)
	if not text.contains("Run time 05:05") or not text.contains("5 min reached"):
		push_error("run timer smoke did not render authoritative time and milestone")
		quit(1)
		return
	print("Authoritative run timer and milestone presentation accepted")
	quit(0)
