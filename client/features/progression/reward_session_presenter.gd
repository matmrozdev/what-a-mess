extends RefCounted
class_name RewardSessionPresenter

static func progression_text(snapshot: Dictionary) -> String:
	var level := maxi(int(snapshot.get("level", 1)), 1)
	var xp := maxi(int(snapshot.get("xp", 0)), 0)
	return "Level %d  |  XP %d" % [level, xp]

static func reward_text(message: Dictionary) -> String:
	var status := str(message.get("status", message.get("result", ""))).to_lower()
	var reward_payload: Dictionary = message.get("reward", {}) if message.get("reward", {}) is Dictionary else {}
	var xp := maxi(int(message.get("xp", message.get("xp_gained", reward_payload.get("xp", 0)))), 0)
	var loot: Variant = message.get("loot", [])
	var loot_count: int = 0
	if loot is Array or loot is Dictionary:
		loot_count = loot.size()
	if status == "victory" or status == "success":
		return _reward_line("Victory", xp, loot_count)
	if status == "defeat" or status == "failed":
		return _reward_line("Defeat", xp, loot_count)
	if xp > 0 or loot_count > 0:
		return _reward_line("Reward", xp, loot_count)
	return "No reward yet"

static func session_text(message: Dictionary) -> String:
	var state := str(message.get("state", message.get("status", "active"))).to_lower()
	match state:
		"victory", "success":
			return "Run complete — Victory"
		"defeat", "failed":
			return "Run ended — Defeat"
		"reset", "resetting":
			return "Starting a fresh run…"
		"active":
			return "Run in progress"
		_:
			return "Session state unavailable"

static func _reward_line(label: String, xp: int, loot_count: int) -> String:
	var text := label
	if xp > 0:
		text += "  |  +%d XP" % xp
	if loot_count > 0:
		text += "  |  %d loot item%s" % [loot_count, "" if loot_count == 1 else "s"]
	return text
