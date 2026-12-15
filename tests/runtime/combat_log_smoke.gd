extends SceneTree

const Presenter = preload("res://client/features/combat/combat_log_presenter.gd")

func _init() -> void:
	var entries: Array = []
	entries = Presenter.append(entries, {"type": "attack_result", "accepted": true, "damage": 18, "critical": true})
	entries = Presenter.append(entries, {"type": "enemy_despawn", "reason": "defeated"})
	var text := Presenter.format_log(entries)
	if not text.contains("-18 damage") or not text.contains("Enemy defeated"):
		push_error("combat log smoke did not preserve authoritative attack and defeat events")
		quit(1)
		return
	print("Bounded combat log presentation accepted")
	quit(0)
