extends TestCase

const PresenterScript = preload("res://client/features/progression/level_up_choice_presenter.gd")

func run() -> Array[String]:
	var text := PresenterScript.format_offers(3, ["Swift", "Vital", "Arcane"])
	expect_true(text.contains("Level 3") and text.contains("Upgrades available (Tab)"), "offer screen points to the Tab upgrade panel")
	var hint := PresenterScript.format_hud_hint(3, ["movement_speed"], "", false)
	expect_true(hint.contains("Press Tab to choose"), "closed panel exposes the Tab hint")
	expect_equal(PresenterScript.card_description("movement_speed"), "+1% movement speed", "movement card shows its concrete effect")
	expect_equal(PresenterScript.feedback_for_result({"accepted": true, "upgrade_id": "swift"}), "Upgrade applied: swift", "accepted result is explicit")
	expect_equal(PresenterScript.feedback_for_result({"accepted": false}), "Upgrade unavailable", "rejected result is explicit")
	return failures
