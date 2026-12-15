extends SceneTree

const ArenaScene = preload("res://client/features/arena/arena.tscn")

var arena: Node3D
var elapsed := 0.0
var checked := false

func _initialize() -> void:
	arena = ArenaScene.instantiate()
	root.add_child(arena)

func _process(delta: float) -> bool:
	elapsed += delta
	if arena == null or checked:
		return false
	arena._on_message_received({
		"type": "enemy_spawn",
		"enemy_id": 21,
		"family": "wolf",
		"variant": "normal",
		"position": {"x": 2.0, "y": 0.8, "z": 1.0},
		"hp": 50.0,
		"max_hp": 50.0
	})
	var enemy = arena.enemy_views[21]
	enemy.set_snapshot(Vector3(2.0, 0.8, 1.0), 40.0, 50.0, "telegraph")
	if not enemy.has_telegraph():
		push_error("combat impact smoke did not show an authoritative attack telegraph")
		quit(1)
		return true
	if enemy._damage_label == null or enemy._damage_label.text != "-10":
		push_error("combat impact smoke did not show an HP delta")
		quit(1)
		return true
	arena._on_message_received({"type": "attack_result", "accepted": false, "enemy_id": 21, "remaining_hp": 30.0})
	if enemy.reaction != "none":
		push_error("rejected attack incorrectly triggered hit reaction")
		quit(1)
		return true
	arena._on_message_received({"type": "attack_result", "accepted": true, "enemy_id": 21, "remaining_hp": 30.0})
	if enemy.reaction != "hit" or enemy._damage_label.text != "-10":
		push_error("accepted attack did not trigger restrained impact feedback")
		quit(1)
		return true
	checked = true
	print("Combat impact feedback accepted")
	quit(0)
	return true
