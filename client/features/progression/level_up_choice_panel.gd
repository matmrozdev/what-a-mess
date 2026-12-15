extends PanelContainer
class_name LevelUpChoicePanel

const PresenterScript = preload("res://client/features/progression/level_up_choice_presenter.gd")
const UiTokensScript = preload("res://client/ui/ui_tokens.gd")

signal upgrade_selected(upgrade_id: String)

var _title: Label
var _subtitle: Label
var _cards: HBoxContainer
var _offers: Array[String] = []

func _ready() -> void:
	custom_minimum_size = Vector2(640, 250)
	add_theme_stylebox_override("panel", _panel_style())
	_build_content()
	visible = false

func set_offers(level: int, offers: Array[String]) -> void:
	_offers = offers.duplicate()
	_title.text = "LEVEL %d — CHOOSE YOUR UPGRADE" % level
	_subtitle.text = "Press Tab to close · Your choice is validated by the server"
	_rebuild_cards()

func _build_content() -> void:
	var margin := MarginContainer.new()
	margin.add_theme_constant_override("margin_left", 20)
	margin.add_theme_constant_override("margin_top", 16)
	margin.add_theme_constant_override("margin_right", 20)
	margin.add_theme_constant_override("margin_bottom", 16)
	add_child(margin)
	var column := VBoxContainer.new()
	column.add_theme_constant_override("separation", 10)
	margin.add_child(column)
	_title = Label.new()
	_title.add_theme_color_override("font_color", UiTokensScript.SUN_GOLD)
	_title.add_theme_font_size_override("font_size", 20)
	_title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	column.add_child(_title)
	_subtitle = Label.new()
	_subtitle.add_theme_color_override("font_color", UiTokensScript.MUTED)
	_subtitle.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	column.add_child(_subtitle)
	_cards = HBoxContainer.new()
	_cards.alignment = BoxContainer.ALIGNMENT_CENTER
	_cards.add_theme_constant_override("separation", 12)
	_cards.size_flags_vertical = Control.SIZE_EXPAND_FILL
	column.add_child(_cards)

func _rebuild_cards() -> void:
	for child in _cards.get_children():
		child.queue_free()
	for upgrade_id in _offers:
		var card := Button.new()
		card.custom_minimum_size = Vector2(180, 110)
		card.text = "%s\n\n%s" % [PresenterScript.card_title(upgrade_id), PresenterScript.card_description(upgrade_id)]
		card.tooltip_text = PresenterScript.card_description(upgrade_id)
		card.focus_mode = Control.FOCUS_ALL
		card.add_theme_font_size_override("font_size", 16)
		card.add_theme_color_override("font_color", UiTokensScript.PAPER)
		card.add_theme_color_override("font_hover_color", UiTokensScript.SUN_GOLD)
		card.pressed.connect(_on_card_pressed.bind(upgrade_id))
		_cards.add_child(card)

func _on_card_pressed(upgrade_id: String) -> void:
	upgrade_selected.emit(upgrade_id)

func _panel_style() -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = Color(0.043, 0.090, 0.094, 0.97)
	style.border_color = UiTokensScript.SUN_GOLD
	style.set_border_width_all(2)
	style.set_corner_radius_all(10)
	return style
