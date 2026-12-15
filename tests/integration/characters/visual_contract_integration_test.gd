extends TestCase

const AnimalVisualScript = preload("res://client/features/characters/animal_visual.gd")
const ForestVisualScript = preload("res://client/features/forest/forest_visual.gd")

func run() -> Array[String]:
	var animal := AnimalVisualScript.new()
	var forest := ForestVisualScript.new()

	expect_true(animal.set_animation("walk"), "animal accepts shared walk animation")
	expect_equal(animal.current_animation, "walk", "animal stores current animation")
	expect_true(not animal.set_animation("unknown"), "animal rejects unknown animation")
	expect_equal(forest.tree_positions().size(), forest.tree_count, "forest produces deterministic tree placements")
	animal.free()
	forest.free()
	return failures
