extends RefCounted
class_name SettingsPresenter

const DEFAULTS := {
	"audio_volume": 0.8,
	"effects_intensity": 1.0,
	"text_scale": 1.0,
	"high_contrast": false,
	"reduced_motion": false
}

static func normalize(raw: Dictionary) -> Dictionary:
	return {
		"audio_volume": clampf(float(raw.get("audio_volume", DEFAULTS["audio_volume"])), 0.0, 1.0),
		"effects_intensity": clampf(float(raw.get("effects_intensity", DEFAULTS["effects_intensity"])), 0.0, 1.0),
		"text_scale": clampf(float(raw.get("text_scale", DEFAULTS["text_scale"])), 0.75, 1.5),
		"high_contrast": bool(raw.get("high_contrast", DEFAULTS["high_contrast"])),
		"reduced_motion": bool(raw.get("reduced_motion", DEFAULTS["reduced_motion"]))
	}

static func format_summary(settings: Dictionary) -> String:
	var normalized := normalize(settings)
	return "Audio %d%% · Effects %d%% · Text %d%% · %s · %s" % [
		roundi(normalized["audio_volume"] * 100.0),
		roundi(normalized["effects_intensity"] * 100.0),
		roundi(normalized["text_scale"] * 100.0),
		"High contrast on" if normalized["high_contrast"] else "High contrast off",
		"Reduced motion on" if normalized["reduced_motion"] else "Reduced motion off"
	]

static func setting_label(setting_id: String) -> String:
	return {
		"audio_volume": "Audio volume",
		"effects_intensity": "Effects intensity",
		"text_scale": "Text scale",
		"high_contrast": "High contrast",
		"reduced_motion": "Reduced motion"
	}.get(setting_id, "Unknown setting")
