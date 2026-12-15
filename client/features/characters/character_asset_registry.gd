extends RefCounted
class_name CharacterAssetRegistry

const SPECIES_ASSETS := {
	"fox": "res://assets/characters/fox.svg",
	"boar": "res://assets/characters/boar.svg",
	"deer": "res://assets/characters/deer.svg",
	"badger": "res://assets/characters/badger.svg"
}

const SHARED_VISUAL_SCALE := 1.0

static func path_for(species_id: String) -> String:
	return str(SPECIES_ASSETS.get(species_id.to_lower(), ""))

static func has_asset(species_id: String) -> bool:
	var path := path_for(species_id)
	return not path.is_empty() and FileAccess.file_exists(path)

static func scale_for(_species_id: String) -> float:
	return SHARED_VISUAL_SCALE
