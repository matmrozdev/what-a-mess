extends RefCounted
class_name LevelUpChoicePresenter

const UpgradeEffectRulesScript = preload("res://shared/features/progression/upgrade_effect_rules.gd")

static func format_offers(level: int, offers: Array[String], feedback := "") -> String:
	var text := "Level %d" % level
	if not offers.is_empty():
		text += " — Upgrades available (Tab)"
	if not feedback.is_empty():
		text += "  |  " + feedback
	return text

static func format_hud_hint(level: int, offers: Array[String], feedback := "", panel_open := false) -> String:
	var text := format_offers(level, offers, feedback)
	if not offers.is_empty():
		text += "  |  " + ("Panel open" if panel_open else "Press Tab to choose")
	return text

static func card_title(upgrade_id: String) -> String:
	return UpgradeEffectRulesScript.display_name_for(upgrade_id)

static func card_description(upgrade_id: String) -> String:
	return UpgradeEffectRulesScript.description_for(upgrade_id)

static func feedback_for_result(result: Dictionary) -> String:
	if bool(result.get("accepted", false)):
		return "Upgrade applied: %s" % str(result.get("upgrade_id", ""))
	return "Upgrade unavailable"
