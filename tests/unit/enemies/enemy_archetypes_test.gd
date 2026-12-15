extends TestCase

const EnemyAiServiceScript = preload("res://server/features/enemies/enemy_ai_service.gd")
const EnemyCatalogScript = preload("res://shared/features/enemies/enemy_catalog.gd")

func run() -> Array[String]:
	var service := EnemyAiServiceScript.new()
	for variant in ["normal", "jumping", "giant", "archer"]:
		expect_true(not service.profile_for_archetype(variant).is_empty(), "%s has an AI profile" % variant)
	expect_true(service.register_enemy_archetype(1, "mushroom", "normal", Vector3.ZERO), "normal archetype registers")
	expect_true(service.register_enemy_archetype(2, "mushroom", "jumping", Vector3.ZERO), "jumping archetype registers")
	expect_true(service.register_enemy_archetype(3, "mushroom", "giant", Vector3.ZERO), "giant archetype registers")
	expect_true(service.register_enemy_archetype(4, "goblin", "archer", Vector3.ZERO), "archer archetype registers")
	expect_true(not service.register_enemy_archetype(5, "wolf", "shaman", Vector3.ZERO), "invalid catalog combination is rejected")
	expect_equal(service.enemies[4]["attack_range"], 8.0, "archer has long attack range")
	expect_equal(service.enemies[3]["move_speed"], 0.9, "giant has reduced movement speed")
	expect_equal(service.enemies[2]["behavior"], "leap", "jumping enemy has leap behavior")
	expect_equal(service.enemies[1]["damage"], EnemyCatalogScript.definition("mushroom", "normal")["damage"], "archetype damage comes from catalog")
	return failures
