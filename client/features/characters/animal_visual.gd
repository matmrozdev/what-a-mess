extends Node3D
class_name AnimalVisual

const CharacterVisualRulesScript = preload("res://shared/features/characters/character_visual_rules.gd")
const CombatVisualScript = preload("res://client/features/combat/combat_visual.gd")

@export_enum("fox", "boar", "deer", "badger") var species_id := "fox"
@export_enum("fighter", "ranger", "mage") var class_id := "fighter"
@export var body_color := Color("#d97927")
var current_animation := "idle"
var animation_time := 0.0
var _parts: Dictionary = {}
var _built := false
var combat_visual: Node3D

func _ready() -> void:
	build_model()

func build_model() -> void:
	if _built:
		return
	_built = true
	var palette: Array = CharacterVisualRulesScript.fur_palette(species_id)
	var fur := _material(Color(palette[0]))
	var cream := _material(Color(palette[1]))
	var dark := _material(Color(palette[2]))
	_parts["body"] = _add_capsule("body", 0.42, 0.95, Vector3(0, 0.95, 0), fur)
	_parts["body"].scale = Vector3(1.0, 1.05, 0.9)
	_parts["head"] = _add_sphere("head", 0.43, Vector3(0, 1.72, -0.02), fur)
	_parts["muzzle"] = _add_sphere("muzzle", 0.22, Vector3(0, 1.58, -0.34), cream)
	_parts["left_arm"] = _add_capsule("left_arm", 0.12, 0.62, Vector3(-0.45, 1.12, -0.02), fur)
	_parts["right_arm"] = _add_capsule("right_arm", 0.12, 0.62, Vector3(0.45, 1.12, -0.02), fur)
	_parts["left_leg"] = _add_capsule("left_leg", 0.14, 0.68, Vector3(-0.2, 0.45, 0), dark)
	_parts["right_leg"] = _add_capsule("right_leg", 0.14, 0.68, Vector3(0.2, 0.45, 0), dark)
	_parts["left_ear"] = _add_box("left_ear", Vector3(0.18, 0.34, 0.14), Vector3(-0.25, 2.03, 0), fur)
	_parts["right_ear"] = _add_box("right_ear", Vector3(0.18, 0.34, 0.14), Vector3(0.25, 2.03, 0), fur)
	_parts["tail"] = _add_capsule("tail", 0.14, 0.7, Vector3(0.0, 1.0, 0.38), fur)
	_parts["tail"].rotation_degrees.x = -28.0
	_apply_species_details(cream, dark)
	combat_visual = CombatVisualScript.new()
	combat_visual.name = "CombatVisual"
	combat_visual.configure_weapon("staff" if class_id == "mage" else "sword", _class_skill())
	add_child(combat_visual)

func set_species(next_species: String) -> bool:
	if not CharacterVisualRulesScript.is_valid_species(next_species):
		return false
	species_id = next_species
	if _built:
		_clear_model()
		_built = false
		build_model()
	return true

func set_class(next_class: String) -> bool:
	if next_class not in ["fighter", "ranger", "mage"]:
		return false
	class_id = next_class
	if _built:
		combat_visual.configure_weapon("staff" if class_id == "mage" else "sword", _class_skill())
	return true

func set_animation(animation_name: String) -> bool:
	if not CharacterVisualRulesScript.is_valid_animation(animation_name):
		return false
	if current_animation == animation_name:
		return true
	current_animation = animation_name
	animation_time = 0.0
	return true

func play_attack() -> void:
	# An accepted hit is a new animation event even if the previous swing is still finishing.
	current_animation = "attack"
	animation_time = 0.0
	if combat_visual != null:
		combat_visual.play_skill(_class_skill())

func play_skill(skill_id: String) -> void:
	if combat_visual != null:
		combat_visual.play_skill(skill_id)

func face_direction(direction: Vector3) -> void:
	var flat_direction := Vector3(direction.x, 0.0, direction.z)
	if flat_direction.length_squared() <= 0.0001:
		return
	# The authored/procedural animal faces -Z in its local space.
	rotation.y = atan2(-flat_direction.x, -flat_direction.z)

