extends RefCounted
class_name ForestAssetRegistry

const PROP_ASSETS := {
	"ground": "res://assets/environment/ground_tile.svg",
	"tree": "res://assets/environment/tree.svg",
	"bush": "res://assets/environment/bush.svg",
	"rock": "res://assets/environment/rock.svg",
	"fence": "res://assets/environment/fence.svg",
	"shrine_portal": "res://assets/environment/shrine_portal.svg"
}

const VFX_ASSETS := {
	"attack.melee": "res://assets/effects/melee_arc.svg",
	"attack.projectile": "res://assets/effects/projectile.svg",
	"attack.area": "res://assets/effects/burst.svg"
}

static func path_for_prop(prop_id: String) -> String:
	return str(PROP_ASSETS.get(prop_id.to_lower(), ""))

static func path_for_vfx(slot_id: String) -> String:
	return str(VFX_ASSETS.get(slot_id.to_lower(), ""))

static func has_prop(prop_id: String) -> bool:
	var path := path_for_prop(prop_id)
	return not path.is_empty() and FileAccess.file_exists(path)

static func has_vfx(slot_id: String) -> bool:
	var path := path_for_vfx(slot_id)
	return not path.is_empty() and FileAccess.file_exists(path)
