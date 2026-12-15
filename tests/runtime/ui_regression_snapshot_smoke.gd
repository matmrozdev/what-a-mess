extends SceneTree

const ArenaScene = preload("res://client/features/arena/arena.tscn")

const REQUIRED_LABELS := ["Status", "Progress", "Offers", "Stats", "Health", "Reward", "Inventory", "Event", "Effects", "Help"]
const REQUIRED_PANELS := ["PlayerPanel", "LoadoutPanel", "HelpPanel"]

func _initialize() -> void:
	var arena := ArenaScene.instantiate()
	root.add_child(arena)
	await process_frame
	var hud := arena.get_node("HUD")
	for label_id in REQUIRED_LABELS:
		if not hud.has_node(label_id):
			_fail("missing deterministic HUD label: %s" % label_id)
			return
	for panel_id in REQUIRED_PANELS:
		if not hud.has_node(panel_id):
			_fail("missing deterministic HUD panel: %s" % panel_id)
			return
	var fixture := "%s|%s|%s" % [hud.get_node("Status").text, hud.get_node("Progress").text, hud.get_node("Event").text]
	if fixture != "Connection: connecting | Player: -1|Shared XP: 0|Event: waiting for director":
		_fail("HUD fixture changed: %s" % fixture)
		return
	print("UI regression fixture accepted: %s" % fixture)
	arena.queue_free()
	await process_frame
	quit(0)

func _fail(message: String) -> void:
	push_error(message)
	quit(1)
