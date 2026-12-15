extends TestCase

const Presenter = preload("res://client/features/combat/combat_log_presenter.gd")

func run() -> Array[String]:
	var entries: Array = []
	for damage in range(1, 9):
		entries = Presenter.append(entries, {"type": "attack_result", "accepted": true, "damage": damage})
	expect_equal(entries.size(), Presenter.MAX_ENTRIES, "combat log stays bounded")
	expect_true(str(entries[0]).contains("-3 damage") and str(entries[5]).contains("-8 damage"), "combat log keeps the newest authoritative events")
	var reward := Presenter.append([], {"type": "event_state", "status": "success", "reward": {"xp": 250}})
	expect_true(str(reward[0]).contains("+250 XP"), "combat log records authoritative rewards")
	expect_equal(Presenter.format_log([]), "Combat log: empty", "empty combat log remains readable")
	return failures
