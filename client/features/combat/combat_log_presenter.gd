extends RefCounted
class_name CombatLogPresenter

const MAX_ENTRIES := 6
const CombatFloatingText = preload("res://client/features/combat/combat_floating_text_presenter.gd")

static func append(entries: Array, message: Dictionary, max_entries := MAX_ENTRIES) -> Array:
	var next: Array = entries.duplicate(true)
	var line := format_event(message)
	if line.is_empty():
		return next
	next.append(line)
	var limit := clampi(max_entries, 1, MAX_ENTRIES)
	while next.size() > limit:
		next.pop_front()
	return next

static func format_event(message: Dictionary) -> String:
	var message_type := str(message.get("type", ""))
	if message_type == "attack_result":
		return CombatFloatingText.format_result(message)
	if message_type == "reward" or message_type == "event_state":
		var status := str(message.get("status", "")).to_lower()
		var reward: Dictionary = message.get("reward", {}) if message.get("reward", {}) is Dictionary else {}
		var xp := maxi(int(message.get("xp", message.get("xp_gained", reward.get("xp", 0)))), 0)
		if status in ["success", "victory"]:
			return "Reward received: +%d XP" % xp if xp > 0 else "Reward received"
		if status == "failed" or status == "defeat":
			return "Event failed"
	if message_type == "enemy_despawn" and str(message.get("reason", "")) == "defeated":
		return "Enemy defeated"
	return ""

static func format_log(entries: Array) -> String:
	if entries.is_empty():
		return "Combat log: empty"
	var lines: Array[String] = []
	for entry in entries:
		lines.append("• " + str(entry))
	return "Combat log\n" + "\n".join(lines)
