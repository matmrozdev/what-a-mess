extends RefCounted
class_name EnemyAssetRegistry

const FAMILY_ASSETS := {
	"mushroom": "res://assets/enemies/mushroom.svg",
	"wolf": "res://assets/enemies/wolf.svg",
	"goblin": "res://assets/enemies/goblin.svg",
	"slime": "res://assets/enemies/slime.svg"
}

static func path_for(family: String, _variant := "normal") -> String:
	return str(FAMILY_ASSETS.get(family, ""))

static func has_asset(family: String, variant := "normal") -> bool:
	return not path_for(family, variant).is_empty() and FileAccess.file_exists(path_for(family, variant))
