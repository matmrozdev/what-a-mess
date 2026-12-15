extends RefCounted
class_name CombatAssetRegistry

const WEAPON_ASSETS := {
	"sword": "res://assets/weapons/sword.svg",
	"staff": "res://assets/weapons/staff.svg"
}
const SKILL_ASSETS := {
	"slash": "res://assets/effects/melee_arc.svg",
	"cleave": "res://assets/effects/melee_arc.svg",
	"spin": "res://assets/effects/melee_arc.svg",
	"thrust": "res://assets/effects/melee_arc.svg",
	"volley": "res://assets/effects/projectile.svg",
	"fire_bolt": "res://assets/effects/projectile.svg",
	"ice_bolt": "res://assets/effects/projectile.svg",
	"nova": "res://assets/effects/burst.svg",
	"arcane_burst": "res://assets/effects/burst.svg"
}

static func weapon_path(family: String) -> String:
	return str(WEAPON_ASSETS.get(family, ""))

static func skill_path(skill_id: String) -> String:
	return str(SKILL_ASSETS.get(skill_id, ""))

static func has_asset(path: String) -> bool:
	# Source SVGs are valid runtime inputs even before the editor creates .import metadata.
	return not path.is_empty() and (ResourceLoader.exists(path) or FileAccess.file_exists(path))
