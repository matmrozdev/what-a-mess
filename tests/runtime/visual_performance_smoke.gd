extends SceneTree

const MAX_INITIAL_SCENE_NODES := 240
const MAX_INITIAL_HUD_NODES := 80

func _init() -> void:
	var arena_scene := load("res://client/features/arena/arena.tscn")
	if arena_scene == null:
		push_error("Visual performance smoke could not load arena scene")
		quit(1)
		return
	var arena: Node = arena_scene.instantiate()
	root.add_child(arena)
	await process_frame
	var total_nodes := _count_nodes(arena)
	var hud := arena.get_node_or_null("HUD")
	var hud_nodes := _count_nodes(hud) if hud != null else 0
	if total_nodes > MAX_INITIAL_SCENE_NODES:
		push_error("Initial arena node budget exceeded: %d > %d" % [total_nodes, MAX_INITIAL_SCENE_NODES])
		quit(1)
		return
	if hud_nodes > MAX_INITIAL_HUD_NODES:
		push_error("Initial HUD node budget exceeded: %d > %d" % [hud_nodes, MAX_INITIAL_HUD_NODES])
		quit(1)
		return
	print("Visual performance smoke passed: scene_nodes=%d hud_nodes=%d" % [total_nodes, hud_nodes])
	arena.queue_free()
	quit(0)

func _count_nodes(node: Node) -> int:
	if node == null:
		return 0
	var count := 1
	for child in node.get_children():
		count += _count_nodes(child)
	return count
