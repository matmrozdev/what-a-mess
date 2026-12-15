extends Node3D
class_name EnemyView

const EnemyAssetRegistryScript = preload("res://client/features/enemies/enemy_asset_registry.gd")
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
var _accent_mesh: MeshInstance3D
var _health_bar: MeshInstance3D
var _health_fill: MeshInstance3D
var _ground_ring: MeshInstance3D
var _variant_label: Label3D
var _damage_label: Label3D
var _telegraph_marker: MeshInstance3D
var _material: StandardMaterial3D
var _accent_material: StandardMaterial3D
var _health_material: StandardMaterial3D
var _base_position := Vector3.ZERO
var _damage_feedback_time := 0.0
var _damage_feedback_duration := 0.45
var _telegraph_time := 0.0
var _telegraph_duration := 0.0
var current_animation := "idle"
var animation_time := 0.0
var _legs: Array[MeshInstance3D] = []
var _eyes: Array[MeshInstance3D] = []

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
	_apply_family_visual()
	_update_variant_label()
	_update_health_bar()

func set_snapshot(snapshot_position: Vector3, current_hp: float, maximum_hp: float, state := "alive") -> void:
	var previous_hp := hp
	var movement_delta := snapshot_position - global_position
	global_position = snapshot_position
	_base_position = snapshot_position
	hp = maxf(current_hp, 0.0)
	max_hp = maxf(maximum_hp, 1.0)
	visual_state = state
	if movement_delta.length_squared() > 0.0004:
		face_direction(movement_delta)
		if state not in ["attacking", "telegraph", "dead", "despawned"]:
			_set_animation("walk")
	elif state == "alive" and current_animation not in ["attack", "dead"]:
		_set_animation("idle")
	_update_health_bar()
	if hp < previous_hp and visual_state not in ["dead", "despawned"]:
		show_damage_delta(previous_hp - hp)
	if state == "dead" or state == "despawned":
		play_death()
	elif state in ["attacking", "telegraph"]:
		play_attack()
		play_telegraph()
	elif visible:
		visual_state = "alive"

func play_hit() -> void:
	if visual_state in ["dead", "despawned"]:
		return
	reaction = "hit"
	reaction_time = 0.0
	reaction_duration = 0.22

func play_attack() -> void:
	if current_animation != "attack":
		_set_animation("attack")
	visual_state = "attacking"

func show_damage_delta(amount: float) -> void:
	if amount <= 0.0:
		return
	if _damage_label == null:
		_damage_label = Label3D.new()
		_damage_label.name = "DamageDelta"
		_damage_label.position = Vector3(0.0, 2.15, 0.0)
		_damage_label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
		_damage_label.font_size = 30
		_damage_label.outline_size = 8
		_damage_label.modulate = Color("#ffb0a1")
		add_child(_damage_label)
	_damage_label.text = "-%d" % maxi(roundi(amount), 1)
	_damage_label.modulate.a = 1.0
	_damage_label.position.y = 2.15
	_damage_feedback_time = 0.0

func play_telegraph(duration := 0.65) -> void:
	if _telegraph_marker == null:
		_telegraph_marker = MeshInstance3D.new()
		_telegraph_marker.name = "AttackTelegraph"
		var ring := TorusMesh.new()
		ring.inner_radius = 0.82
		ring.outer_radius = 0.92
		_telegraph_marker.mesh = ring
		_telegraph_marker.position.y = 0.06
		var material := StandardMaterial3D.new()
		material.albedo_color = Color("#f0a84a")
		material.emission_enabled = true
		material.emission = Color("#8a4c10")
		_telegraph_marker.material_override = material
		add_child(_telegraph_marker)
	_telegraph_marker.visible = true
	_telegraph_time = 0.0
	_telegraph_duration = maxf(duration, 0.1)

func has_telegraph() -> bool:
	return _telegraph_marker != null and _telegraph_marker.visible

func play_death() -> void:
	if reaction == "death":
		return
	visual_state = "dead"
	reaction = "death"
	reaction_time = 0.0
	reaction_duration = 0.5

func is_reaction_finished() -> bool:
	return reaction == "death" and reaction_time >= reaction_duration

func displayed_health_ratio() -> float:
	return clampf(hp / maxf(max_hp, 1.0), 0.0, 1.0)

func presentation_snapshot() -> Dictionary:
	return {
		"family": family,
		"variant": variant,
		"state": visual_state,
		"health_ratio": displayed_health_ratio(),
		"has_ground_ring": _ground_ring != null,
		"label": _variant_label.text if _variant_label != null else ""
	}

