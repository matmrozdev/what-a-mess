extends SceneTree

const Presenter = preload("res://client/features/character/equipment_screen_presenter.gd")

func _init() -> void:
	var snapshot := Presenter.snapshot_from_message({"items": [{"id": "iron_sword", "name": "Iron Sword", "equipped": true}], "equip_feedback": "Equipped"})
	var text := Presenter.format_screen(snapshot)
	if not text.contains("Weapon: Iron Sword") or not text.contains("Armor: Empty") or not text.contains("Feedback: Equipped"):
		push_error("equipment screen smoke did not render slots and equip feedback")
		quit(1)
		return
	print("Paper-doll equipment presentation accepted")
	quit(0)
