extends SceneTree

const RevivePromptPresenterScript = preload("res://client/features/session/revive_prompt_presenter.gd")

func _init() -> void:
	var prompt := RevivePromptPresenterScript.prompt("alive", 0, 1)
	if not prompt.contains("no revive tokens"):
		push_error("revive prompt smoke did not explain exhausted tokens")
		quit(1)
		return
	print("Revive interaction prompts accepted")
	quit(0)
