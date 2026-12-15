extends RefCounted
class_name EventRules

const EVENT_TYPES := ["wolf_pack", "goblin_chief", "shrine_defense", "cursed_chest", "portal"]

static func is_valid_event(event_type: String) -> bool:
	return event_type in EVENT_TYPES

static func objective_for(event_type: String) -> String:
	return {
		"wolf_pack": "defeat_alpha",
		"goblin_chief": "defeat_chief",
		"shrine_defense": "protect_shrine",
		"cursed_chest": "survive_ambush",
		"portal": "destroy_portal"
	}.get(event_type, "")
