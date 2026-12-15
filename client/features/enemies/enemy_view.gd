extends Node3D
class_name EnemyView

const FAMILY_COLORS := {
	"mushroom": Color("#d94f4f"),
	"wolf": Color("#7d8794"),
	"goblin": Color("#77a94b"),
	"slime": Color("#65c9a5")
}

var enemy_id := -1
var family := "mushroom"
var variant := "normal"
var hp := 1.0
var max_hp := 1.0
var visual_state := "alive"
var reaction := "none"
var reaction_time := 0.0
var reaction_duration := 0.0
var _mesh_instance: MeshInstance3D
var _material: StandardMaterial3D
var _base_position := Vector3.ZERO

func _ready() -> void:
	_build_model()

func configure(id: int, enemy_family: String, enemy_variant: String, current_hp: float, maximum_hp: float) -> void:
	enemy_id = id
	family = enemy_family
	variant = enemy_variant
	hp = maxf(current_hp, 0.0)
	max_hp = maxf(maximum_hp, 1.0)
	if is_inside_tree() and _mesh_instance == null:
		_build_model()
	if _material != null:
		_material.albedo_color = FAMILY_COLORS.get(family, Color("#bd5961"))

func set_snapshot(snapshot_position: Vector3, current_hp: float, maximum_hp: float, state := "alive") -> void:
	global_position = snapshot_position
	_base_position = snapshot_position
	hp = maxf(current_hp, 0.0)
	max_hp = maxf(maximum_hp, 1.0)
	visual_state = state
	if state == "dead" or state == "despawned":
		play_death()
	elif visible:
		visual_state = "alive"

func play_hit() -> void:
	if visual_state in ["dead", "despawned"]:
		return
	reaction = "hit"
	reaction_time = 0.0
	reaction_duration = 0.22

func play_death() -> void:
	if reaction == "death":
		return
	visual_state = "dead"
	reaction = "death"
	reaction_time = 0.0
	reaction_duration = 0.5

func is_reaction_finished() -> bool:
	return reaction == "death" and reaction_time >= reaction_duration

func _process(delta: float) -> void:
	if _mesh_instance == null or reaction == "none":
		return
	reaction_time += delta
	var phase := clampf(reaction_time / maxf(reaction_duration, 0.001), 0.0, 1.0)
	if reaction == "hit":
		_mesh_instance.position.y = sin(phase * PI) * 0.12
		_mesh_instance.scale = Vector3.ONE * (1.0 + sin(phase * PI) * 0.08)
		if _material != null:
			_material.albedo_color = Color.WHITE.lerp(FAMILY_COLORS.get(family, Color("#bd5961")), phase)
		if phase >= 1.0:
			reaction = "none"
			_mesh_instance.position = Vector3.ZERO
			_mesh_instance.scale = Vector3.ONE
			if _material != null:
				_material.albedo_color = FAMILY_COLORS.get(family, Color("#bd5961"))
	elif reaction == "death":
		_mesh_instance.scale = Vector3.ONE * (1.0 - phase)
		_mesh_instance.rotation_degrees.z = phase * 90.0
		if _material != null:
			var color: Color = FAMILY_COLORS.get(family, Color("#bd5961"))
			color.a = 1.0 - phase
			_material.albedo_color = color

func _build_model() -> void:
	if _mesh_instance != null:
		return
	_mesh_instance = MeshInstance3D.new()
	_mesh_instance.name = "EnemyMesh"
	var mesh := SphereMesh.new()
	mesh.radius = 0.8
	mesh.height = 1.6
	_mesh_instance.mesh = mesh
	_material = StandardMaterial3D.new()
	_material.albedo_color = FAMILY_COLORS.get(family, Color("#bd5961"))
	_material.roughness = 0.85
	_mesh_instance.material_override = _material
	add_child(_mesh_instance)
