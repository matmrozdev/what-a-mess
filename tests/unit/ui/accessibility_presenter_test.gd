extends TestCase

const Presenter = preload("res://client/ui/accessibility_presenter.gd")
const Tokens = preload("res://client/ui/ui_tokens.gd")

func run() -> Array[String]:
	var downed := Presenter.state_cue("downed")
	expect_equal(downed["label"], "Downed", "downed state has a readable label")
	expect_equal(downed["pattern"], "stripe", "downed state has a non-color visual cue")
	expect_equal(Presenter.state_cue("unknown")["symbol"], "?", "unknown state has a safe fallback symbol")
	expect_equal(Presenter.rarity_cue("legendary")["symbol"], "L", "rarity has a text symbol in addition to color")
	expect_equal(Presenter.rarity_cue("missing")["label"], "Missing", "unknown rarity remains explicitly labeled")
	expect_equal(Presenter.scaled_text_size("supporting", 0.5), 12, "text scaling never drops below the readable minimum")
	expect_equal(Presenter.scaled_text_size("primary", 1.5), 24, "text scaling supports enlarged desktop text")
	expect_true(Presenter.meets_text_contrast(Tokens.PAPER, Tokens.SHADOW), "paper text on shadow meets normal text contrast")
	expect_true(not Presenter.meets_text_contrast(Color("303A36"), Tokens.SHADOW), "low-contrast text is rejected for normal copy")
	return failures
