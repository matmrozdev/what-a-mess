extends RefCounted
class_name WeaponGenerator

const WeaponSkillRarityRulesScript = preload("res://shared/features/loot/weapon_skill_rarity_rules.gd")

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
	var skill_roll := WeaponSkillRarityRulesScript.roll_skill(seed_value, family, rarity, COMPATIBLE_SKILLS)
	var skill: String = str(skill_roll["skill_id"])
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
		"skill_rarity": str(skill_roll["skill_rarity"]),
		"affixes": affixes,
		"name": _name_for(family, skill)
	}

static func _name_for(family: String, skill: String) -> String:
	var family_name: String = FAMILY_NAMES.get(family, "Przedmiot")
	var skill_names := {
		"slash": "Slashes",
		"spin": "Spins",
		"thrust": "Thrusts",
		"fire_bolt": "Fire",
		"ice_bolt": "Ice",
		"nova": "Nova"
	}
	return "%s %s" % [family_name, skill_names.get(skill, "Mocy")]
