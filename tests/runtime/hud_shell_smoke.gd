extends SceneTree

const ArenaScene = preload("res://client/features/arena/arena.tscn")

var arena: Node3D

func _initialize() -> void:
	arena = ArenaScene.instantiate()
	root.add_child(arena)

func _process(_delta: float) -> bool:
	if arena == null:
		return false
	var hud := arena.get_node("HUD")
	for panel_id in ["PlayerPanel", "LoadoutPanel", "HelpPanel"]:
		if not hud.has_node(panel_id):
			push_error("HUD shell is missing %s" % panel_id)
			quit(1)
			return true
		var panel: Control = hud.get_node(panel_id)
		if panel.size.x <= 0.0 or panel.size.y <= 0.0 or panel.z_index >= 0:
			push_error("HUD shell panel %s has invalid bounds or layering" % panel_id)
			quit(1)
			return true
	if hud.get_node("Status").text != "Connection: connecting | Player: -1":
		push_error("HUD shell changed the existing authoritative status label")
		quit(1)
		return true
	if hud.get_node("Inventory").visible:
		push_error("HUD shell left the legacy inventory label visible beside the inventory widget")
		quit(1)
		return true
	print("HUD shell accepted")
	quit(0)
	return true
