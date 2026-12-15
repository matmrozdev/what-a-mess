extends RefCounted
class_name EnemyCatalog

const FAMILIES := {
	"mushroom": ["small", "normal", "poison", "jumping", "giant"],
	"wolf": ["young", "gray", "black", "white", "alpha"],
	"goblin": ["scout", "warrior", "archer", "shaman", "giant"],
	"slime": ["small", "normal", "poison", "explosive", "splitting"]
}

const BASE_STATS := {
	"small": {"hp": 20.0, "damage": 3.0, "threat": 1},
	"normal": {"hp": 35.0, "damage": 5.0, "threat": 2},
	"poison": {"hp": 30.0, "damage": 4.0, "threat": 3},
	"jumping": {"hp": 28.0, "damage": 7.0, "threat": 3},
	"giant": {"hp": 120.0, "damage": 12.0, "threat": 8},
	"young": {"hp": 25.0, "damage": 4.0, "threat": 2},
	"gray": {"hp": 40.0, "damage": 7.0, "threat": 3},
	"black": {"hp": 50.0, "damage": 9.0, "threat": 4},
	"white": {"hp": 45.0, "damage": 8.0, "threat": 4},
	"alpha": {"hp": 220.0, "damage": 18.0, "threat": 12},
	"scout": {"hp": 25.0, "damage": 5.0, "threat": 2},
	"warrior": {"hp": 55.0, "damage": 9.0, "threat": 4},
	"archer": {"hp": 35.0, "damage": 10.0, "threat": 4},
	"shaman": {"hp": 45.0, "damage": 8.0, "threat": 5},
	"explosive": {"hp": 38.0, "damage": 15.0, "threat": 5},
	"splitting": {"hp": 42.0, "damage": 6.0, "threat": 5}
}

static func is_valid(family: String, variant: String) -> bool:
	return FAMILIES.has(family) and variant in FAMILIES[family]

static func definition(family: String, variant: String) -> Dictionary:
	if not is_valid(family, variant) or not BASE_STATS.has(variant):
		return {}
	var result: Dictionary = BASE_STATS[variant].duplicate(true)
	result["family"] = family
	result["variant"] = variant
	return result
