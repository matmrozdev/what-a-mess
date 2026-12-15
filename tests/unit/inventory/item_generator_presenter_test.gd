extends TestCase

const Presenter = preload("res://client/features/inventory/item_generator_presenter.gd")

func run() -> Array[String]:
	var candidate := {
		"seed": 42,
		"family": "sword",
		"rarity": "rare",
		"condition": "pristine",
		"affixes": ["damage", "max_hp"],
		"stats": {"damage": 8}
	}
	var first := Presenter.generated_card(candidate)
	var second := Presenter.generated_card(candidate)
	expect_equal(first, second, "generated card is stable for the same item seed")
	expect_true(str(first["name"]).contains("Sword"), "generated card exposes readable item identity")
	expect_equal(first["appearance_seed"], 42, "card keeps the authoritative appearance seed")
	expect_equal(first["affixes"], ["damage", "max_hp"], "card exposes rolled affixes")

	var comparison := Presenter.compare(candidate, {"seed": 7, "family": "sword", "rarity": "common", "affixes": ["damage"], "stats": {"damage": 4}})
	expect_true(bool(comparison["has_comparison"]), "comparison marks an equipped item")
	expect_equal(comparison["deltas"]["damage"], 4.0, "comparison exposes stat delta")
	expect_true(Presenter.format_card(first).contains("Appearance:"), "card formatter includes appearance evidence")
	return failures
