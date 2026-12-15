extends TestCase

const HealthHudPresenterScript = preload("res://client/features/session/health_hud_presenter.gd")

func run() -> Array[String]:
	var snapshot := HealthHudPresenterScript.snapshot_from_message({"hp": 0, "max_hp": 100, "state": "downed", "tokens": 2}, 100.0, 100.0, "alive", 0)
	expect_equal(snapshot["hp"], 0.0, "authoritative HP is copied into the HUD snapshot")
	expect_equal(snapshot["state"], "downed", "authoritative downed state is copied into the HUD snapshot")
	expect_equal(HealthHudPresenterScript.transition_feedback("alive", "downed"), "Downed — teammate revive available", "downed transition explains available revive")
	expect_equal(HealthHudPresenterScript.transition_feedback("downed", "alive"), "Back in the fight", "recovery transition gives feedback")
	expect_true(HealthHudPresenterScript.format_health(snapshot).contains("State: Downed"), "health label formats the state for players")
	return failures
