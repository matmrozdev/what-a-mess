extends Control
class_name CreatorPanel

signal profile_confirmed(profile: Dictionary)

const CreatorRulesScript = preload("res://shared/features/creator/creator_rules.gd")
const DEFAULT_COSMETICS := ["blue_hood", "red_cloak", "forest_guard"]

var selected_class := "fighter"
var selected_cosmetic := DEFAULT_COSMETICS[0]
var display_name := ""
var _name_edit: LineEdit
var _class_buttons: HBoxContainer
var _cosmetic_buttons: HBoxContainer
var _preview: Label
var _error: Label
var _confirm: Button

func _ready() -> void:
	custom_minimum_size = Vector2(460, 320)
	_build_ui()
	_refresh()

func set_display_name(value: String) -> void:
	display_name = value
	if _name_edit != null and _name_edit.text != value:
		_name_edit.text = value
	_refresh()

func select_class(class_id: String) -> bool:
	if not CreatorRulesScript.is_valid_class(class_id):
		return false
	selected_class = class_id
	_refresh()
	return true

func select_cosmetic(cosmetic_id: String) -> bool:
	if not DEFAULT_COSMETICS.has(cosmetic_id):
		return false
	selected_cosmetic = cosmetic_id
	_refresh()
	return true

func current_profile() -> Dictionary:
	return CreatorRulesScript.create_profile(display_name, selected_class, selected_cosmetic)

func confirm_selection() -> bool:
	var profile := current_profile()
	if profile.is_empty():
		_refresh()
		return false
	profile_confirmed.emit(profile)
	return true

func _build_ui() -> void:
	var margin := MarginContainer.new()
	margin.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	margin.add_theme_constant_override("margin_left", 24)
	margin.add_theme_constant_override("margin_top", 20)
	margin.add_theme_constant_override("margin_right", 24)
	margin.add_theme_constant_override("margin_bottom", 20)
	add_child(margin)
	var column := VBoxContainer.new()
	column.add_theme_constant_override("separation", 10)
	margin.add_child(column)
	var title := Label.new()
	title.text = "Create your hero"
	title.add_theme_font_size_override("font_size", 24)
	column.add_child(title)
	_name_edit = LineEdit.new()
	_name_edit.placeholder_text = "Display name"
	_name_edit.max_length = CreatorRulesScript.MAX_NAME_LENGTH
	_name_edit.text_changed.connect(_on_name_changed)
	column.add_child(_name_edit)
	column.add_child(_section_label("Class"))
	_class_buttons = HBoxContainer.new()
	column.add_child(_class_buttons)
	for class_id in CreatorRulesScript.CLASSES.keys():
		var button := Button.new()
		button.text = str(class_id).capitalize()
		button.toggle_mode = true
		button.pressed.connect(_on_class_pressed.bind(str(class_id)))
		_class_buttons.add_child(button)
	column.add_child(_section_label("Cosmetic"))
	_cosmetic_buttons = HBoxContainer.new()
	column.add_child(_cosmetic_buttons)
	for cosmetic_id in DEFAULT_COSMETICS:
		var button := Button.new()
		button.text = str(cosmetic_id).replace("_", " ").capitalize()
		button.toggle_mode = true
		button.pressed.connect(_on_cosmetic_pressed.bind(cosmetic_id))
		_cosmetic_buttons.add_child(button)
	_preview = Label.new()
	_preview.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	column.add_child(_preview)
	_error = Label.new()
	_error.add_theme_color_override("font_color", Color("#ff8b8b"))
	column.add_child(_error)
	_confirm = Button.new()
	_confirm.text = "Confirm hero"
	_confirm.pressed.connect(confirm_selection)
	column.add_child(_confirm)

func _refresh() -> void:
	if _preview == null:
		return
	var class_data: Dictionary = CreatorRulesScript.CLASSES.get(selected_class, {})
	_preview.text = "Preview: %s · %s · %s" % [display_name.strip_edges() if not display_name.strip_edges().is_empty() else "Unnamed", selected_class.capitalize(), selected_cosmetic.replace("_", " ").capitalize()]
	_error.text = "" if CreatorRulesScript.is_valid_name(display_name) else "Enter a name (1-%d characters)." % CreatorRulesScript.MAX_NAME_LENGTH
	_confirm.disabled = current_profile().is_empty()
	_set_selected(_class_buttons, selected_class)
	_set_selected(_cosmetic_buttons, selected_cosmetic)

func _set_selected(container: HBoxContainer, value: String) -> void:
	for button in container.get_children():
		button.button_pressed = button.text.to_lower().replace(" ", "_") == value

func _section_label(text: String) -> Label:
	var label := Label.new()
	label.text = text
	label.add_theme_font_size_override("font_size", 15)
	return label

func _on_name_changed(value: String) -> void:
	display_name = value
	_refresh()

func _on_class_pressed(class_id: String) -> void:
	select_class(class_id)

func _on_cosmetic_pressed(cosmetic_id: String) -> void:
	select_cosmetic(cosmetic_id)
