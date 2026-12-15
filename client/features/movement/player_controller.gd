extends CharacterBody3D
class_name PlayerController

const AnimalVisualScript = preload("res://client/features/characters/animal_visual.gd")

@export var speed := MovementRules.DEFAULT_SPEED
@export var gravity := 20.0

var network_transport: WebSocketClientTransport
var attack_was_pressed := false
var visual: AnimalVisual

func _ready() -> void:
	$Mesh.visible = false
	visual = AnimalVisualScript.new()
	visual.name = "AnimalVisual"
	visual.species_id = _environment_or_default("PLAYER_SPECIES", "fox")
	visual.class_id = _environment_or_default("PLAYER_CLASS", "fighter")
	add_child(visual)

func enable_network(transport: WebSocketClientTransport) -> void:
	network_transport = transport

func _physics_process(delta: float) -> void:
	var input_vector := Vector2(
		float(Input.is_key_pressed(KEY_D)) - float(Input.is_key_pressed(KEY_A)),
		float(Input.is_key_pressed(KEY_S)) - float(Input.is_key_pressed(KEY_W))
	)
	if network_transport != null:
		network_transport.send_movement_intent(input_vector)
		if visual.current_animation not in ["attack", "downed", "dead"]:
			visual.set_animation("walk" if input_vector.length_squared() > 0.01 else "idle")
		var attack_pressed := Input.is_key_pressed(KEY_SPACE)
		if attack_pressed and not attack_was_pressed:
			network_transport.send_attack_intent(1, WeaponRules.FAMILY_SWORD)
			visual.play_attack()
		attack_was_pressed = attack_pressed
		return
	var horizontal_velocity := MovementRules.velocity_from_intent(input_vector, speed)
	velocity.x = horizontal_velocity.x
	velocity.z = horizontal_velocity.z
	if not is_on_floor():
		velocity.y -= gravity * delta
	else:
		velocity.y = 0.0
	move_and_slide()
	global_position = MovementRules.clamp_to_arena(global_position)
	visual.set_animation("walk" if input_vector.length_squared() > 0.01 else "idle")

func _environment_or_default(variable_name: String, fallback: String) -> String:
	var value := OS.get_environment(variable_name)
	return value if not value.is_empty() else fallback
