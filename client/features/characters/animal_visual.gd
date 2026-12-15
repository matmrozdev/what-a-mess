extends Node3D
class_name AnimalVisual

const CharacterVisualRulesScript = preload("res://shared/features/characters/character_visual_rules.gd")

@export var body_color := Color("#d9a441")
var current_animation := "idle"

func set_animation(animation_name: String) -> bool:
	if not CharacterVisualRulesScript.is_valid_animation(animation_name):
		return false
	current_animation = animation_name
	return true

func required_rig_parts() -> Array[String]:
	return CharacterVisualRulesScript.RIG_PARTS.duplicate()
