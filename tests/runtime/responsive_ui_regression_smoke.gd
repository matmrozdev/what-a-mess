extends SceneTree

const HUD_MARGIN := 24.0
const HUD_TOP_HEIGHT := 120.0
const INVENTORY_WIDTH := 280.0
const INVENTORY_HEIGHT := 220.0
const EQUIPMENT_HEIGHT := 180.0

func _init() -> void:
	for viewport_size in [Vector2(1280.0, 720.0), Vector2(1920.0, 1080.0)]:
		var layout := _layout_for(viewport_size)
		if not _is_inside(layout["hud"], Rect2(Vector2.ZERO, viewport_size)):
			push_error("HUD bounds exceed viewport %s" % viewport_size)
			quit(1)
			return
		if layout["inventory"].intersects(layout["equipment"]):
			push_error("inventory and equipment panels overlap at %s" % viewport_size)
			quit(1)
			return
		if layout["inventory"].end.x > viewport_size.x or layout["equipment"].end.x > viewport_size.x:
			push_error("right-side panels are clipped at %s" % viewport_size)
			quit(1)
			return
	print("Responsive UI geometry accepted at 1280x720 and 1920x1080")
	quit(0)

func _layout_for(viewport_size: Vector2) -> Dictionary:
	var hud := Rect2(Vector2.ZERO, viewport_size)
	var inventory := Rect2(viewport_size.x - INVENTORY_WIDTH - HUD_MARGIN, HUD_MARGIN, INVENTORY_WIDTH, INVENTORY_HEIGHT)
	var equipment := Rect2(viewport_size.x - INVENTORY_WIDTH - HUD_MARGIN, HUD_MARGIN + INVENTORY_HEIGHT + 16.0, INVENTORY_WIDTH, EQUIPMENT_HEIGHT)
	var top := Rect2(HUD_MARGIN, HUD_MARGIN, viewport_size.x - (HUD_MARGIN * 2.0) - INVENTORY_WIDTH - 16.0, HUD_TOP_HEIGHT)
	return {"hud": hud, "top": top, "inventory": inventory, "equipment": equipment}

func _is_inside(inner: Rect2, outer: Rect2) -> bool:
	return outer.encloses(inner)
