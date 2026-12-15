extends TestCase

const Presenter = preload("res://client/features/character/equipment_screen_presenter.gd")

func run() -> Array[String]:
	var snapshot := Presenter.snapshot_from_message({
		"slots": {"weapon": {"id": "oak_sword", "name": "Oak Sword"}, "skill": {"id": "slash", "name": "Slash"}},
		"equip_feedback": "Equipped Oak Sword"
	})
	var text := Presenter.format_screen(snapshot)
	expect_true(text.contains("Weapon: Oak Sword") and text.contains("Skill: Slash"), "equipment paper doll shows authoritative equipped slots")
	expect_true(text.contains("Armor: Empty") and text.contains("Cosmetic: Empty"), "equipment paper doll shows empty slots")
	expect_true(text.contains("Feedback: Equipped Oak Sword"), "equipment screen shows explicit equip feedback")
	var inventory_snapshot := Presenter.snapshot_from_message({"items": [{"id": "staff", "name": "Ash Staff", "equipped": true}]})
	expect_true(Presenter.format_screen(inventory_snapshot).contains("Weapon: Ash Staff"), "equipment fallback reads equipped inventory item")
	return failures
