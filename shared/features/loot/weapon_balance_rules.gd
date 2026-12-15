extends RefCounted
class_name WeaponBalanceRules

const RARITY_BASE_POWER := {
	"common": 1,
	"magic": 2,
	"rare": 4,
	"epic": 7,
	"legendary": 10
}

const SKILL_POWER := {
	"none": 0,
	"common": 2,
	"rare": 4
}

static func power_score(item: Dictionary) -> int:
	var rarity := str(item.get("rarity", "common")).to_lower()
	var score: int = int(RARITY_BASE_POWER.get(rarity, 0))
	score += int(item.get("affixes", []).size())
	score += int(SKILL_POWER.get(str(item.get("skill_rarity", "none")).to_lower(), 0))
	return score

static func is_weak_common(item: Dictionary) -> bool:
	return str(item.get("rarity", "")).to_lower() == "common" and power_score(item) <= 3

static func is_exceptional_rare(item: Dictionary) -> bool:
	return str(item.get("rarity", "")).to_lower() == "rare" and power_score(item) >= 8
