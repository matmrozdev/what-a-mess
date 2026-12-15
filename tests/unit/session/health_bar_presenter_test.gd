extends TestCase

const PresenterScript = preload("res://client/features/session/health_bar_presenter.gd")

func run() -> Array[String]:
	var snapshot := {"hp": 25.0, "max_hp": 100.0, "state": "downed"}
	expect_equal(PresenterScript.ratio(snapshot), 0.25, "health bar uses authoritative HP ratio")
	expect_equal(PresenterScript.state_label(snapshot), "Downed", "health bar exposes downed state")
	expect_equal(PresenterScript.accessible_label(snapshot), "HP 25 of 100 — Downed", "health bar has an accessible text label")
	expect_equal(PresenterScript.ratio({"hp": 50.0, "max_hp": 0.0}), 1.0, "invalid max HP does not create a division error")
	return failures
