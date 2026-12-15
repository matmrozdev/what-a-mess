extends SceneTree

const ArenaScene = preload("res://client/features/arena/arena.tscn")

var arena: Node3D

func _initialize() -> void:
	arena = ArenaScene.instantiate()
	root.add_child(arena)

func _process(_delta: float) -> bool:
	if arena == null:
		return false
	arena.update_effect_snapshot({
		"statuses": {"burning": {"stacks": 2, "duration": 2.5}},
		"reactions": ["overload"]
	}, {"rune_id": "rune-fire", "relic_id": "relic-might"})
	var text := str(arena.get_node("HUD/Effects").text)
	if not text.contains("Burning x2 (2.5s)"):
		push_error("effect HUD smoke did not render authoritative status snapshot")
		quit(1)
		return true
	if not text.contains("Rune: rune-fire") or not text.contains("Relic: relic-might"):
		push_error("effect HUD smoke did not render authoritative loadout slots")
		quit(1)
		return true
	if not text.contains("Reactions: Overload"):
		push_error("effect HUD smoke did not render reaction history")
		quit(1)
		return true
	print("Effect HUD wiring accepted")
	quit(0)
	return true
