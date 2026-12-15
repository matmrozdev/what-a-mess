extends RefCounted
class_name WeaponRules

const FAMILY_SWORD := "sword"
const FAMILY_STAFF := "staff"
const SKILLS_BY_FAMILY := {
	FAMILY_SWORD: ["slash", "spin", "thrust", "cleave", "volley"],
	FAMILY_STAFF: ["fire_bolt", "ice_bolt", "nova", "arcane_burst"]
}

static func is_supported_family(family: String) -> bool:
	return SKILLS_BY_FAMILY.has(family)

static func is_supported_skill(skill_id: String) -> bool:
	for skills in SKILLS_BY_FAMILY.values():
		if skill_id in skills:
			return true
	return false

static func is_skill_compatible(family: String, skill_id: String) -> bool:
	return is_supported_family(family) and skill_id in SKILLS_BY_FAMILY[family]

static func default_skill(family: String) -> String:
	if not is_supported_family(family):
		return ""
	return SKILLS_BY_FAMILY[family][0]

static func basic_damage(family: String, stats: Dictionary) -> float:
	var base_damage := 0.0
	match family:
		FAMILY_SWORD:
			base_damage = 10.0 + float(stats.get("strength", 0.0)) * 1.5
		FAMILY_STAFF:
			base_damage = 8.0 + float(stats.get("intelligence", 0.0)) * 1.75
		_:
			base_damage = 0.0
	return base_damage * (1.0 + float(stats.get("damage_percent", 0.0)) / 100.0)

static func basic_cooldown(family: String) -> float:
	match family:
		FAMILY_SWORD:
			return 0.8
		FAMILY_STAFF:
			return 1.0
		_:
			return 999.0

static func basic_range(family: String) -> float:
	match family:
		FAMILY_SWORD:
			return 2.5
		FAMILY_STAFF:
			return 8.0
		_:
			return 0.0
