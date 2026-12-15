extends SceneTree

const CharacterAssetRegistryScript = preload("res://client/features/characters/character_asset_registry.gd")
const EnemyAssetRegistryScript = preload("res://client/features/enemies/enemy_asset_registry.gd")
const ForestAssetRegistryScript = preload("res://client/features/forest/forest_asset_registry.gd")
const CombatAssetRegistryScript = preload("res://client/features/combat/combat_asset_registry.gd")
const ArenaScene = preload("res://client/features/arena/arena.tscn")

func _init() -> void:
	var paths: Array[String] = []
	for species_id in CharacterAssetRegistryScript.SPECIES_ASSETS:
		paths.append(CharacterAssetRegistryScript.path_for(str(species_id)))
	for family in EnemyAssetRegistryScript.FAMILY_ASSETS:
		paths.append(EnemyAssetRegistryScript.path_for(str(family)))
	for prop_id in ForestAssetRegistryScript.PROP_ASSETS:
		paths.append(ForestAssetRegistryScript.path_for_prop(str(prop_id)))
	for slot_id in ForestAssetRegistryScript.VFX_ASSETS:
		paths.append(ForestAssetRegistryScript.path_for_vfx(str(slot_id)))
	for family in CombatAssetRegistryScript.WEAPON_ASSETS:
		paths.append(CombatAssetRegistryScript.weapon_path(str(family)))
	for skill_id in CombatAssetRegistryScript.SKILL_ASSETS:
		paths.append(CombatAssetRegistryScript.skill_path(str(skill_id)))

	var unique_paths: Dictionary = {}
	for path in paths:
		unique_paths[path] = true
	for path in unique_paths:
		if not FileAccess.file_exists(str(path)):
			push_error("authored asset source is missing: %s" % str(path))
			quit(1)
		if ResourceLoader.load(str(path)) == null:
			push_error("authored asset failed to load: %s" % str(path))
			quit(1)

	var arena := ArenaScene.instantiate()
	root.add_child(arena)
	await process_frame
	if arena.get_node_or_null("Player") == null or arena.enemy_views.is_empty():
		push_error("runtime scene did not preserve procedural fallbacks while authored assets were checked")
		quit(1)
		return
	print("Authored asset import and runtime fallback accepted")
	quit()
