extends SceneTree

const ForestVisualScript = preload("res://client/features/forest/forest_visual.gd")

func _init() -> void:
	var forest := ForestVisualScript.new()
	root.add_child(forest)
	await process_frame
	if forest.tree_positions().size() != forest.tree_count:
		_fail("forest creates the configured tree placement count")
		return
	if forest.fence_segments.size() != forest.fence_segment_count:
		_fail("forest creates the configured fence segment count")
		return
	var partial := forest.damage_fence_segment("cabin-fence-00", 10.0)
	if not bool(partial.get("accepted", false)) or float(partial.get("remaining_hp", 0.0)) != 30.0:
		_fail("fence damage keeps a partially damaged segment standing")
		return
	var destroyed := forest.damage_fence_segment("cabin-fence-00", 40.0)
	if not bool(destroyed.get("destroyed", false)):
		_fail("fence damage hides and disables a destroyed segment")
		return
	await process_frame
	var collision: StaticBody3D = forest.fence_segments["cabin-fence-00"]["body"]
	if collision.collision_layer != 0 or collision.collision_mask != 0:
		_fail("destroyed fence no longer participates in movement collision")
		return
	print("Forest map presentation accepted")
	quit()

func _fail(message: String) -> void:
	push_error(message)
	quit(1)
