extends Node3D
class_name CombatVisual

const SKILL_COLORS := {
	"slash": Color("#f4c95d"),
	"spin": Color("#ffe08a"),
	"thrust": Color("#fff0c2"),
	"cleave": Color("#f4c95d"),
	"volley": Color("#75c9ff"),
	"fire_bolt": Color("#ff764d"),
	"ice_bolt": Color("#87e6ff"),
	"nova": Color("#c39bff"),
	"arcane_burst": Color("#c39bff")
}

var weapon_family := "sword"
var current_skill := "slash"
var effect: MeshInstance3D
var effect_time := 0.0
var effect_duration := 0.42

func configure_weapon(family: String, skill_id := "") -> void:
	weapon_family = family if family in ["sword", "staff"] else "sword"
	current_skill = skill_id if not skill_id.is_empty() else _default_skill_for_family()
	_build_weapon()

func play_skill(skill_id: String) -> void:
	if skill_id.is_empty():
		skill_id = current_skill
	current_skill = skill_id
	effect_time = 0.0
	effect_duration = 0.55 if skill_id in ["spin", "nova", "arcane_burst"] else 0.42
	if effect != null:
		effect.queue_free()
	effect = _build_effect(skill_id)
	if effect != null:
		add_child(effect)

func _process(delta: float) -> void:
	if effect == null:
		return
	effect_time += delta
	var phase := clampf(effect_time / effect_duration, 0.0, 1.0)
	effect.scale = Vector3.ONE * (0.25 + phase * 1.15)
	effect.rotation.y += delta * 8.0
	var material := effect.material_override as StandardMaterial3D
	if material != null:
		var color := material.albedo_color
		color.a = 1.0 - phase
		material.albedo_color = color
	if phase >= 1.0:
		effect.queue_free()
		effect = null

func _build_weapon() -> void:
	var old_weapon := get_node_or_null("Weapon")
	if old_weapon != null:
		old_weapon.free()
	var weapon := MeshInstance3D.new()
	weapon.name = "Weapon"
	var material := StandardMaterial3D.new()
	material.albedo_color = Color("#d8b15b") if weapon_family == "sword" else Color("#69c3d8")
	material.roughness = 0.7
	if weapon_family == "sword":
		var sword := BoxMesh.new()
		sword.size = Vector3(0.12, 0.72, 0.08)
		weapon.mesh = sword
		weapon.position = Vector3(0.55, 1.18, -0.2)
	else:
		var staff := CylinderMesh.new()
		staff.top_radius = 0.035
		staff.bottom_radius = 0.05
		staff.height = 0.9
		weapon.mesh = staff
		weapon.position = Vector3(0.55, 1.15, -0.12)
	weapon.material_override = material
	add_child(weapon)

func _build_effect(skill_id: String) -> MeshInstance3D:
	var skill_material := StandardMaterial3D.new()
	skill_material.albedo_color = SKILL_COLORS.get(skill_id, Color.WHITE)
	skill_material.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	skill_material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	var visual := MeshInstance3D.new()
	visual.name = "SkillEffect"
	visual.material_override = skill_material
	match skill_id:
		"slash", "cleave":
			var arc := TorusMesh.new()
			arc.inner_radius = 0.35
			arc.outer_radius = 0.48
			visual.mesh = arc
			visual.position = Vector3(0, 0.7, -0.45)
			visual.rotation_degrees.x = 90.0
		"spin":
			var ring := TorusMesh.new()
			ring.inner_radius = 0.45
			ring.outer_radius = 0.55
			visual.mesh = ring
			visual.position = Vector3(0, 0.75, 0)
		"volley":
			var volley := SphereMesh.new()
			volley.radius = 0.11
			volley.height = 0.22
			visual.mesh = volley
			visual.position = Vector3(0, 1.0, -0.65)
		"thrust":
			var thrust := BoxMesh.new()
			thrust.size = Vector3(0.1, 0.1, 0.8)
			visual.mesh = thrust
			visual.position = Vector3(0, 1.0, -0.6)
		"fire_bolt", "ice_bolt":
			var bolt := SphereMesh.new()
			bolt.radius = 0.16
			bolt.height = 0.32
			visual.mesh = bolt
			visual.position = Vector3(0, 1.0, -0.8)
		"nova", "arcane_burst":
			var burst := SphereMesh.new()
			burst.radius = 0.35
			burst.height = 0.7
			visual.mesh = burst
			visual.position = Vector3(0, 0.75, 0)
		_:
			return null
	return visual

func _default_skill_for_family() -> String:
	return "slash" if weapon_family == "sword" else "fire_bolt"
