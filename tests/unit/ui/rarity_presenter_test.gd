extends TestCase

const PresenterScript = preload("res://client/ui/rarity_presenter.gd")

func run() -> Array[String]:
	var common := PresenterScript.describe("common")
	var rare := PresenterScript.describe("rare")
	var mythic := PresenterScript.describe("mythic")
	var fallback := PresenterScript.describe("unknown")

	expect_equal(common["symbol"], "C", "common has a text rarity symbol")
	expect_equal(common["frame"], "plain", "common has a distinct baseline frame")
	expect_equal(rare["color_hex"], "56b4d3", "rare uses the shared semantic color")
	expect_equal(rare["material"], "steel", "rare has a material cue beyond color")
	expect_equal(mythic["symbol"], "M", "mythic has a text rarity symbol")
	expect_equal(mythic["frame"], "ember", "mythic has a distinct frame cue")
	expect_true(not bool(rare["is_fallback"]), "supported rarity is not marked fallback")
	expect_equal(fallback["rarity_id"], "common", "unknown rarity uses safe common fallback")
	expect_true(bool(fallback["is_fallback"]), "unknown rarity is explicitly marked fallback")
	return failures
