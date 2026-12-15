extends RefCounted
class_name WeaponQualityPresenter

const CONDITION_LABELS := {
	"pristine": "Pristine",
	"worn": "Worn",
	"damaged": "Damaged",
	"broken": "Broken",
	"repaired": "Repaired"
}

static func describe(item: Dictionary) -> Dictionary:
	var condition_id := str(item.get("condition", "")).to_lower()
	var condition_label := str(CONDITION_LABELS.get(condition_id, "Unknown condition"))
	var skill_id := str(item.get("basic_skill", ""))
	var skill_rarity := str(item.get("skill_rarity", "none")).to_lower()
	var has_skill := not skill_id.is_empty() and skill_rarity != "none"
	var warning := ""
	if condition_id == "broken":
		warning = "Broken: cannot equip"
	elif not has_skill:
		warning = "No skill: basic attacks only"
	return {
		"condition_id": condition_id,
		"condition_label": condition_label,
		"skill_id": skill_id,
		"skill_rarity": skill_rarity,
		"skill_label": skill_id if has_skill else "No skill",
		"has_skill": has_skill,
		"warning": warning,
		"is_equip_blocked": condition_id == "broken"
	}
