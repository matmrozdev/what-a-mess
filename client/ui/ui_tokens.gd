extends RefCounted
class_name UiTokens

const FOREST_DEEP := Color("173C35")
const FOREST_MID := Color("2F6B4F")
const FOREST_LIGHT := Color("8FBF72")
const SUN_GOLD := Color("F2C14E")
const EMBER := Color("E76F51")
const SKY := Color("56B4D3")
const INK := Color("17252A")
const PAPER := Color("F4F1DE")
const MUTED := Color("A9B7B0")
const SHADOW := Color("0B1718")

const SPACING := {
	"xs": 4,
	"sm": 8,
	"md": 12,
	"lg": 16,
	"xl": 24
}

const FONT_SIZE := {
	"supporting": 12,
	"primary": 16,
	"heading": 18,
	"critical": 20
}

const PANEL := {
	"corner_radius": 8,
	"border_width": 1,
	"border_color": FOREST_DEEP,
	"background_color": Color(0.043, 0.090, 0.094, 0.90),
	"content_color": PAPER
}

const RARITY := {
	"common": MUTED,
	"uncommon": FOREST_LIGHT,
	"rare": SKY,
	"epic": Color("B58CFF"),
	"legendary": SUN_GOLD,
	"mythic": EMBER
}

static func color_for_rarity(rarity_id: String) -> Color:
	return RARITY.get(rarity_id.to_lower(), MUTED)

static func spacing(size_id: String) -> int:
	return int(SPACING.get(size_id.to_lower(), SPACING["md"]))

static func font_size(role: String) -> int:
	return int(FONT_SIZE.get(role.to_lower(), FONT_SIZE["primary"]))
