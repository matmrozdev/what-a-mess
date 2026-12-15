extends RefCounted
class_name AccessibilityPresenter

const UiTokensScript = preload("res://client/ui/ui_tokens.gd")

const MIN_TEXT_SIZE := 12
const MAX_TEXT_SCALE := 1.5

const STATE_CUES := {
	"damage": {"label": "Damage", "symbol": "!", "pattern": "solid"},
	"danger": {"label": "Danger", "symbol": "!", "pattern": "pulse"},
	"downed": {"label": "Downed", "symbol": "+", "pattern": "stripe"},
	"reward": {"label": "Reward", "symbol": "+", "pattern": "spark"},
	"effect": {"label": "Effect", "symbol": "*", "pattern": "ring"},
	"unavailable": {"label": "Unavailable", "symbol": "-", "pattern": "dashed"}
}

const RARITY_CUES := {
	"common": "C",
	"uncommon": "U",
	"rare": "R",
	"epic": "E",
	"legendary": "L",
	"mythic": "M"
}

static func state_cue(state_id: String) -> Dictionary:
	var normalized := state_id.to_lower()
	return STATE_CUES.get(normalized, {"label": "State", "symbol": "?", "pattern": "outline"}).duplicate(true)

static func rarity_cue(rarity_id: String) -> Dictionary:
	var normalized := rarity_id.to_lower()
	return {
		"label": normalized.capitalize() if not normalized.is_empty() else "Unknown rarity",
		"symbol": RARITY_CUES.get(normalized, "?")
	}

static func scaled_text_size(role: String, scale: float) -> int:
	var safe_scale := clampf(scale, 0.75, MAX_TEXT_SCALE)
	return maxi(MIN_TEXT_SIZE, roundi(float(UiTokensScript.font_size(role)) * safe_scale))

static func contrast_ratio(foreground: Color, background: Color) -> float:
	var first := _relative_luminance(foreground)
	var second := _relative_luminance(background)
	var lighter := maxf(first, second)
	var darker := minf(first, second)
	return (lighter + 0.05) / (darker + 0.05)

static func meets_text_contrast(foreground: Color, background: Color, large_text := false) -> bool:
	return contrast_ratio(foreground, background) >= (3.0 if large_text else 4.5)

static func _relative_luminance(color: Color) -> float:
	var red := _linear_channel(color.r)
	var green := _linear_channel(color.g)
	var blue := _linear_channel(color.b)
	return 0.2126 * red + 0.7152 * green + 0.0722 * blue

static func _linear_channel(channel: float) -> float:
	return channel / 12.92 if channel <= 0.04045 else pow((channel + 0.055) / 1.055, 2.4)
