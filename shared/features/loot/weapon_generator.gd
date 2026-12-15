extends RefCounted
class_name WeaponGenerator

const RARITY_AFFIX_COUNT := {
	"common": 1,
	"magic": 2,
	"rare": 3,
	"epic": 4,
	"legendary": 5
}

const COMPATIBLE_SKILLS := {
	"sword": ["slash", "spin", "thrust"],
	"staff": ["fire_bolt", "ice_bolt", "nova"]
}

const FAMILY_NAMES := {
	"sword": "Miecz",
	"staff": "Kostur"
}

const AFFIX_POOL := ["damage", "attack_speed", "max_hp", "movement_speed"]

static func generate(seed_value: int, family: String, rarity: String) -> Dictionary:
	if not COMPATIBLE_SKILLS.has(family):
		return {}
	var skill_index := DeterministicRng.roll_int(seed_value, 0, 0, COMPATIBLE_SKILLS[family].size() - 1)
	var skill: String = COMPATIBLE_SKILLS[family][skill_index]
	var affix_count: int = RARITY_AFFIX_COUNT.get(rarity, 0)
	var affixes: Array[String] = []
	for index in affix_count:
		var affix_index := DeterministicRng.roll_int(seed_value, index + 1, 0, AFFIX_POOL.size() - 1)
		affixes.append(AFFIX_POOL[affix_index])
	return {
		"id": "%s-%s" % [family, seed_value],
		"seed": seed_value,
		"family": family,
		"rarity": rarity,
		"basic_skill": skill,
		"affixes": affixes,
		"name": _name_for(family, skill)
	}

static func _name_for(family: String, skill: String) -> String:
	var family_name: String = FAMILY_NAMES.get(family, "Przedmiot")
	var skill_names := {
		"slash": "Cięcia",
		"spin": "Wiru",
		"thrust": "Pchnięcia",
		"fire_bolt": "Pożogi",
		"ice_bolt": "Lodu",
		"nova": "Novy"
	}
	return "%s %s" % [family_name, skill_names.get(skill, "Mocy")]

