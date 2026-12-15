extends RefCounted
class_name AudioFeedbackPresenter

const CUES := {
	"player.attack": {"priority": 3, "fallback": "silent", "loop": false},
	"enemy.hit": {"priority": 1, "fallback": "silent", "loop": false},
	"enemy.death": {"priority": 2, "fallback": "silent", "loop": false},
	"player.revive": {"priority": 3, "fallback": "hud_feedback", "loop": false},
	"loot.pickup": {"priority": 3, "fallback": "inventory_text", "loop": false},
	"director.event_start": {"priority": 3, "fallback": "event_hud_label", "loop": false},
	"director.event_terminal": {"priority": 3, "fallback": "event_hud_label", "loop": false},
	"forest.ambience": {"priority": 0, "fallback": "silence", "loop": true}
}

const AUTHORITATIVE_TRIGGERS := [
	"enemy.hit",
	"enemy.death",
	"player.revive",
	"loot.pickup",
	"director.event_start",
	"director.event_terminal"
]

static func cue(slot: String) -> Dictionary:
	var normalized := slot.to_lower()
	var definition: Dictionary = CUES.get(normalized, {})
	if definition.is_empty():
		return {"slot": normalized, "available": false, "fallback": "silent", "priority": 0, "loop": false}
	var result := definition.duplicate(true)
	result["slot"] = normalized
	result["available"] = false
	return result

static func is_known(slot: String) -> bool:
	return CUES.has(slot.to_lower())

static func requires_authoritative_event(slot: String) -> bool:
	return AUTHORITATIVE_TRIGGERS.has(slot.to_lower())

static func slots() -> Array[String]:
	return CUES.keys()
