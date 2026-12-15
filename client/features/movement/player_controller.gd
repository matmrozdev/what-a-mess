extends CharacterBody3D
class_name PlayerController

@export var speed := MovementRules.DEFAULT_SPEED

func _physics_process(delta: float) -> void:
	var input_vector := Vector2(
		float(Input.is_key_pressed(KEY_D)) - float(Input.is_key_pressed(KEY_A)),
		float(Input.is_key_pressed(KEY_S)) - float(Input.is_key_pressed(KEY_W))
	)
	velocity = MovementRules.velocity_from_intent(input_vector, speed)
	move_and_slide()
	global_position = MovementRules.clamp_to_arena(global_position)
