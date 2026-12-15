extends Node3D
class_name ForestVisual

@export var tree_count := 24
@export var area_size := 50.0

func placement_seed() -> int:
	return 1307

func tree_positions() -> Array[Vector3]:
	var positions: Array[Vector3] = []
	var spacing := area_size / maxf(float(tree_count), 1.0)
	for index in tree_count:
		var x := -area_size * 0.5 + fmod(float(index * 17), area_size)
		var z := -area_size * 0.5 + fmod(float(index * 29), area_size)
		positions.append(Vector3(x, 0.0, z))
	return positions
