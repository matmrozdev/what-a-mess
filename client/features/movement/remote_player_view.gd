extends Node3D
class_name RemotePlayerView

const INTERPOLATION_SPEED := 14.0

var target_position := Vector3.ZERO

func _ready() -> void:
	var mesh_instance := MeshInstance3D.new()
	var capsule := CapsuleMesh.new()
	capsule.radius = 0.5
	capsule.height = 1.8
	var material := StandardMaterial3D.new()
	material.albedo_color = Color(0.25, 0.65, 1.0)
	capsule.material = material
	mesh_instance.mesh = capsule
	add_child(mesh_instance)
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
	global_position = global_position.lerp(target_position, minf(delta * INTERPOLATION_SPEED, 1.0))
