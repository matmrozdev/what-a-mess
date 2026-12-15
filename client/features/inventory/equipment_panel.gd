extends PanelContainer
class_name EquipmentPanel

const EquipmentRulesScript = preload("res://shared/features/loot/equipment_rules.gd")
const UiTokensScript = preload("res://client/ui/ui_tokens.gd")

var equipment: Dictionary = {}
var modifiers: Dictionary = {}
var _title: Label
var _details: Label

func _ready() -> void:
	custom_minimum_size = Vector2(280, 180)
	add_theme_stylebox_override("panel", _panel_style())
	_build_ui()
	_refresh()

func handle_inventory_message(message: Dictionary) -> bool:
	if str(message.get("type", "")) != "inventory_state":
		return false
	equipment.clear()
	modifiers.clear()
	var items: Variant = message.get("items", [])
	if items is Array:
		for item in items:
			if item is Dictionary and _is_equipped(item):
				equipment = item.duplicate(true)
				modifiers = EquipmentRulesScript.modifiers_for(equipment)
				break
	_refresh()
	return true

func _is_equipped(item: Dictionary) -> bool:
	return bool(item.get("equipped", item.get("is_equipped", false)))

func _build_ui() -> void:
	var margin := MarginContainer.new()
	margin.add_theme_constant_override("margin_left", 12)
	margin.add_theme_constant_override("margin_top", 10)
	margin.add_theme_constant_override("margin_right", 12)
	margin.add_theme_constant_override("margin_bottom", 10)
	add_child(margin)
	var column := VBoxContainer.new()
	margin.add_child(column)
	_title = Label.new()
	_title.add_theme_color_override("font_color", UiTokensScript.SUN_GOLD)
	_title.add_theme_font_size_override("font_size", 18)
	column.add_child(_title)
	_details = Label.new()
	_details.add_theme_color_override("font_color", UiTokensScript.PAPER)
	_details.add_theme_color_override("font_shadow_color", UiTokensScript.SHADOW)
	_details.add_theme_constant_override("shadow_offset_x", 1)
	_details.add_theme_constant_override("shadow_offset_y", 1)
	_details.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	column.add_child(_details)

func _refresh() -> void:
	if _title == null:
		return
	if equipment.is_empty():
		_title.text = "Equipment"
		_details.text = "No weapon equipped"
		return
	_title.text = "Equipment: %s" % str(equipment.get("name", equipment.get("id", "Weapon")))
	var lines: Array[String] = []
	if equipment.has("family"):
		lines.append("Family: %s" % str(equipment.get("family")))
	if equipment.has("skill_id") or equipment.has("basic_skill"):
		lines.append("Skill: %s" % str(equipment.get("skill_id", equipment.get("basic_skill", ""))))
	for key in ["damage_percent", "cooldown_reduction_percent", "movement_speed_percent", "max_hp"]:
		if modifiers.has(key):
			lines.append("%s: +%d" % [_label_for(key), int(modifiers[key])])
	_details.text = "\n".join(lines) if not lines.is_empty() else "No modifiers"

func _label_for(key: String) -> String:
	match key:
		"damage_percent":
			return "Damage %"
		"cooldown_reduction_percent":
			return "Attack speed %"
		"movement_speed_percent":
			return "Move speed %"
		"max_hp":
			return "Max HP"
	return key

func _panel_style() -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = Color(0.043, 0.090, 0.094, 0.96)
	style.border_color = UiTokensScript.FOREST_LIGHT
	style.set_border_width_all(1)
	style.set_corner_radius_all(8)
	return style
