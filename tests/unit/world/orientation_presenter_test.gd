extends TestCase

const Presenter = preload("res://client/features/world/orientation_presenter.gd")

func run() -> Array[String]:
	var east := Presenter.objective_snapshot(Vector3.ZERO, Vector3(12.0, 0.0, 0.0), "Shrine")
	expect_equal(east["direction"], "East", "compass resolves known objective direction")
	expect_approx(east["distance"], 12.0, "compass uses horizontal distance")
	expect_true(Presenter.format_compass(east).contains("Shrine") and Presenter.format_compass(east).contains("12m"), "compass formats objective and distance")
	var here := Presenter.objective_snapshot(Vector3.ZERO, Vector3.ZERO)
	expect_equal(Presenter.format_compass(here), "Objective unavailable", "coincident objective has safe unavailable state")
	return failures
