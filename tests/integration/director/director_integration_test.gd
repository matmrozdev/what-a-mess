extends TestCase

const SpawnDirectorScript = preload("res://server/features/director/spawn_director.gd")
const EventDirectorScript = preload("res://server/features/director/event_director.gd")

func run() -> Array[String]:
	var director := SpawnDirectorScript.new(4)
	director.tick(60.0)
	var budget := director.spawn_budget()
	var accepted := director.register_spawn(budget)
	var event_director := EventDirectorScript.new()
	var started := event_director.start_event("shrine_defense", 0.0, 30.0)

	expect_true(budget > 0, "director creates threat budget")
	expect_equal(accepted, budget, "director respects available unit capacity")
	expect_true(director.active_units <= director.MAX_ACTIVE_UNITS, "director enforces active unit limit")
	expect_true(started, "event starts")
	expect_equal(event_director.update(31.0), "failed", "expired event fails")
	director.set_player_count(2)
	expect_true(director.spawn_budget() > 0, "director updates scaling for connected players")
	return failures
