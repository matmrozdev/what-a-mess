extends SceneTree

const Presenter = preload("res://client/features/character/player_inspect_presenter.gd")

func _init() -> void:
	var snapshot := Presenter.snapshot_from_message({"display_name": "Rin", "class_id": "fighter", "level": 3, "weapon_id": "iron_sword", "skill_id": "cleave", "stale": true})
	var text := Presenter.format_inspect(snapshot)
	if not text.contains("Rin · Fighter") or not text.contains("Weapon: iron_sword") or not text.contains("Snapshot stale"):
		push_error("player inspect smoke did not render identity, loadout, and stale cue")
		quit(1)
		return
	print("Read-only player inspect presentation accepted")
	quit(0)
