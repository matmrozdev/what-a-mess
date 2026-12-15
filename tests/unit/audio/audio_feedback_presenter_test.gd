extends TestCase

const Presenter = preload("res://client/features/audio/audio_feedback_presenter.gd")

func run() -> Array[String]:
	var hit := Presenter.cue("ENEMY.HIT")
	expect_true(hit["available"] == false, "optional audio remains unavailable until an approved asset exists")
	expect_equal(hit["fallback"], "silent", "missing combat audio fails silently")
	expect_true(Presenter.requires_authoritative_event("enemy.death"), "enemy death cue requires authoritative presentation")
	expect_true(Presenter.requires_authoritative_event("loot.pickup"), "loot cue requires accepted authoritative pickup")
	expect_true(not Presenter.requires_authoritative_event("player.attack"), "local attack cue does not invent an authoritative result")
	expect_true(Presenter.cue("forest.ambience")["loop"], "forest ambience is the only looped slot")
	expect_equal(Presenter.cue("missing.slot")["fallback"], "silent", "unknown cue uses a safe silent fallback")
	expect_true(Presenter.is_known("director.event_terminal"), "documented terminal event cue is registered")
	expect_true(Presenter.slots().size() >= 8, "all documented MVP cue slots are registered")
	return failures
