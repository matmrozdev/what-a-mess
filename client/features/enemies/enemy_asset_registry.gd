extends RefCounted
class_name EnemyAssetRegistry

const FAMILY_ASSETS := {
	"mushroom": "res://assets/enemies/mushroom.svg",
	"wolf": "res://assets/enemies/wolf.svg",
	"goblin": "res://assets/enemies/goblin.svg",
	"slime": "res://assets/enemies/slime.svg"
}
const VARIANT_SCALES := {
	"normal": Vector3.ONE,
	"elite": Vector3(1.12, 1.18, 1.12),
	"boss": Vector3(1.65, 1.8, 1.65),
	"giant": Vector3(1.45, 1.6, 1.45),
	"jumping": Vector3(0.9, 1.15, 0.9),
	"archer": Vector3(0.85, 1.0, 0.85)
}

static func path_for(family: String, _variant := "normal") -> String:
	return str(FAMILY_ASSETS.get(family, ""))

static func has_asset(family: String, variant := "normal") -> bool:
	return not path_for(family, variant).is_empty() and FileAccess.file_exists(path_for(family, variant))

static func scale_for(variant: String) -> Vector3:
	return VARIANT_SCALES.get(variant.to_lower(), VARIANT_SCALES["normal"])

static func variant_label(family: String, variant: String) -> String:
	return "%s · %s" % [family.capitalize(), variant.capitalize()]
