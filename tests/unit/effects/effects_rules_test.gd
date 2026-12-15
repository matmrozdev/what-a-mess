extends TestCase

const StatusRulesScript = preload("res://shared/features/effects/status_rules.gd")
const ReactionRulesScript = preload("res://shared/features/effects/reaction_rules.gd")
const RuneRulesScript = preload("res://shared/features/effects/rune_rules.gd")

func run() -> Array[String]:
	var statuses := StatusRulesScript.apply_status({}, "burning", 5.0, 3.0)
	statuses = StatusRulesScript.apply_status(statuses, "burning", 4.0, 1.0)
	var ticked := StatusRulesScript.tick(statuses, 1.0)

	expect_equal(ticked["burning"]["stacks"], 2, "status stacks increase")
	expect_approx(ticked["burning"]["duration"], 2.0, "status duration ticks")
	expect_equal(ReactionRulesScript.reaction_for("lightning", "fire"), "overload", "reaction is order independent")
	expect_equal(ReactionRulesScript.reaction_for("ice", "fire"), "", "unknown reaction is rejected")
	expect_true(RuneRulesScript.insert("", "rune-fire")["accepted"], "empty rune slot accepts rune")
	expect_true(not RuneRulesScript.insert("rune-ice", "rune-fire")["accepted"], "occupied rune slot rejects rune")
	return failures

