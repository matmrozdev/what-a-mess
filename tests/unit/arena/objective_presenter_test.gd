extends TestCase

const Presenter = preload("res://client/features/arena/objective_presenter.gd")

func run() -> Array[String]:
	var active := Presenter.snapshot_from_message({
		"event_id": 7,
		"status": "active",
		"objective": "Defend the shrine",
		"progress": 3,
		"target": 10,
		"reward": {"xp": 250}
	})
	expect_approx(Presenter.progress_ratio(active), 0.3, "objective progress uses authoritative target")
	expect_true(Presenter.format_objective(active).contains("Defend the shrine") and Presenter.format_objective(active).contains("3/10"), "active objective shows progress")
	var success := Presenter.snapshot_from_message({"status": "success", "objective": "Defend the shrine", "reward": {"xp": 250}})
	expect_true(Presenter.format_objective(success).contains("Reward: 250 XP"), "successful objective shows authoritative reward")
	var failed := Presenter.snapshot_from_message({"status": "failed", "objective": "Defend the shrine", "reward": {"xp": 250}})
	expect_true(not Presenter.format_objective(failed).contains("Reward:"), "failed objective does not leak reward")
	return failures
