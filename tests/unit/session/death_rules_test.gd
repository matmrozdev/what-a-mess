extends TestCase

const DeathRulesScript = preload("res://shared/features/session/death_rules.gd")

func run() -> Array[String]:
	expect_true(DeathRulesScript.should_enter_spectator(0.0, 20.0), "downed state expires")
	expect_true(not DeathRulesScript.should_enter_spectator(0.0, 19.9), "downed state is active before timeout")
	return failures

