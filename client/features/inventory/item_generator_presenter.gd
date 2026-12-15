extends RefCounted
class_name ItemGeneratorPresenter

const IdentityScript = preload("res://shared/features/loot/item_identity.gd")
const NameScript = preload("res://shared/features/loot/item_name_generator.gd")
const AppearanceScript = preload("res://client/features/inventory/item_appearance_presenter.gd")
const RarityScript = preload("res://client/ui/rarity_presenter.gd")

static func generated_card(item: Dictionary) -> Dictionary:
	var metadata: Dictionary = IdentityScript.presentation_metadata(item)
	var named_item: Dictionary = item.duplicate(true)
	var generated_name := NameScript.generate(named_item)
	if str(named_item.get("name", "")).is_empty():
		named_item["name"] = generated_name
	var appearance: Dictionary = AppearanceScript.appearance_for(metadata)
	var rarity: Dictionary = RarityScript.describe(str(metadata.get("rarity_id", "common")))
	var affixes: Array[String] = _affix_labels(named_item.get("affixes", metadata.get("affix_ids", [])))
	return {
		"presentation_id": str(metadata.get("presentation_id", "unknown-item")),
		"name": str(named_item.get("name", generated_name)),
		"type_id": str(metadata.get("type_id", "item")),
		"rarity_id": str(metadata.get("rarity_id", "common")),
		"rarity": rarity,
		"affixes": affixes,
		"appearance": appearance,
		"appearance_seed": int(metadata.get("appearance_seed", 0)),
		"is_supported": bool(metadata.get("is_supported", false))
	}

static func compare(candidate: Dictionary, equipped: Dictionary) -> Dictionary:
	var candidate_card := generated_card(candidate)
	var equipped_card := generated_card(equipped)
	var candidate_stats: Dictionary = _numeric_stats(candidate)
	var equipped_stats: Dictionary = _numeric_stats(equipped)
	var deltas: Dictionary = {}
	var stat_names: Array[String] = ["damage", "attack_speed", "max_hp", "movement_speed"]
	for stat_name in stat_names:
		if candidate_stats.has(stat_name) or equipped_stats.has(stat_name):
			deltas[stat_name] = float(candidate_stats.get(stat_name, 0.0)) - float(equipped_stats.get(stat_name, 0.0))
	return {
		"candidate": candidate_card,
		"equipped": equipped_card,
		"deltas": deltas,
		"has_comparison": not equipped.is_empty()
	}

static func format_card(card: Dictionary) -> String:
	var lines: Array[String] = [str(card.get("name", "Item"))]
	lines.append("Rarity: %s" % str(card.get("rarity_id", "common")).capitalize())
	lines.append("Appearance: %s / %s / seed %d" % [
		str(card.get("appearance", {}).get("material_id", "fallback")),
		str(card.get("appearance", {}).get("silhouette_id", "base")),
		int(card.get("appearance_seed", 0))
	])
	var affixes: Array = card.get("affixes", [])
	if not affixes.is_empty():
		lines.append("Affixes: " + ", ".join(affixes))
	return "\n".join(lines)

static func _affix_labels(value: Variant) -> Array[String]:
	var labels: Array[String] = []
	if not value is Array:
		return labels
	for affix in value:
		if affix is Dictionary:
			labels.append(str(affix.get("name", affix.get("id", "Affix"))))
		else:
			labels.append(str(affix))
	return labels

static func _numeric_stats(item: Dictionary) -> Dictionary:
	var result: Dictionary = {}
	var raw_stats: Variant = item.get("stats", {})
	if raw_stats is Dictionary:
		for key in raw_stats.keys():
			if raw_stats[key] is int or raw_stats[key] is float:
				result[str(key)] = float(raw_stats[key])
	var affixes: Variant = item.get("affixes", [])
	if affixes is Array:
		for affix in affixes:
			var id := str(affix.get("id", affix)) if affix is Dictionary else str(affix)
			if id in ["damage", "attack_speed", "max_hp", "movement_speed"]:
				result[id] = float(result.get(id, 0.0)) + 1.0
	return result
