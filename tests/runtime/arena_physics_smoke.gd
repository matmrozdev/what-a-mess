extends SceneTree

const ArenaScene = preload("res://client/features/arena/arena.tscn")

var arena: Node3D
var elapsed := 0.0

func _initialize() -> void:
	arena = ArenaScene.instantiate()
	root.add_child(arena)
	arena.get_node("Player").position = Vector3(0.0, 5.0, 0.0)

func _process(delta: float) -> bool:
	elapsed += delta
	if elapsed < 1.5:
		return false
	var player: CharacterBody3D = arena.get_node("Player")
	var landed := absf(player.global_position.y - 1.0) <= 0.01
	if not landed:
		push_error("arena physics smoke did not land player on floor: y=%s" % player.global_position.y)
		quit(1)
		return true
	print("Arena runtime collision accepted")
	quit(0)
	return true
