extends TestCase

const PresenterScript = preload("res://client/features/effects/effect_hud_presenter.gd")

func run() -> Array[String]:
	var snapshot := {
		"statuses": {
			"burning": {"stacks": 2, "duration": 2.5},
			"chilled": {"stacks": 1, "duration": 1.0}
		},
		"reactions": ["overload"]
	}
	var formatted := PresenterScript.format_snapshot(snapshot, {"rune_id": "rune-fire", "relic_id": "relic-might"})
	expect_true(formatted.contains("Burning x2 (2.5s)"), "HUD formats authoritative status stacks and duration")
	expect_true(formatted.contains("Chilled x1 (1.0s)"), "HUD formats multiple statuses")
	expect_true(formatted.contains("Rune: rune-fire"), "HUD shows authoritative rune slot")
	expect_true(formatted.contains("Relic: relic-might"), "HUD shows authoritative relic slot")
	expect_true(formatted.contains("Reactions: Overload"), "HUD shows authoritative reactions")
	var empty := PresenterScript.format_snapshot({}, {})
	expect_true(empty.contains("Statuses: None"), "empty status snapshot is readable")
	expect_true(empty.contains("Rune: Empty") and empty.contains("Relic: Empty"), "empty loadout slots are readable")
	expect_true(empty.contains("Reactions: None"), "empty reaction history is readable")
	return failures
