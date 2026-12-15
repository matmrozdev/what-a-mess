extends TestCase

const PresenterScript = preload("res://client/features/progression/level_up_choice_presenter.gd")

func run() -> Array[String]:
	var text := PresenterScript.format_offers(3, ["Swift", "Vital", "Arcane"])
	expect_true(text.contains("Level 3") and text.contains("[1] Swift"), "offer screen includes level and numbered choices")
	expect_true(text.contains("[2] Vital") and text.contains("[3] Arcane"), "offer screen renders all server-provided choices")
	expect_equal(PresenterScript.feedback_for_result({"accepted": true, "upgrade_id": "swift"}), "Upgrade applied: swift", "accepted result is explicit")
	expect_equal(PresenterScript.feedback_for_result({"accepted": false}), "Upgrade unavailable", "rejected result is explicit")
	return failures
