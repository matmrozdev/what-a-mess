extends TestCase

const StatusRulesScript = preload("res://shared/features/effects/status_rules.gd")
const ReactionRulesScript = preload("res://shared/features/effects/reaction_rules.gd")

func run() -> Array[String]:
	var statuses := StatusRulesScript.apply_status({}, "chilled", 2.0, 1.0)
	var reaction := ReactionRulesScript.reaction_for("ice", "impact")
	var expired := StatusRulesScript.tick(statuses, 1.0)

	expect_equal(reaction, "shatter", "impact reaction is resolved")
	expect_true(not expired.has("chilled"), "expired status is removed")
	return failures

