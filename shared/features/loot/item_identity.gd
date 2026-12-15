extends RefCounted
class_name ItemIdentity

const SUPPORTED_TYPES := ["sword", "staff", "rune", "relic"]
const SUPPORTED_RARITIES := ["common", "magic", "rare", "epic", "legendary", "mythic"]
const MATERIALS := ["ash", "bronze", "jade", "moonstone", "ember"]
const SILHOUETTES := ["compact", "balanced", "long", "ornate"]

static func presentation_metadata(item: Dictionary) -> Dictionary:
	var seed_value := int(item.get("seed", 0))
	var type_id := str(item.get("family", item.get("type", "unknown")))
	var rarity_id := str(item.get("rarity", "common")).to_lower()
	var affixes: Array = item.get("affixes", [])
	var normalized_affixes: Array[String] = []
	for affix in affixes:
		normalized_affixes.append(str(affix))
	return {
		"presentation_id": "%s-%s-%d" % [type_id, rarity_id, seed_value],
		"type_id": type_id,
		"rarity_id": rarity_id,
		"affix_ids": normalized_affixes,
		"appearance_seed": seed_value,
		"material_id": MATERIALS[_index(seed_value, 11, MATERIALS.size())],
		"silhouette_id": SILHOUETTES[_index(seed_value, 17, SILHOUETTES.size())],
		"is_supported": type_id in SUPPORTED_TYPES and rarity_id in SUPPORTED_RARITIES
	}

static func _index(seed_value: int, salt: int, size: int) -> int:
	if size <= 0:
		return 0
	var mixed := absi(seed_value * 31 + salt * 17)
	return mixed % size
