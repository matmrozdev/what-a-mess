extends RefCounted
class_name CreatorPolishPresenter

const CreatorRulesScript = preload("res://shared/features/creator/creator_rules.gd")

const DEFAULT_COSMETICS := ["blue_hood", "red_cloak", "forest_guard"]

static func normalize_choice(selected: String, options: Array[String], fallback := "") -> String:
	if options.has(selected):
		return selected
	return fallback if options.has(fallback) else (options[0] if not options.is_empty() else "")

static func selection_states(selected: String, options: Array[String]) -> Dictionary:
	var states := {}
	for option in options:
		states[option] = "selected" if option == selected else "available"
	return states

static func focus_order(class_ids: Array[String], cosmetic_ids: Array[String]) -> Array[String]:
	var order: Array[String] = ["display_name"]
	for class_id in class_ids:
		order.append("class:%s" % class_id)
	for cosmetic_id in cosmetic_ids:
		order.append("cosmetic:%s" % cosmetic_id)
	order.append("confirm")
	return order

static func validation_message(display_name: String, class_id: String, cosmetic_id: String, cosmetic_ids := DEFAULT_COSMETICS) -> String:
	if not CreatorRulesScript.is_valid_name(display_name):
		return "Enter a name (1-%d characters)." % CreatorRulesScript.MAX_NAME_LENGTH
	if not CreatorRulesScript.is_valid_class(class_id):
		return "Choose a valid class."
	if not cosmetic_ids.has(cosmetic_id):
		return "Choose an available cosmetic."
	return ""

static func preview_text(display_name: String, class_id: String, cosmetic_id: String) -> String:
	var shown_name := display_name.strip_edges()
	if shown_name.is_empty():
		shown_name = "Unnamed"
	var shown_class := class_id.capitalize() if not class_id.is_empty() else "Unknown class"
	var shown_cosmetic := cosmetic_id.replace("_", " ").capitalize() if not cosmetic_id.is_empty() else "No cosmetic"
	return "Preview: %s · %s · %s\nCosmetic changes appearance only; class determines gameplay stats." % [shown_name, shown_class, shown_cosmetic]

static func confirmation_text(is_valid: bool) -> String:
	return "Confirm hero" if is_valid else "Complete required choices"
