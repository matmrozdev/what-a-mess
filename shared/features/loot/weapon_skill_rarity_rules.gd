extends RefCounted
class_name WeaponSkillRarityRules

const WeaponRulesScript = preload("res://shared/features/combat/weapon_rules.gd")

const SKILL_NONE := "none"
const SKILL_COMMON := "common"
const SKILL_RARE := "rare"

const SKILL_RARITY_BY_WEAPON_RARITY := {
	"common": SKILL_NONE,
	"magic": SKILL_COMMON,
	"rare": SKILL_RARE,
	"epic": SKILL_RARE,
	"legendary": SKILL_RARE
}

static func grant_rarity_for(weapon_rarity: String) -> String:
	return str(SKILL_RARITY_BY_WEAPON_RARITY.get(weapon_rarity.to_lower(), SKILL_NONE))

static func roll_skill(seed_value: int, family: String, weapon_rarity: String, skills_by_family: Dictionary) -> Dictionary:
	var skill_rarity := grant_rarity_for(weapon_rarity)
	var skills: Array = skills_by_family.get(family, [])
	if skill_rarity == SKILL_NONE or skills.is_empty():
		return {"skill_id": "", "skill_rarity": SKILL_NONE}
	var skill_index := DeterministicRng.roll_int(seed_value, 0, 0, skills.size() - 1)
	return {"skill_id": str(skills[skill_index]), "skill_rarity": skill_rarity}

static func is_valid_generated_skill(item: Dictionary) -> bool:
	var skill_id := str(item.get("basic_skill", ""))
	var skill_rarity := str(item.get("skill_rarity", SKILL_NONE)).to_lower()
	if skill_id.is_empty():
		return skill_rarity == SKILL_NONE
	if skill_rarity not in [SKILL_COMMON, SKILL_RARE] or not WeaponRulesScript.is_skill_compatible(str(item.get("family", "")), skill_id):
		return false
	return not item.has("rarity") or grant_rarity_for(str(item.get("rarity", ""))) == skill_rarity

static func can_equip_skill(item: Dictionary, skill_id: String) -> bool:
	if str(item.get("basic_skill", "")).is_empty() and item.has("skill_rarity"):
		return false
	return WeaponRulesScript.is_skill_compatible(str(item.get("family", "")), skill_id)
