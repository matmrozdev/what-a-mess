extends RefCounted
class_name ItemAppearancePresenter

const RARITY_COLORS := {
	"common": "A9B7B0",
	"magic": "56B4D3",
	"rare": "5B8CFF",
	"epic": "B58CFF",
	"legendary": "F2C14E",
	"mythic": "E76F51"
}
const SILHOUETTE_FALLBACK := "base"

static func appearance_for(metadata: Dictionary) -> Dictionary:
	var rarity_id := str(metadata.get("rarity_id", "common")).to_lower()
	var type_id := str(metadata.get("type_id", "item")).to_lower()
	var seed_value := int(metadata.get("appearance_seed", 0))
	var supported := bool(metadata.get("is_supported", false))
	return {
		"color_hex": RARITY_COLORS.get(rarity_id, RARITY_COLORS["common"]),
		"silhouette_id": str(metadata.get("silhouette_id", SILHOUETTE_FALLBACK)) if supported else SILHOUETTE_FALLBACK,
		"material_id": str(metadata.get("material_id", "fallback")) if supported else "fallback",
		"wear_level": absi(seed_value * 13) % 4 if supported else 0,
		"ornament_id": "%s-%d" % [type_id, absi(seed_value * 7) % 3] if supported else "fallback",
		"is_fallback": not supported
	}
