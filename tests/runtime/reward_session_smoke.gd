extends SceneTree

const Presenter = preload("res://client/features/progression/reward_session_presenter.gd")

func _init() -> void:
	var reward := Presenter.reward_text({"status": "victory", "xp_gained": 120, "loot": [{"id": "sword"}, {"id": "rune"}]})
	if not reward.contains("Victory") or not reward.contains("+120 XP") or not reward.contains("2 loot items"):
		push_error("reward session smoke did not render authoritative victory reward")
		quit(1)
		return
	if Presenter.session_text({"state": "defeat"}) != "Run ended — Defeat":
		push_error("reward session smoke did not render terminal defeat state")
		quit(1)
		return
	print("Reward and terminal session presentation accepted")
	quit(0)
