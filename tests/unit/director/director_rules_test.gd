extends TestCase

const EnemyCatalogScript = preload("res://shared/features/enemies/enemy_catalog.gd")
const EventRulesScript = preload("res://shared/features/events/event_rules.gd")
const SpawnDirectorScript = preload("res://server/features/director/spawn_director.gd")

func run() -> Array[String]:
	expect_true(EnemyCatalogScript.is_valid("wolf", "alpha"), "catalog accepts valid enemy variant")
	expect_true(not EnemyCatalogScript.is_valid("wolf", "shaman"), "catalog rejects incompatible variant")
	expect_equal(EnemyCatalogScript.definition("goblin", "archer")["threat"], 4, "variant has threat value")
	expect_true(EventRulesScript.is_valid_event("portal"), "known event is valid")
	expect_equal(EventRulesScript.objective_for("portal"), "destroy_portal", "event has objective")
	var director := SpawnDirectorScript.new(1)
	for slot in range(4):
		var spawn := director.spawn_position(slot)
		expect_true(absf(spawn.x) >= 24.0 or absf(spawn.z) >= 24.0, "enemy spawn starts at an arena wall")
	return failures
