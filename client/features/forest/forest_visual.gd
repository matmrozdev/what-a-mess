extends Node3D
class_name ForestVisual

const ForestRulesScript = preload("res://shared/features/world/forest_rules.gd")

@export var tree_count := 24
@export var area_size := 50.0
@export var fence_segment_count := 6

var fence_segments: Dictionary = {}

func _ready() -> void:
	_build_ground_cover()
	_build_paths()
	_build_trees()
	_build_bushes()
	_build_cabin()
	_build_fence()

func placement_seed() -> int:
	return 1307

func tree_positions() -> Array[Vector3]:
	var positions: Array[Vector3] = []
	for index in tree_count:
		var x := -area_size * 0.5 + fmod(float(index * 17), area_size)
		var z := -area_size * 0.5 + fmod(float(index * 29), area_size)
		positions.append(Vector3(x, 0.0, z))
	return positions

func damage_fence_segment(segment_id: String, damage: float) -> Dictionary:
	if not fence_segments.has(segment_id):
		return {"accepted": false, "reason": "unknown_segment"}
	var segment: Dictionary = fence_segments[segment_id]
	var result: Dictionary = ForestRulesScript.apply_fence_damage(float(segment["hp"]), damage)
	segment["hp"] = result["remaining_hp"]
	segment["destroyed"] = result["destroyed"]
	fence_segments[segment_id] = segment
	var node: Node3D = segment["node"]
	node.visible = not bool(result["destroyed"])
	var body: StaticBody3D = segment["body"]
	body.set_deferred("collision_layer", 0 if bool(result["destroyed"]) else 1)
	body.set_deferred("collision_mask", 0 if bool(result["destroyed"]) else 1)
	return {"accepted": true, "segment_id": segment_id, "remaining_hp": result["remaining_hp"], "destroyed": result["destroyed"]}

func _build_ground_cover() -> void:
	var cover := MeshInstance3D.new()
	cover.name = "ForestGroundCover"
	var mesh := BoxMesh.new()
	mesh.size = Vector3(area_size, 0.04, area_size)
	cover.mesh = mesh
	cover.position.y = 0.12
	cover.material_override = _material(Color("#3d7041"))
	add_child(cover)

func _build_paths() -> void:
	var path_material := _material(Color("#a8865c"))
	_add_box("PathNorthSouth", Vector3(3.0, 0.03, area_size), Vector3(0.0, 0.16, 0.0), path_material)
	_add_box("PathEastWest", Vector3(area_size, 0.03, 2.4), Vector3(0.0, 0.17, 0.0), path_material)

func _build_trees() -> void:
	for index in tree_positions().size():
		var position := tree_positions()[index]
		var tree := Node3D.new()
		tree.name = "Tree_%02d" % index
		tree.position = position
		var trunk := MeshInstance3D.new()
		var trunk_mesh := CylinderMesh.new()
		trunk_mesh.top_radius = 0.24
		trunk_mesh.bottom_radius = 0.34
		trunk_mesh.height = 2.2
		trunk.mesh = trunk_mesh
		trunk.position.y = 1.1
		trunk.material_override = _material(Color("#68452f"))
		tree.add_child(trunk)
		var crown := MeshInstance3D.new()
		var crown_mesh := SphereMesh.new()
		crown_mesh.radius = 1.45
		crown_mesh.height = 2.8
		crown.mesh = crown_mesh
		crown.position.y = 2.7
		crown.material_override = _material(Color("#2f6339"))
		tree.add_child(crown)
		add_child(tree)

func _build_bushes() -> void:
	var bush_material := _material(Color("#477c3d"))
	for index in 10:
		var bush := MeshInstance3D.new()
		bush.name = "Bush_%02d" % index
		var mesh := SphereMesh.new()
		mesh.radius = 0.75
		mesh.height = 1.3
		bush.mesh = mesh
		bush.scale = Vector3(1.2, 0.75, 0.9)
		bush.position = Vector3(-20.0 + float(index * 4), 0.65, 8.0 + sin(float(index)) * 3.0)
		bush.material_override = bush_material
		add_child(bush)

func _build_cabin() -> void:
	var cabin := Node3D.new()
	cabin.name = "Cabin"
	cabin.position = Vector3(15.0, 0.0, 15.0)
	_add_box("CabinBody", Vector3(7.0, 3.2, 5.0), Vector3(0.0, 1.7, 0.0), _material(Color("#8b5a3c")), cabin)
	_add_box("CabinRoof", Vector3(8.0, 0.6, 6.0), Vector3(0.0, 3.6, 0.0), _material(Color("#493b35")), cabin)
	_add_box("CabinDoor", Vector3(1.2, 2.0, 0.08), Vector3(0.0, 1.0, -2.54), _material(Color("#33251e")), cabin)
	add_child(cabin)

func _build_fence() -> void:
	var fence_material := _material(Color("#b77a43"))
	for index in fence_segment_count:
		var segment_id := "cabin-fence-%02d" % index
		var segment := Node3D.new()
		segment.name = "Fence_%02d" % index
		segment.position = Vector3(11.0 + float(index) * 1.8, 0.0, 11.0)
		_add_box("Post", Vector3(0.18, 1.5, 0.18), Vector3(0.0, 0.75, 0.0), fence_material, segment)
		_add_box("Rail", Vector3(1.8, 0.16, 0.16), Vector3(0.9, 0.95, 0.0), fence_material, segment)
		var body := StaticBody3D.new()
		body.name = "Collision"
		var shape := CollisionShape3D.new()
		var box := BoxShape3D.new()
		box.size = Vector3(1.8, 1.5, 0.3)
		shape.shape = box
		body.add_child(shape)
		segment.add_child(body)
		add_child(segment)
		fence_segments[segment_id] = {"node": segment, "body": body, "hp": ForestRulesScript.DEFAULT_FENCE_HP, "max_hp": ForestRulesScript.DEFAULT_FENCE_HP, "destroyed": false}

func _add_box(node_name: String, size: Vector3, position: Vector3, material: Material, parent: Node = null) -> MeshInstance3D:
	var target: Node = self if parent == null else parent
	var box := BoxMesh.new()
	box.size = size
	var mesh := MeshInstance3D.new()
	mesh.name = node_name
	mesh.mesh = box
	mesh.position = position
	mesh.material_override = material
	target.add_child(mesh)
	return mesh

func _material(color: Color) -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.roughness = 0.9
	return material
