extends TestCase

const Presenter = preload("res://client/features/settings/keybinds_presenter.gd")

func run() -> Array[String]:
	var normalized := Presenter.normalize_bindings({"move_up": "ArrowUp", "pause": ""})
	expect_equal(normalized["move_up"], "ArrowUp", "custom movement binding is preserved")
	expect_equal(normalized["pause"], "Escape", "empty binding falls back safely")
	expect_equal(normalized["revive"], "R", "missing binding uses the desktop default")
	var conflict := Presenter.validate_rebind("revive", "ArrowUp", normalized)
	expect_true(not conflict["ok"], "duplicate key is rejected case-insensitively")
	expect_true(conflict["reason"].find("Move up") >= 0, "duplicate feedback identifies the conflicting action")
	expect_true(Presenter.validate_rebind("revive", "T", normalized)["ok"], "unused key is accepted for review")
	expect_true(not Presenter.validate_rebind("unknown", "T", normalized)["ok"], "unknown action is rejected")
	expect_equal(Presenter.rows({}).size(), Presenter.ACTION_ORDER.size(), "control rows are complete and deterministic")
	expect_equal(Presenter.rows({})[0]["label"], "Move up", "control rows have readable labels")
	return failures