func _process(delta: float) -> void:
	animation_time += delta
	_animate_body()
	if _damage_label != null and _damage_feedback_time < _damage_feedback_duration:
		_damage_feedback_time += delta
		var damage_phase := clampf(_damage_feedback_time / _damage_feedback_duration, 0.0, 1.0)
		_damage_label.position.y = 2.15 + damage_phase * 0.45
		_damage_label.modulate.a = 1.0 - damage_phase
	if _telegraph_marker != null and _telegraph_marker.visible:
		_telegraph_time += delta
		var telegraph_phase := clampf(_telegraph_time / maxf(_telegraph_duration, 0.001), 0.0, 1.0)
		_telegraph_marker.scale = Vector3.ONE * (0.85 + sin(telegraph_phase * PI) * 0.2)
		(_telegraph_marker.material_override as StandardMaterial3D).albedo_color.a = 0.5 + sin(telegraph_phase * PI) * 0.5
		if telegraph_phase >= 1.0:
			_telegraph_marker.visible = false
	if _mesh_instance == null or reaction == "none":
		return
	reaction_time += delta
	var phase := clampf(reaction_time / maxf(reaction_duration, 0.001), 0.0, 1.0)
	if reaction == "hit":
		_mesh_instance.position.y = sin(phase * PI) * 0.12
		_mesh_instance.scale = Vector3.ONE * (1.0 + sin(phase * PI) * 0.08)
		if _material != null:
			_material.albedo_color = Color.WHITE.lerp(FAMILY_COLORS.get(family, Color("#bd5961")), phase)
		_update_health_bar()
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
			_health_material.albedo_color = color
			if _ground_ring != null:
				_ground_ring.visible = phase < 0.85
			if _variant_label != null:
				_variant_label.modulate.a = 1.0 - phase

func _build_model() -> void:
	if _mesh_instance != null:
		return
	_mesh_instance = MeshInstance3D.new()
	_mesh_instance.name = "EnemyMesh"
	_mesh_instance.mesh = SphereMesh.new()
	var body_mesh: SphereMesh = _mesh_instance.mesh
	body_mesh.radius = 0.8
	body_mesh.height = 1.6
	_material = StandardMaterial3D.new()
	_material.albedo_color = FAMILY_COLORS.get(family, Color("#bd5961"))
	_material.roughness = 0.85
	_mesh_instance.material_override = _material
	add_child(_mesh_instance)
	_build_detail_parts()
	_accent_mesh = MeshInstance3D.new()
	_accent_mesh.name = "EnemyAccent"
	_accent_material = StandardMaterial3D.new()
	_accent_material.albedo_color = Color("#f4d35e")
	_accent_material.roughness = 0.8
	_accent_mesh.material_override = _accent_material
	add_child(_accent_mesh)
	_build_health_bar()
	_build_presentation_markers()
	_apply_family_visual()
	_update_variant_label()

func _build_detail_parts() -> void:
	for side in [-1.0, 1.0]:
		var leg := MeshInstance3D.new()
		leg.name = "Leg%s" % ("L" if side < 0.0 else "R")
		var leg_mesh := CapsuleMesh.new()
		leg_mesh.radius = 0.13
		leg_mesh.height = 0.7
		leg.mesh = leg_mesh
		leg.position = Vector3(side * 0.32, -0.62, 0.0)
		leg.material_override = _material
		add_child(leg)
		_legs.append(leg)
		var eye := MeshInstance3D.new()
		eye.name = "Eye%s" % ("L" if side < 0.0 else "R")
		var eye_mesh := SphereMesh.new()
		eye_mesh.radius = 0.08
		eye_mesh.height = 0.16
		eye.mesh = eye_mesh
		var eye_material := StandardMaterial3D.new()
		eye_material.albedo_color = Color("#17252a")
		eye.material_override = eye_material
		eye.position = Vector3(side * 0.22, 0.28, -0.68)
		add_child(eye)
		_eyes.append(eye)

func _animate_body() -> void:
	if _legs.is_empty() or _mesh_instance == null:
		return
	var walk_wave := sin(animation_time * 8.0)
	match current_animation:
		"walk":
			_legs[0].rotation.x = walk_wave * 0.42
			_legs[1].rotation.x = -walk_wave * 0.42
			_mesh_instance.position.y = abs(sin(animation_time * 8.0)) * 0.035
		"attack":
			_legs[0].rotation.x = 0.0
			_legs[1].rotation.x = 0.0
			_mesh_instance.rotation.y = sin(clampf(animation_time / 0.42, 0.0, 1.0) * PI) * 0.18
			if animation_time > 0.48:
				_set_animation("idle")
		"idle":
			_legs[0].rotation.x = 0.0
			_legs[1].rotation.x = 0.0
			_mesh_instance.position.y = sin(animation_time * 2.0) * 0.02

