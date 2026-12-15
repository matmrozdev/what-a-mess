extends PanelContainer
class_name InventoryPanel

signal equip_requested(item_id: String)

const DEFAULT_CAPACITY := 24
const MAX_VISIBLE_SLOTS := 12
const UiTokensScript = preload("res://client/ui/ui_tokens.gd")
const ItemGeneratorPresenterScript = preload("res://client/features/inventory/item_generator_presenter.gd")
const NetworkProtocol = preload("res://shared/features/network/protocol.gd")

var capacity := DEFAULT_CAPACITY
var items: Array[Dictionary] = []
var pickup_feedback := ""
var _title: Label
var _slots: GridContainer
var _feedback: Label
var _details: Label
var _selected_item: Dictionary = {}

func _ready() -> void:
	custom_minimum_size = Vector2(280, 220)
	add_theme_stylebox_override("panel", _panel_style())
	_build_ui()
	_refresh()

func handle_message(message: Dictionary) -> bool:
	var message_type := str(message.get("type", ""))
	if message_type == NetworkProtocol.MESSAGE_INVENTORY_STATE:
		set_inventory(message.get("items", []), int(message.get("capacity", capacity)))
		return true
	if message_type == NetworkProtocol.MESSAGE_LOOT_PICKUP_RESULT:
		if bool(message.get("accepted", false)):
			var item: Dictionary = message.get("item", {})
			if item.is_empty():
				item = {"id": str(message.get("item_id", "item")), "name": str(message.get("item_name", "Item"))}
			if not _has_item(str(item.get("id", ""))):
				add_item(item)
			show_pickup_feedback("Picked up %s" % _item_name(item))
		else:
			show_pickup_feedback("Pickup unavailable: %s" % str(message.get("reason", "rejected")))
		return true
	return false

func set_inventory(next_items: Variant, next_capacity: int) -> void:
	items.clear()
	if next_items is Array:
		for value in next_items:
			if value is Dictionary:
				items.append(value.duplicate(true))
	capacity = clampi(next_capacity, 1, 60)
	_refresh()

func add_item(item: Dictionary) -> bool:
	if items.size() >= capacity:
		show_pickup_feedback("Inventory full")
		return false
	items.append(item.duplicate(true))
	_refresh()
	return true

func remove_item(item_id: String) -> bool:
	for index in items.size():
		if str(items[index].get("id", "")) == item_id:
			items.remove_at(index)
			_refresh()
			return true
	return false

func show_pickup_feedback(message: String) -> void:
	pickup_feedback = message
	if _feedback != null:
		_feedback.text = pickup_feedback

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
	_slots = GridContainer.new()
	_slots.columns = 4
	column.add_child(_slots)
	_feedback = Label.new()
	_feedback.add_theme_color_override("font_color", UiTokensScript.SUN_GOLD)
	_feedback.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	column.add_child(_feedback)
	_details = Label.new()
	_details.add_theme_color_override("font_color", UiTokensScript.PAPER)
	_details.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	column.add_child(_details)

func _refresh() -> void:
	if _title == null:
		return
	_title.text = "Inventory %d/%d" % [items.size(), capacity]
	for child in _slots.get_children():
		child.queue_free()
	for index in mini(capacity, MAX_VISIBLE_SLOTS):
		var slot := PanelContainer.new()
		slot.custom_minimum_size = Vector2(58, 42)
		slot.add_theme_stylebox_override("panel", _slot_style(index < items.size()))
		var slot_label := Label.new()
		slot_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		slot_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		slot.add_child(slot_label)
		if index < items.size():
			var item: Dictionary = items[index]
			slot_label.text = "%d\n%s" % [index + 1, _item_name(item)]
			slot_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
			slot.tooltip_text = _item_tooltip(items[index])
			slot.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
			slot.gui_input.connect(_on_slot_input.bind(str(item.get("id", ""))))
		else:
			slot_label.text = "—"
		_slots.add_child(slot)
	_feedback.text = pickup_feedback
	_details.text = _selected_details()

func _has_item(item_id: String) -> bool:
	if item_id.is_empty():
		return false
	for item in items:
		if str(item.get("id", "")) == item_id:
			return true
	return false

func _item_name(item: Dictionary) -> String:
	var item_name := str(item.get("name", item.get("id", "Item")))
	return item_name if item_name.length() <= 11 else item_name.left(10) + "…"

func _item_tooltip(item: Dictionary) -> String:
	var lines: Array[String] = [str(item.get("name", item.get("id", "Item")))]
	if item.has("rarity"):
		lines.append("Rarity: %s" % str(item.get("rarity")))
	if item.has("affixes"):
		lines.append("Affixes: %d" % item.get("affixes", []).size())
	if item.has("skill_id"):
		lines.append("Skill: %s" % str(item.get("skill_id")))
	return "\n".join(lines)

func _panel_style() -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = Color(0.043, 0.090, 0.094, 0.96)
	style.border_color = UiTokensScript.SUN_GOLD
	style.set_border_width_all(1)
	style.set_corner_radius_all(8)
	return style

func _on_slot_input(event: InputEvent, item_id: String) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT and not item_id.is_empty():
		for item in items:
			if str(item.get("id", "")) == item_id:
				_selected_item = item.duplicate(true)
				break
		_refresh()
		equip_requested.emit(item_id)

func _selected_details() -> String:
	if _details == null or _selected_item.is_empty():
		return "Select an item to inspect identity, rarity, appearance, and comparison."
	var card: Dictionary = ItemGeneratorPresenterScript.generated_card(_selected_item)
	var lines: Array[String] = ["Selected: %s" % str(card.get("name", "Item"))]
	lines.append("Rarity: %s  [%s]" % [str(card.get("rarity_id", "common")).capitalize(), str(card.get("rarity", {}).get("symbol", "C"))])
	var appearance: Dictionary = card.get("appearance", {})
	lines.append("Look: %s %s / seed %d" % [str(appearance.get("material_id", "fallback")), str(appearance.get("silhouette_id", "base")), int(card.get("appearance_seed", 0))])
	if _selected_item.has("condition"):
		lines.append("Condition: %s" % str(_selected_item.get("condition")))
	if _selected_item.has("skill_id") or _selected_item.has("basic_skill"):
		lines.append("Skill: %s" % str(_selected_item.get("skill_id", _selected_item.get("basic_skill", "none"))))
	return "\n".join(lines)

func _slot_style(occupied: bool) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = Color(0.12, 0.20, 0.18, 0.92) if occupied else Color(0.06, 0.12, 0.12, 0.74)
	style.border_color = UiTokensScript.FOREST_MID if occupied else Color(0.22, 0.30, 0.27, 0.8)
	style.set_border_width_all(1)
	style.set_corner_radius_all(5)
	return style
