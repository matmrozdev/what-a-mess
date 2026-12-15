extends RefCounted
class_name ItemPresentationPresenter

const UiTokensScript = preload("res://client/ui/ui_tokens.gd")
const ICON_PATHS := {
	"sword": "res://assets/weapons/sword.svg",
	"staff": "res://assets/weapons/staff.svg"
}

static func normalize(item: Dictionary) -> Dictionary:
	var item_id := str(item.get("id", item.get("item_id", "unknown-item")))
	var item_type := str(item.get("type", item.get("family", "item"))).to_lower()
	var rarity := str(item.get("rarity", "common")).to_lower()
	return {
		"id": item_id,
		"name": str(item.get("name", item_id)),
		"type": item_type,
		"rarity": rarity,
		"icon_path": icon_path(item_type),
		"icon_fallback": icon_fallback(item_type),
		"rarity_color": UiTokensScript.color_for_rarity(rarity),
		"affixes": _affixes(item.get("affixes", [])),
		"equipped": bool(item.get("equipped", item.get("is_equipped", false))),
		"is_new": bool(item.get("is_new", item.get("new", false)))
	}

static func icon_path(item_type: String) -> String:
	var path := str(ICON_PATHS.get(item_type.to_lower(), ""))
	return path if not path.is_empty() and FileAccess.file_exists(path) else ""

static func icon_fallback(item_type: String) -> String:
	match item_type.to_lower():
		"sword": return "SW"
		"staff": return "ST"
		"consumable", "potion": return "+"
		"rune": return "R"
		"relic": return "◇"
		_: return "?"

static func tooltip(item: Dictionary) -> String:
	var normalized := normalize(item)
	var lines: Array[String] = [str(normalized["name"]), "Type: %s" % str(normalized["type"]).capitalize(), "Rarity: %s" % str(normalized["rarity"]).capitalize()]
	if not normalized["affixes"].is_empty():
		lines.append("Affixes: " + ", ".join(normalized["affixes"]))
	if bool(normalized["equipped"]):
		lines.append("Equipped")
	return "\n".join(lines)

static func pickup_toast(result: Dictionary) -> String:
	if bool(result.get("accepted", false)):
		var item: Dictionary = result.get("item", {})
		return "Picked up %s" % str(item.get("name", result.get("item_name", result.get("item_id", "Item"))))
	return "Pickup unavailable: %s" % str(result.get("reason", "rejected"))

static func _affixes(value: Variant) -> Array[String]:
	var result: Array[String] = []
	if not value is Array:
		return result
	for affix in value:
		if affix is Dictionary:
			result.append(str(affix.get("name", affix.get("id", "Affix"))))
		else:
			result.append(str(affix))
	return result
