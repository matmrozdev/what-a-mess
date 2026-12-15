extends Node3D
class_name RemotePlayerView

const AnimalVisualScript = preload("res://client/features/characters/animal_visual.gd")
const INTERPOLATION_SPEED := 14.0
const SPECIES := ["fox", "boar", "deer", "badger"]

var target_position := Vector3.ZERO
var player_id := 0
var visual: AnimalVisual

func _ready() -> void:
	visual = AnimalVisualScript.new()
	visual.name = "AnimalVisual"
	visual.species_id = SPECIES[mini(absi(player_id), SPECIES.size() - 1)]
	add_child(visual)
	var collision := CollisionShape3D.new()
	var shape := CapsuleShape3D.new()
	shape.radius = 0.5
	shape.height = 1.8
	collision.shape = shape
	add_child(collision)

func set_snapshot_position(position: Vector3) -> void:
	target_position = position
	if global_position == Vector3.ZERO:
		global_position = position

func _process(delta: float) -> void:
	var movement_direction := target_position - global_position
	if movement_direction.length_squared() > 0.0004:
		visual.face_direction(movement_direction)
		if visual.current_animation not in ["attack", "downed", "dead"]:
			visual.set_animation("walk")
	elif visual.current_animation not in ["attack", "downed", "dead"]:
		visual.set_animation("idle")
	global_position = global_position.lerp(target_position, minf(delta * INTERPOLATION_SPEED, 1.0))

func play_attack() -> void:
	visual.play_attack()
