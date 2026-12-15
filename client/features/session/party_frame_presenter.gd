extends RefCounted
class_name PartyFramePresenter

static func snapshot_from_message(message: Dictionary, fallback := {}) -> Dictionary:
	var hp := maxf(float(message.get("hp", fallback.get("hp", 0.0))), 0.0)
	var max_hp := maxf(float(message.get("max_hp", fallback.get("max_hp", 1.0))), 1.0)
	return {
		"player_id": int(message.get("player_id", fallback.get("player_id", -1))),
		"display_name": str(message.get("display_name", message.get("name", fallback.get("display_name", "Player")))),
		"class_id": str(message.get("class_id", fallback.get("class_id", ""))),
		"hp": minf(hp, max_hp),
		"max_hp": max_hp,
		"state": str(message.get("state", fallback.get("state", "alive"))),
		"revive_tokens": maxi(int(message.get("tokens", message.get("revive_tokens", fallback.get("revive_tokens", 0)))), 0),
		"distance": maxf(float(message.get("distance", fallback.get("distance", 0.0))), 0.0)
	}

static func health_ratio(snapshot: Dictionary) -> float:
	return clampf(float(snapshot.get("hp", 0.0)) / maxf(float(snapshot.get("max_hp", 1.0)), 1.0), 0.0, 1.0)

static func format_frame(snapshot: Dictionary) -> String:
	var name := str(snapshot.get("display_name", "Player"))
	var class_id := str(snapshot.get("class_id", ""))
	var label := name if class_id.is_empty() else "%s · %s" % [name, class_id.capitalize()]
	var state := str(snapshot.get("state", "alive"))
	var text := "%s  HP %d/%d  %s" % [label, int(snapshot.get("hp", 0.0)), int(snapshot.get("max_hp", 1.0)), state.capitalize()]
	text += "  %.1fm" % float(snapshot.get("distance", 0.0))
	if state == "downed":
		text += "  | Revive available"
	elif state == "dead":
		text += "  | Defeated"
	return text