func _process(delta: float) -> void:
	if not _built:
		return
	animation_time += delta
	var body: Node3D = _parts.get("body")
	var head: Node3D = _parts.get("head")
	var left_arm: Node3D = _parts.get("left_arm")
	var right_arm: Node3D = _parts.get("right_arm")
	var left_leg: Node3D = _parts.get("left_leg")
	var right_leg: Node3D = _parts.get("right_leg")
	var tail: Node3D = _parts.get("tail")
	var wave := sin(animation_time * 2.4)
	body.position.y = 0.95
	body.rotation.z = 0.0
	head.rotation.z = 0.0
	left_arm.rotation.z = 0.0
	right_arm.rotation.z = 0.0
	left_leg.rotation.z = 0.0
	right_leg.rotation.z = 0.0
	tail.rotation.x = deg_to_rad(-28.0)
	match current_animation:
		"idle":
			body.position.y += sin(animation_time * 2.0) * 0.025
			body.rotation.z = wave * 0.018
			head.rotation.z = -wave * 0.025
			tail.rotation.z = wave * 0.12
		"walk":
			body.position.y += abs(sin(animation_time * 8.0)) * 0.035
			left_leg.rotation.z = sin(animation_time * 8.0) * 0.32
			right_leg.rotation.z = -sin(animation_time * 8.0) * 0.32
			left_arm.rotation.z = -sin(animation_time * 8.0) * 0.24
			right_arm.rotation.z = sin(animation_time * 8.0) * 0.24
			tail.rotation.z = sin(animation_time * 8.0) * 0.18
		"attack":
			var attack_phase := clampf(animation_time / 0.42, 0.0, 1.0)
			right_arm.rotation.z = lerpf(-1.0, 1.0, attack_phase)
			body.rotation.z = sin(attack_phase * PI) * -0.12
			if animation_time > 0.48:
				set_animation("idle")
		"hurt":
			body.rotation.z = sin(animation_time * 28.0) * 0.16
			if animation_time > 0.28:
				set_animation("idle")
		"downed":
			body.rotation.z = -1.15
			head.rotation.z = -0.45
		"dead":
			body.rotation.z = -1.52
			head.rotation.z = -0.6

func _material(color: Color) -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.roughness = 0.9
	return material

func _add_capsule(part_name: String, radius: float, height: float, position_value: Vector3, material: Material) -> MeshInstance3D:
	var mesh_instance := MeshInstance3D.new()
	mesh_instance.name = part_name
	var mesh := CapsuleMesh.new()
	mesh.radius = radius
	mesh.height = height
	mesh.material = material
	mesh_instance.mesh = mesh
	mesh_instance.position = position_value
	add_child(mesh_instance)
	return mesh_instance

func _add_sphere(part_name: String, radius: float, position_value: Vector3, material: Material) -> MeshInstance3D:
	var mesh_instance := MeshInstance3D.new()
	mesh_instance.name = part_name
	var mesh := SphereMesh.new()
	mesh.radius = radius
	mesh.height = radius * 2.0
	mesh.material = material
	mesh_instance.mesh = mesh
	mesh_instance.position = position_value
	add_child(mesh_instance)
	return mesh_instance

func _add_box(part_name: String, size: Vector3, position_value: Vector3, material: Material) -> MeshInstance3D:
	var mesh_instance := MeshInstance3D.new()
	mesh_instance.name = part_name
	var mesh := BoxMesh.new()
	mesh.size = size
	mesh.material = material
	mesh_instance.mesh = mesh
	mesh_instance.position = position_value
	add_child(mesh_instance)
	return mesh_instance

func _apply_species_details(cream: Material, dark: Material) -> void:
	var snout: Node3D = _parts.get("muzzle")
	if species_id == "boar":
		snout.scale = Vector3(1.35, 0.85, 1.2)
		_parts["tail"].scale = Vector3(0.7, 0.7, 0.7)
	elif species_id == "deer":
		_parts["head"].scale = Vector3(0.9, 1.1, 0.95)
		_parts["tail"].scale = Vector3(0.8, 0.8, 0.8)
	elif species_id == "badger":
		snout.scale = Vector3(1.1, 0.95, 1.0)
		_parts["tail"].scale = Vector3(0.85, 0.85, 0.85)

func _class_skill() -> String:
	match class_id:
		"ranger":
			return "volley"
		"mage":
			return "arcane_burst"
		_:
			return "cleave"

func _clear_model() -> void:
	for child in get_children():
		child.free()
	_parts.clear()

func required_rig_parts() -> Array[String]:
	return CharacterVisualRulesScript.RIG_PARTS.duplicate()
