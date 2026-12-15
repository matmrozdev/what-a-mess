extends TestCase

const Presenter = preload("res://client/features/combat/skill_bar_presenter.gd")

func run() -> Array[String]:
	var skills := Presenter.snapshot_from_message({"skills": [
		{"skill_id": "slash", "label": "Slash", "key_binding": "1", "ready": true, "cost": 0},
		{"skill_id": "nova", "label": "Nova", "key_binding": "2", "cooldown_remaining": 1.5, "cost": 10}
	]})
	expect_equal(skills.size(), 2, "skill bar keeps server-provided entries")
	expect_true(Presenter.format_skill(skills[0]).contains("[1] Slash — Ready"), "ready skill shows key and readiness")
	expect_true(Presenter.format_skill(skills[1]).contains("[2] Nova — 1.5s") and Presenter.format_skill(skills[1]).contains("(10)"), "cooldown and cost remain readable")
	expect_true(Presenter.format_bar(skills).contains("Slash") and Presenter.format_bar(skills).contains("Nova"), "bar formats all skills")
	expect_equal(Presenter.format_bar([]), "Skills unavailable", "empty skill payload has safe fallback")
	return failures
