extends CharacterBody3D
class_name PlayerController

const AnimalVisualScript = preload("res://client/features/characters/animal_visual.gd")

@export var speed := MovementRules.DEFAULT_SPEED
@export var gravity := 20.0

const AUTO_ATTACK_REQUEST_INTERVAL := 0.15

var network_transport: WebSocketClientTransport
var auto_attack_elapsed := AUTO_ATTACK_REQUEST_INTERVAL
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
		var target_id := _nearest_attack_target()
		if input_vector.length_squared() > 0.01:
			visual.face_direction(MovementRules.velocity_from_intent(input_vector, 1.0))
		if visual.current_animation not in ["attack", "downed", "dead"]:
			visual.set_animation("walk" if input_vector.length_squared() > 0.01 else "idle")
		auto_attack_elapsed += delta
		if auto_attack_elapsed >= AUTO_ATTACK_REQUEST_INTERVAL and target_id >= 0:
			network_transport.send_attack_intent(target_id, WeaponRules.FAMILY_SWORD)
			auto_attack_elapsed = 0.0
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
	if input_vector.length_squared() > 0.01:
		visual.face_direction(MovementRules.velocity_from_intent(input_vector, 1.0))
	visual.set_animation("walk" if input_vector.length_squared() > 0.01 else "idle")

func _nearest_attack_target() -> int:
	var arena := get_parent()
	if arena == null or not arena.has_method("nearest_attack_target"):
		return -1
	return int(arena.nearest_attack_target(global_position))

func _environment_or_default(variable_name: String, fallback: String) -> String:
	var value := OS.get_environment(variable_name)
	return value if not value.is_empty() else fallback
