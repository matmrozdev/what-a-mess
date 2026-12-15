extends RefCounted
class_name LevelUpChoicePresenter

static func format_offers(level: int, offers: Array[String], feedback := "") -> String:
	var text := "Level %d" % level
	if not offers.is_empty():
		var choices: Array[String] = []
		for index in offers.size():
			choices.append("[%d] %s" % [index + 1, offers[index]])
		text += " — Choose an upgrade: " + "  ".join(choices)
	if not feedback.is_empty():
		text += "  |  " + feedback
	return text

static func feedback_for_result(result: Dictionary) -> String:
	if bool(result.get("accepted", false)):
		return "Upgrade applied: %s" % str(result.get("upgrade_id", ""))
	return "Upgrade unavailable"
