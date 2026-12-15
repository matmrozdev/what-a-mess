extends TestCase

const RevivePromptPresenterScript = preload("res://client/features/session/revive_prompt_presenter.gd")

func run() -> Array[String]:
	expect_true(RevivePromptPresenterScript.prompt("alive", 1, 1).contains("R revive teammate"), "teammate prompt exposes the revive key")
	expect_true(RevivePromptPresenterScript.prompt("alive", 0, 1).contains("no revive tokens"), "exhausted tokens are explained")
	expect_true(RevivePromptPresenterScript.prompt("downed", 1, 0).contains("solo revive"), "downed player sees solo revive feedback")
	expect_true(RevivePromptPresenterScript.prompt("downed", 0, 0).contains("no revive tokens"), "downed player sees exhausted-token feedback")
	return failures
