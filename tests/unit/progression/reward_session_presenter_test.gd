extends TestCase

const Presenter = preload("res://client/features/progression/reward_session_presenter.gd")

func run() -> Array[String]:
	expect_equal(Presenter.progression_text({"level": 4, "xp": 125}), "Level 4  |  XP 125", "progression text keeps authoritative level and XP")
	var victory := Presenter.reward_text({"status": "success", "reward": {"xp": 250}, "loot": [{"id": "staff"}]})
	expect_true(victory.contains("Victory") and victory.contains("+250 XP") and victory.contains("1 loot item"), "victory reward remains readable")
	var defeat := Presenter.reward_text({"status": "failed"})
	expect_equal(defeat, "Defeat", "failed event does not invent rewards")
	expect_equal(Presenter.session_text({"state": "resetting"}), "Starting a fresh run…", "reset state explains the next step")
	expect_equal(Presenter.session_text({"state": "unknown"}), "Session state unavailable", "unknown session state has safe fallback")
	return failures