func _set_animation(animation_name: String) -> void:
	if current_animation == animation_name:
		return
	current_animation = animation_name
	animation_time = 0.0

func face_direction(direction: Vector3) -> void:
	var flat_direction := Vector3(direction.x, 0.0, direction.z)
	if flat_direction.length_squared() <= 0.0001:
		return
	rotation.y = atan2(-flat_direction.x, -flat_direction.z)

func _apply_family_visual() -> void:
	if _mesh_instance == null:
		return
	var body_scale := _variant_scale()
	_mesh_instance.scale = body_scale
	_accent_mesh.scale = body_scale
	if family == "wolf":
		var capsule := CapsuleMesh.new()
		capsule.radius = 0.65
		capsule.height = 1.8
		_mesh_instance.mesh = capsule
		var ear := BoxMesh.new()
		ear.size = Vector3(0.35, 0.45, 0.35)
		_accent_mesh.mesh = ear
		_accent_mesh.position = Vector3(0.0, 0.75, 0.35)
	elif family == "goblin":
		var goblin := BoxMesh.new()
		goblin.size = Vector3(1.25, 1.5, 1.0)
		_mesh_instance.mesh = goblin
		var nose := SphereMesh.new()
		nose.radius = 0.24
		nose.height = 0.45
		_accent_mesh.mesh = nose
		_accent_mesh.position = Vector3(0.0, 0.1, -0.58)
	elif family == "slime":
		var slime := SphereMesh.new()
		slime.radius = 0.9
		slime.height = 1.4
		_mesh_instance.mesh = slime
		var core := SphereMesh.new()
		core.radius = 0.28
		core.height = 0.56
		_accent_mesh.mesh = core
		_accent_mesh.position = Vector3(0.0, 0.15, -0.65)
	else:
		var cap := SphereMesh.new()
		cap.radius = 0.9
		cap.height = 0.55
		_accent_mesh.mesh = cap
		_accent_mesh.position = Vector3(0.0, 0.68, 0.0)
	_accent_material.albedo_color = Color("#f4d35e") if variant == "giant" else Color("#f08a5d")
	_update_variant_label()

func _build_presentation_markers() -> void:
	_ground_ring = MeshInstance3D.new()
	_ground_ring.name = "ThreatRing"
	var ring := TorusMesh.new()
	ring.inner_radius = 0.62
	ring.outer_radius = 0.7
	_ground_ring.mesh = ring
	_ground_ring.position.y = 0.03
	var ring_material := StandardMaterial3D.new()
	ring_material.albedo_color = Color("#f4d35e")
	ring_material.emission_enabled = true
	ring_material.emission = Color("#5a3f10")
	_ground_ring.material_override = ring_material
	add_child(_ground_ring)
	_variant_label = Label3D.new()
	_variant_label.name = "VariantLabel"
	_variant_label.position = Vector3(0.0, 1.95, 0.0)
	_variant_label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	_variant_label.font_size = 24
	_variant_label.outline_size = 6
	_variant_label.modulate = Color("#fff3c4")
	add_child(_variant_label)

func _update_variant_label() -> void:
	if _variant_label == null:
		return
	_variant_label.text = EnemyAssetRegistryScript.variant_label(family, variant)

func _variant_scale() -> Vector3:
	return EnemyAssetRegistryScript.scale_for(variant)

func _build_health_bar() -> void:
	_health_bar = MeshInstance3D.new()
	_health_bar.name = "HealthBar"
	var bar := BoxMesh.new()
	bar.size = Vector3(1.5, 0.12, 0.08)
	_health_bar.mesh = bar
	_health_bar.position = Vector3(0.0, 1.55, 0.0)
	_health_material = StandardMaterial3D.new()
	_health_material.albedo_color = Color("#42d66b")
	_health_material.roughness = 0.7
	_health_bar.material_override = _health_material
	add_child(_health_bar)
	_health_fill = MeshInstance3D.new()
	_health_fill.name = "HealthFill"
	var fill := BoxMesh.new()
	fill.size = Vector3(1.5, 0.08, 0.1)
	_health_fill.mesh = fill
	_health_fill.position = Vector3(0.0, 1.55, -0.05)
	var fill_material := StandardMaterial3D.new()
	fill_material.albedo_color = Color("#42d66b")
	fill_material.roughness = 0.7
	_health_fill.material_override = fill_material
	add_child(_health_fill)

func _update_health_bar() -> void:
	if _health_fill == null:
		return
	var ratio := displayed_health_ratio()
	_health_fill.scale.x = ratio
	_health_fill.position.x = -0.75 * (1.0 - ratio)
