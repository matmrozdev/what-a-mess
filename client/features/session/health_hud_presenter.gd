extends RefCounted
class_name HealthHudPresenter

static func snapshot_from_message(message: Dictionary, fallback_hp: float, fallback_max_hp: float, fallback_state: String, fallback_tokens: int) -> Dictionary:
	return {
		"hp": clampf(float(message.get("hp", fallback_hp)), 0.0, maxf(float(message.get("max_hp", fallback_max_hp)), 1.0)),
		"max_hp": maxf(float(message.get("max_hp", fallback_max_hp)), 1.0),
		"state": str(message.get("state", fallback_state)),
		"tokens": maxi(int(message.get("tokens", fallback_tokens)), 0)
	}

static func transition_feedback(previous_state: String, next_state: String) -> String:
	if previous_state == next_state:
		return ""
	match next_state:
		"downed":
			return "Downed — teammate revive available"
		"dead":
			return "Defeated — waiting for session outcome"
		"alive":
			if previous_state in ["downed", "dead"]:
				return "Back in the fight"
	return "State: %s" % next_state.capitalize()

static func format_health(snapshot: Dictionary) -> String:
	return "HP: %d/%d | State: %s | Revive tokens: %d" % [
		int(snapshot.get("hp", 0.0)),
		int(snapshot.get("max_hp", 1.0)),
		str(snapshot.get("state", "alive")).capitalize(),
		int(snapshot.get("tokens", 0))
	]
