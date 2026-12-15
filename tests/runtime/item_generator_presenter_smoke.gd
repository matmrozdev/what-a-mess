extends SceneTree

const Presenter = preload("res://client/features/inventory/item_generator_presenter.gd")

func _init() -> void:
	var card := Presenter.generated_card({"seed": 9, "family": "staff", "rarity": "epic", "affixes": ["attack_speed"]})
	var comparison := Presenter.compare({"seed": 9, "family": "staff", "rarity": "epic", "affixes": ["attack_speed"]}, {"seed": 2, "family": "staff", "rarity": "common"})
	if str(card.get("name", "")).is_empty() or not comparison.has("deltas") or not Presenter.format_card(card).contains("Rarity:"):
		push_error("item generator presenter smoke did not expose generated identity and comparison")
		quit(1)
		return
	print("Item generator presentation accepted")
	quit(0)
