extends RefCounted
class_name ItemNameGenerator

const TYPE_LABELS := {
	"sword": "Sword",
	"staff": "Staff",
	"rune": "Rune",
	"relic": "Relic"
}
const MATERIAL_LABELS := {
	"ash": "Ash",
	"bronze": "Bronze",
	"jade": "Jade",
	"moonstone": "Moonstone",
	"ember": "Ember"
}
const CONDITION_LABELS := {
	"broken": "Broken",
	"worn": "Worn",
	"repaired": "Repaired",
	"pristine": "Pristine"
}
const RARITY_LABELS := {
	"common": "Common",
	"magic": "Magic",
	"rare": "Rare",
	"epic": "Epic",
	"legendary": "Legendary",
	"mythic": "Mythic"
}
const AFFIX_LABELS := {
	"damage": "Might",
	"attack_speed": "Haste",
	"max_hp": "Vitality",
	"movement_speed": "Swiftness"
}

static func generate(item: Dictionary) -> String:
	var tokens: Array[String] = []
	var rarity_id := str(item.get("rarity", "common")).to_lower()
	var condition_id := str(item.get("condition", "")).to_lower()
	var material_id := str(item.get("material_id", item.get("material", ""))).to_lower()
	var type_id := str(item.get("type_id", item.get("family", item.get("type", "item")))).to_lower()
	if RARITY_LABELS.has(rarity_id):
		tokens.append(RARITY_LABELS[rarity_id])
	if CONDITION_LABELS.has(condition_id):
		tokens.append(CONDITION_LABELS[condition_id])
	if MATERIAL_LABELS.has(material_id):
		tokens.append(MATERIAL_LABELS[material_id])
	tokens.append(TYPE_LABELS.get(type_id, "Item"))
	var affix_labels: Array[String] = []
	for affix in item.get("affixes", []):
		var affix_id := str(affix).to_lower()
		if AFFIX_LABELS.has(affix_id):
			affix_labels.append(AFFIX_LABELS[affix_id])
	if not affix_labels.is_empty():
		tokens.append("of " + ", ".join(affix_labels))
	return " ".join(tokens)
