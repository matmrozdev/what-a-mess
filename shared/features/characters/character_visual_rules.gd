extends RefCounted
class_name CharacterVisualRules

const RIG_PARTS := ["body", "head", "left_arm", "right_arm", "left_leg", "right_leg"]
const ANIMATIONS := ["idle", "walk", "attack", "hurt", "downed", "dead"]
const SPECIES := ["fox", "boar", "deer", "badger"]
const FUR_PALETTES := {
	"fox": ["#d97927", "#fff0cf", "#6e3d25"],
	"boar": ["#9b4935", "#f2c39d", "#4e2a24"],
	"deer": ["#b56b35", "#ffe1b0", "#6b3b25"],
	"badger": ["#4a4648", "#eee1c8", "#29272a"]
}

static func is_valid_rig(parts: Array) -> bool:
	for part in RIG_PARTS:
		if part not in parts:
			return false
	return true

static func is_valid_animation(animation_name: String) -> bool:
	return animation_name in ANIMATIONS

static func is_valid_species(species_id: String) -> bool:
	return species_id in SPECIES

static func fur_palette(species_id: String) -> Array:
	return FUR_PALETTES.get(species_id, FUR_PALETTES["fox"]).duplicate()

static func camera_height_for_arena(arena_size: float) -> float:
	return clampf(arena_size * 0.36, 14.0, 24.0)
