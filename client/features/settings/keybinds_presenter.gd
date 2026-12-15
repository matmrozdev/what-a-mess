extends RefCounted
class_name KeybindsPresenter

const ACTION_ORDER := [
	"move_up",
	"move_left",
	"move_down",
	"move_right",
	"attack_primary",
	"attack_secondary",
	"interact",
	"revive",
	"toggle_inventory",
	"pause"
]

const ACTION_LABELS := {
	"move_up": "Move up",
	"move_left": "Move left",
	"move_down": "Move down",
	"move_right": "Move right",
	"attack_primary": "Primary attack",
	"attack_secondary": "Secondary attack",
	"interact": "Interact",
	"revive": "Revive",
	"toggle_inventory": "Inventory",
	"pause": "Pause"
}

const DEFAULT_BINDINGS := {
	"move_up": "W",
	"move_left": "A",
	"move_down": "S",
	"move_right": "D",
	"attack_primary": "Mouse 1",
	"attack_secondary": "Mouse 2",
	"interact": "E",
	"revive": "R",
	"toggle_inventory": "I",
	"pause": "Escape"
}

static func normalize_bindings(raw: Dictionary) -> Dictionary:
	var normalized := {}
	for action in ACTION_ORDER:
		var value := str(raw.get(action, DEFAULT_BINDINGS[action])).strip_edges()
		normalized[action] = value if not value.is_empty() else DEFAULT_BINDINGS[action]
	return normalized

static func validate_rebind(action: String, key: String, bindings: Dictionary) -> Dictionary:
	if not ACTION_ORDER.has(action):
		return {"ok": false, "reason": "Unknown action."}
	var normalized_key := key.strip_edges()
	if normalized_key.is_empty():
		return {"ok": false, "reason": "Choose a key or button."}
	var current := normalize_bindings(bindings)
	for other_action in ACTION_ORDER:
		if other_action != action and str(current[other_action]).to_lower() == normalized_key.to_lower():
			return {"ok": false, "reason": "Already assigned to %s." % ACTION_LABELS[other_action]}
	return {"ok": true, "reason": "Ready to assign %s." % ACTION_LABELS[action]}

static func rows(bindings: Dictionary) -> Array[Dictionary]:
	var normalized := normalize_bindings(bindings)
	var result: Array[Dictionary] = []
	for action in ACTION_ORDER:
		result.append({"action": action, "label": ACTION_LABELS[action], "binding": normalized[action]})
	return result
