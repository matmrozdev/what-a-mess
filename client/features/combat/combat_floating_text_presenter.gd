extends RefCounted
class_name CombatFloatingTextPresenter

const MAX_LABELS := 4

static func format_result(result: Dictionary) -> String:
	if not bool(result.get("accepted", false)):
		var reason := str(result.get("reason", "")).strip_edges()
		return "Attack rejected: %s" % reason if not reason.is_empty() else "Attack rejected"

	var labels: Array[String] = []
	var damage := maxf(float(result.get("damage", 0.0)), 0.0)
	if damage > 0.0:
		labels.append("-%s damage" % _number(damage))
	var heal := maxf(float(result.get("heal", 0.0)), 0.0)
	if heal > 0.0:
		labels.append("+%s heal" % _number(heal))
	if bool(result.get("critical", false)):
		labels.append("Critical")
	if bool(result.get("blocked", false)):
		labels.append("Blocked")
	if bool(result.get("miss", false)):
		labels.append("Miss")
	var reaction := str(result.get("reaction", "")).strip_edges()
	if not reaction.is_empty():
		labels.append("Reaction: %s" % reaction.capitalize())
	if labels.is_empty():
		return "Attack confirmed"
	return " | ".join(labels.slice(0, MAX_LABELS))

static func _number(value: float) -> String:
	return str(int(value)) if is_equal_approx(value, round(value)) else ("%.1f" % value)
