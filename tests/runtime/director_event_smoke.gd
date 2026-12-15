extends SceneTree

const ArenaScene = preload("res://client/features/arena/arena.tscn")

func _init() -> void:
	var arena := ArenaScene.instantiate()
	root.add_child(arena)
	await process_frame

	arena._on_message_received({
		"type": "event_state",
		"status": "active",
		"event_id": 7,
		"event_type": "shrine_defense",
		"objective": "Defend the shrine"
	})
	if arena.get_node("HUD/Event").text != "Event [Active] — Defend the shrine":
		_fail("director HUD did not render an active event")
		return

	arena._on_message_received({
		"type": "event_state",
		"status": "success",
		"event_id": 7,
		"event_type": "shrine_defense",
		"objective": "Defend the shrine",
		"reward": {"xp": 250}
	})
	if arena.get_node("HUD/Event").text != "Event [Success] — Defend the shrine  |  Reward: 250 XP":
		_fail("director HUD did not render the terminal reward")
		return

	arena._on_message_received({
		"type": "event_state",
		"status": "failed",
		"event_id": 8,
		"event_type": "shrine_defense",
		"objective": "Defend the shrine"
	})
	if arena.get_node("HUD/Event").text.contains("Reward:"):
		_fail("director HUD leaked a reward for a failed event")
		return

	print("Director event presentation accepted")
	arena.queue_free()
	await process_frame
	quit(0)

func _fail(message: String) -> void:
	push_error(message)
	quit(1)
