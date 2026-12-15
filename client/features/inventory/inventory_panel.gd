extends PanelContainer
class_name InventoryPanel

const DEFAULT_CAPACITY := 24
const MAX_VISIBLE_SLOTS := 12

var capacity := DEFAULT_CAPACITY
var items: Array[Dictionary] = []
var pickup_feedback := ""
var _title: Label
var _slots: GridContainer
var _feedback: Label

func _ready() -> void:
	custom_minimum_size = Vector2(280, 220)
	_build_ui()
	_refresh()

func handle_message(message: Dictionary) -> bool:
	var message_type := str(message.get("type", ""))
	if message_type == "inventory_state":
		set_inventory(message.get("items", []), int(message.get("capacity", capacity)))
		return true
	if message_type == "pickup_result":
		if bool(message.get("accepted", false)):
			var item: Dictionary = message.get("item", {})
			if item.is_empty():
				item = {"id": str(message.get("item_id", "item")), "name": str(message.get("item_name", "Item"))}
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
	_title.add_theme_font_size_override("font_size", 18)
	column.add_child(_title)
	_slots = GridContainer.new()
	_slots.columns = 4
	column.add_child(_slots)
	_feedback = Label.new()
	_feedback.add_theme_color_override("font_color", Color("#ffe08a"))
	_feedback.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	column.add_child(_feedback)

func _refresh() -> void:
	if _title == null:
		return
	_title.text = "Inventory %d/%d" % [items.size(), capacity]
	for child in _slots.get_children():
		child.queue_free()
	for index in mini(capacity, MAX_VISIBLE_SLOTS):
		var slot := Label.new()
		slot.custom_minimum_size = Vector2(58, 42)
		slot.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		slot.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		if index < items.size():
			slot.text = "%d\n%s" % [index + 1, _item_name(items[index])]
			slot.tooltip_text = _item_tooltip(items[index])
		else:
			slot.text = "—"
		_slots.add_child(slot)
	_feedback.text = pickup_feedback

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
