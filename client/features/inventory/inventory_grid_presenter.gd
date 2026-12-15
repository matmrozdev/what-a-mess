extends RefCounted
class_name InventoryGridPresenter

const RARITY_ORDER := {
	"common": 0,
	"uncommon": 1,
	"rare": 2,
	"epic": 3,
	"legendary": 4,
	"mythic": 5
}

static func visible_items(items: Variant, query := "", rarity := "") -> Array[Dictionary]:
	var normalized_query := str(query).strip_edges().to_lower()
	var normalized_rarity := str(rarity).strip_edges().to_lower()
	var result: Array[Dictionary] = []
	if not items is Array:
		return result
	for raw_item in items:
		if not raw_item is Dictionary:
			continue
		var item: Dictionary = raw_item.duplicate(true)
		var item_name := str(item.get("name", item.get("id", "Item")))
		var item_rarity := str(item.get("rarity", "common")).to_lower()
		if not normalized_rarity.is_empty() and item_rarity != normalized_rarity:
			continue
		if not normalized_query.is_empty() and not item_name.to_lower().contains(normalized_query) and not str(item.get("id", "")).to_lower().contains(normalized_query):
			continue
		result.append(item)
	result.sort_custom(_sort_items)
	return result

static func format_details(item: Dictionary) -> String:
	if item.is_empty():
		return "Empty slot"
	var lines: Array[String] = [str(item.get("name", item.get("id", "Item")))]
	lines.append("Rarity: %s" % str(item.get("rarity", "common")).capitalize())
	if bool(item.get("equipped", false)):
		lines.append("Equipped")
	if bool(item.get("is_new", false)):
		lines.append("New")
	var affixes: Variant = item.get("affixes", [])
	if affixes is Array and not affixes.is_empty():
		lines.append("Affixes: %d" % affixes.size())
	return "\n".join(lines)

static func _sort_items(left: Dictionary, right: Dictionary) -> bool:
	var left_rarity := int(RARITY_ORDER.get(str(left.get("rarity", "common")).to_lower(), 0))
	var right_rarity := int(RARITY_ORDER.get(str(right.get("rarity", "common")).to_lower(), 0))
	if left_rarity != right_rarity:
		return left_rarity > right_rarity
	var left_name := str(left.get("name", left.get("id", "Item"))).to_lower()
	var right_name := str(right.get("name", right.get("id", "Item"))).to_lower()
	return left_name < right_name
