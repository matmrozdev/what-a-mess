extends TestCase

const Presenter = preload("res://client/features/combat/combat_floating_text_presenter.gd")

func run() -> Array[String]:
	var result := Presenter.format_result({
		"accepted": true,
		"damage": 12.5,
		"critical": true,
		"reaction": "overload"
	})
	expect_true(result.contains("-12.5 damage"), "floating text formats authoritative damage")
	expect_true(result.contains("Critical"), "floating text formats authoritative critical flag")
	expect_true(result.contains("Reaction: Overload"), "floating text formats authoritative reaction")
	expect_equal(Presenter.format_result({"accepted": false, "reason": "out_of_range"}), "Attack rejected: out_of_range", "rejected attacks remain distinct")
	expect_equal(Presenter.format_result({"accepted": true, "heal": 4}), "+4 heal", "authoritative heal is supported without invented damage")
	expect_equal(Presenter.format_result({"accepted": true}), "Attack confirmed", "missing optional fields remain readable")
	return failures
