extends RefCounted
class_name UpgradeEffectRules

const SUPPORTED_UPGRADES := ["damage", "attack_speed", "max_hp", "movement_speed"]

static func apply(stats: Dictionary, upgrade_id: String) -> Dictionary:
	var updated := stats.duplicate(true)
	match upgrade_id:
		"damage":
			updated["damage_percent"] = float(updated.get("damage_percent", 0.0)) + 10.0
		"attack_speed":
			updated["cooldown_reduction_percent"] = float(updated.get("cooldown_reduction_percent", 0.0)) + 10.0
		"max_hp":
			updated["max_hp"] = float(updated.get("max_hp", 100.0)) + 20.0
		"movement_speed":
			updated["movement_speed_percent"] = float(updated.get("movement_speed_percent", 0.0)) + 10.0
	return updated

static func is_supported(upgrade_id: String) -> bool:
	return upgrade_id in SUPPORTED_UPGRADES
