extends RefCounted
class_name RunTimerPresenter

static func snapshot_from_message(message: Dictionary, fallback := {}, server_now := -1.0) -> Dictionary:
	var elapsed := maxf(float(message.get("elapsed_seconds", fallback.get("elapsed_seconds", -1.0))), 0.0)
	if elapsed <= 0.0 and server_now >= 0.0:
		var started_at := float(message.get("started_at", fallback.get("started_at", -1.0)))
		if started_at >= 0.0:
			elapsed = maxf(server_now - started_at, 0.0)
	return {
		"elapsed_seconds": elapsed,
		"status": str(message.get("status", fallback.get("status", "active"))).to_lower(),
		"milestone_seconds": maxi(int(message.get("milestone_seconds", fallback.get("milestone_seconds", 0))), 0)
	}

static func format_time(elapsed_seconds: float) -> String:
	var total_seconds := maxi(roundi(maxf(elapsed_seconds, 0.0)), 0)
	return "%02d:%02d" % [total_seconds / 60, total_seconds % 60]

static func milestone_label(elapsed_seconds: float) -> String:
	var minutes := maxi(floori(maxf(elapsed_seconds, 0.0) / 60.0), 0)
	if minutes <= 0:
		return ""
	return "%d min reached" % minutes

static func format_timer(snapshot: Dictionary) -> String:
	var text := "Run time %s" % format_time(float(snapshot.get("elapsed_seconds", 0.0)))
	var milestone_seconds := int(snapshot.get("milestone_seconds", 0))
	var milestone := milestone_label(float(milestone_seconds)) if milestone_seconds > 0 else milestone_label(float(snapshot.get("elapsed_seconds", 0.0)))
	if not milestone.is_empty():
		text += "  |  %s" % milestone
	return text
