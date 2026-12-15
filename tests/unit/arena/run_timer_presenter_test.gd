extends TestCase

const Presenter = preload("res://client/features/arena/run_timer_presenter.gd")

func run() -> Array[String]:
	var explicit := Presenter.snapshot_from_message({"elapsed_seconds": 125.4, "milestone_seconds": 120})
	expect_equal(Presenter.format_time(explicit["elapsed_seconds"]), "02:05", "timer formats authoritative elapsed seconds")
	expect_true(Presenter.format_timer(explicit).contains("2 min reached"), "timer presents an authoritative milestone")
	var derived := Presenter.snapshot_from_message({"started_at": 100.0}, {}, 165.0)
	expect_approx(derived["elapsed_seconds"], 65.0, "timer can derive from server timestamps")
	expect_equal(Presenter.format_time(-2.0), "00:00", "timer clamps invalid elapsed values")
	return failures
