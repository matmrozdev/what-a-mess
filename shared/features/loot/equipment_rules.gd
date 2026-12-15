extends RefCounted
class_name EquipmentRules

const AFFIX_MODIFIERS := {
	"damage": {"damage_percent": 5.0},
	"attack_speed": {"cooldown_reduction_percent": 5.0},
	"max_hp": {"max_hp": 10.0},
	"movement_speed": {"movement_speed_percent": 5.0}
}

static func modifiers_for(item: Dictionary) -> Dictionary:
	var modifiers := {}
	for affix in item.get("affixes", []):
		var values: Dictionary = AFFIX_MODIFIERS.get(str(affix), {})
		for key in values:
			modifiers[key] = float(modifiers.get(key, 0.0)) + float(values[key])
	return modifiers

static func is_valid_weapon(item: Dictionary) -> bool:
	return WeaponRules.is_supported_family(str(item.get("family", ""))) \
		and not str(item.get("id", "")).is_empty()
