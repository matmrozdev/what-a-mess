extends RefCounted
class_name WeaponConditionRules

const CONDITION_PRISTINE := "pristine"
const CONDITION_WORN := "worn"
const CONDITION_DAMAGED := "damaged"
const CONDITION_BROKEN := "broken"
const CONDITION_REPAIRED := "repaired"

const MAX_DURABILITY := 100
const WORN_THRESHOLD := 75
const DAMAGED_THRESHOLD := 25

static func condition_for(durability: int, was_repaired := false) -> String:
	var clamped := clampi(durability, 0, MAX_DURABILITY)
	if clamped <= 0:
		return CONDITION_BROKEN
	if clamped < DAMAGED_THRESHOLD:
		return CONDITION_DAMAGED
	if clamped < WORN_THRESHOLD:
		return CONDITION_REPAIRED if was_repaired else CONDITION_WORN
	return CONDITION_REPAIRED if was_repaired else CONDITION_PRISTINE

static func can_equip(condition_id: String) -> bool:
	return condition_id.to_lower() != CONDITION_BROKEN

static func repair(durability: int) -> Dictionary:
	var repaired := clampi(durability, 0, MAX_DURABILITY)
	return {"durability": repaired, "condition": condition_for(repaired, true)}

static func validate(condition_id: String, durability: int) -> bool:
	var normalized := condition_id.to_lower()
	return normalized in [CONDITION_PRISTINE, CONDITION_WORN, CONDITION_DAMAGED, CONDITION_BROKEN, CONDITION_REPAIRED] \
		and durability >= 0 and durability <= MAX_DURABILITY \
		and (normalized != CONDITION_BROKEN or durability == 0)
