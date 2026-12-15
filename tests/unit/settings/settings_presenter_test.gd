extends TestCase

const Presenter = preload("res://client/features/settings/settings_presenter.gd")

func run() -> Array[String]:
	var normalized := Presenter.normalize({"audio_volume": 2.0, "text_scale": 0.5, "high_contrast": true})
	expect_equal(normalized["audio_volume"], 1.0, "audio volume is clamped locally")
	expect_equal(normalized["effects_intensity"], 1.0, "missing effects use the default")
	expect_equal(normalized["text_scale"], 0.75, "text scale keeps the accessible lower bound")
	expect_true(normalized["high_contrast"], "boolean accessibility setting is preserved")
	expect_true(not normalized["reduced_motion"], "missing reduced-motion setting defaults off")
	expect_equal(Presenter.setting_label("text_scale"), "Text scale", "known settings have readable labels")
	expect_equal(Presenter.setting_label("missing"), "Unknown setting", "unknown settings have a safe label")
	expect_true(Presenter.format_summary({"audio_volume": 0.5, "text_scale": 1.25}).find("Audio 50%") >= 0, "summary exposes normalized local values")
	expect_true(Presenter.format_summary({"reduced_motion": true}).find("Reduced motion on") >= 0, "summary exposes motion preference")
	return failures
