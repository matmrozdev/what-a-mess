extends TestCase

const CharacterVisualRulesScript = preload("res://shared/features/characters/character_visual_rules.gd")

func run() -> Array[String]:
	expect_true(CharacterVisualRulesScript.is_valid_rig(CharacterVisualRulesScript.RIG_PARTS), "shared rig contains required body parts")
	expect_true(CharacterVisualRulesScript.is_valid_animation("downed"), "downed animation is part of the shared contract")
	expect_true(not CharacterVisualRulesScript.is_valid_animation("cast_spell"), "unknown animation is rejected")
	expect_true(CharacterVisualRulesScript.is_valid_species("fox"), "fox is selectable in MVP")
	expect_true(CharacterVisualRulesScript.is_valid_species("boar"), "boar is selectable in MVP")
	expect_true(CharacterVisualRulesScript.is_valid_species("deer"), "deer is selectable in MVP")
	expect_true(CharacterVisualRulesScript.is_valid_species("badger"), "badger is selectable in MVP")
	expect_true(not CharacterVisualRulesScript.is_valid_species("bear"), "unsupported species is rejected")
	expect_approx(CharacterVisualRulesScript.camera_height_for_arena(50.0), 18.0, "camera height scales with arena")
	return failures
