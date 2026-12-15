extends RefCounted
class_name UpgradeEffectRules

const SUPPORTED_UPGRADES := ["damage", "attack_speed", "max_hp", "movement_speed"]
const PERCENT_INCREMENT := 1.0
const MAX_HP_INCREMENT := 5.0

const DISPLAY_NAMES := {
	"damage": "Sharpened edge",
	"attack_speed": "Quick hands",
	"max_hp": "Vitality",
	"movement_speed": "Fleet foot"
}

const DESCRIPTIONS := {
	"damage": "+1% damage",
	"attack_speed": "+1% attack speed",
	"max_hp": "+5 maximum HP",
	"movement_speed": "+1% movement speed"
}

static func apply(stats: Dictionary, upgrade_id: String) -> Dictionary:
	var updated := stats.duplicate(true)
	match upgrade_id:
		"damage":
			updated["damage_percent"] = float(updated.get("damage_percent", 0.0)) + PERCENT_INCREMENT
		"attack_speed":
			updated["cooldown_reduction_percent"] = float(updated.get("cooldown_reduction_percent", 0.0)) + PERCENT_INCREMENT
		"max_hp":
			updated["max_hp"] = float(updated.get("max_hp", 100.0)) + MAX_HP_INCREMENT
		"movement_speed":
			updated["movement_speed_percent"] = float(updated.get("movement_speed_percent", 0.0)) + PERCENT_INCREMENT
	return updated

static func is_supported(upgrade_id: String) -> bool:
	return upgrade_id in SUPPORTED_UPGRADES

static func display_name_for(upgrade_id: String) -> String:
	return str(DISPLAY_NAMES.get(upgrade_id, upgrade_id.capitalize()))

static func description_for(upgrade_id: String) -> String:
	return str(DESCRIPTIONS.get(upgrade_id, "Unknown upgrade"))
