extends RefCounted
class_name RarityPresenter

const UiTokensScript = preload("res://client/ui/ui_tokens.gd")

const CUES := {
	"common": {"symbol": "C", "frame": "plain", "material": "matte"},
	"uncommon": {"symbol": "U", "frame": "leaf", "material": "woodland"},
	"rare": {"symbol": "R", "frame": "inlaid", "material": "steel"},
	"epic": {"symbol": "E", "frame": "ornate", "material": "amethyst"},
	"legendary": {"symbol": "L", "frame": "gilded", "material": "gold"},
	"mythic": {"symbol": "M", "frame": "ember", "material": "emberglass"}
}

static func describe(rarity_id: String) -> Dictionary:
	var normalized := rarity_id.strip_edges().to_lower()
	if not CUES.has(normalized):
		normalized = "common"
	var cue: Dictionary = CUES[normalized]
	var color: Color = UiTokensScript.color_for_rarity(normalized)
	return {
		"rarity_id": normalized,
		"label": normalized.capitalize(),
		"color": color,
		"color_hex": color.to_html(false),
		"symbol": str(cue["symbol"]),
		"frame": str(cue["frame"]),
		"material": str(cue["material"]),
		"is_fallback": rarity_id.strip_edges().to_lower() not in CUES
	}
