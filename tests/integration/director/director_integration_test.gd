extends TestCase

const SpawnDirectorScript = preload("res://server/features/director/spawn_director.gd")
const EventDirectorScript = preload("res://server/features/director/event_director.gd")

func run() -> Array[String]:
	var director := SpawnDirectorScript.new(4)
	director.tick(60.0)
	var budget := director.spawn_budget()
	var accepted := director.register_spawn(budget)
	var event_director := EventDirectorScript.new()
	event_director.set_player_count(4)
	var started := event_director.start_event("shrine_defense", 0.0, 30.0, 100, 100.0, 20.0)

	expect_true(budget > 0, "director creates threat budget")
	expect_equal(accepted, budget, "director respects available unit capacity")
	expect_true(director.active_units <= director.MAX_ACTIVE_UNITS, "director enforces active unit limit")
	expect_true(started, "event starts")
	expect_equal(event_director.active_event["reward"]["xp"], 250, "event reward scales with player count")
	expect_approx(event_director.active_event["boss"]["hp"], 205.0, "event boss HP scales with player count")
	expect_approx(event_director.active_event["boss"]["damage"], 32.0, "event boss damage scales with player count")
	expect_equal(event_director.update(31.0), "failed", "expired event fails")
	expect_equal(event_director.claim_reward(), {}, "failed event cannot grant a reward")
	var completed_director := EventDirectorScript.new()
	completed_director.set_player_count(2)
	expect_true(completed_director.start_event("portal", 0.0, 30.0, 100), "second event starts")
	expect_true(completed_director.complete_event(), "event completes")
	expect_equal(completed_director.claim_reward()["xp"], 150, "completed event grants scaled reward")
	expect_equal(completed_director.claim_reward(), {}, "event reward is granted at most once")
	director.set_player_count(2)
	expect_true(director.spawn_budget() > 0, "director updates scaling for connected players")
	return failures
