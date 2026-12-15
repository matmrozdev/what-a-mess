extends TestCase

const Tokens = preload("res://client/ui/ui_tokens.gd")

func run() -> Array[String]:
	expect_equal(Tokens.spacing("sm"), 8, "UI spacing exposes the shared small token")
	expect_equal(Tokens.spacing("unknown"), 12, "unknown spacing falls back to the medium token")
	expect_equal(Tokens.font_size("critical"), 20, "critical text uses the visual-direction size")
	expect_equal(Tokens.font_size("unknown"), 16, "unknown text role falls back to primary size")
	expect_equal(Tokens.color_for_rarity("legendary"), Tokens.SUN_GOLD, "legendary rarity uses the shared gold token")
	expect_equal(Tokens.color_for_rarity("missing"), Tokens.MUTED, "unknown rarity uses a readable muted fallback")
	expect_equal(Tokens.PANEL["corner_radius"], 8, "panel geometry is shared")
	expect_true(Tokens.PANEL["background_color"].a > 0.0, "panel background remains visible over the forest")
	return failures
