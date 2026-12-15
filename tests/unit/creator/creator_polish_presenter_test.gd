extends TestCase

const Presenter = preload("res://client/features/creator/creator_polish_presenter.gd")

func run() -> Array[String]:
	var classes: Array[String] = ["fighter", "ranger", "mage"]
	var cosmetics: Array[String] = []
	for cosmetic in Presenter.DEFAULT_COSMETICS:
		cosmetics.append(str(cosmetic))
	expect_equal(Presenter.normalize_choice("unknown", classes, "fighter"), "fighter", "invalid class falls back to the first valid choice")
	expect_equal(Presenter.normalize_choice("red_cloak", cosmetics), "red_cloak", "valid cosmetic selection is preserved")
	expect_equal(Presenter.selection_states("ranger", classes)["ranger"], "selected", "selected class is explicit")
	expect_equal(Presenter.selection_states("ranger", classes)["mage"], "available", "other valid classes remain available")
	expect_equal(Presenter.focus_order(classes, cosmetics), ["display_name", "class:fighter", "class:ranger", "class:mage", "cosmetic:blue_hood", "cosmetic:red_cloak", "cosmetic:forest_guard", "confirm"], "focus order is deterministic")
	expect_equal(Presenter.validation_message("", "fighter", "blue_hood"), "Enter a name (1-16 characters).", "invalid name gets actionable copy")
	expect_equal(Presenter.validation_message("Rin", "fighter", "blue_hood"), "", "valid creator choices have no validation error")
	expect_true(Presenter.preview_text("Rin", "fighter", "blue_hood").find("appearance only") >= 0, "preview explains cosmetic and gameplay separation")
	expect_equal(Presenter.confirmation_text(false), "Complete required choices", "invalid profile gets clear confirmation state")
	return failures
