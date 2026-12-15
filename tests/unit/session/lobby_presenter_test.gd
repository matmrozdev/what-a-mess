extends TestCase

const PresenterScript = preload("res://client/features/session/lobby_presenter.gd")

func run() -> Array[String]:
	var host := PresenterScript.describe(1, "friend-1", ["friend-1", "friend-2"], true, "session-1")
	var guest := PresenterScript.describe(2, "friend-2", ["friend-1", "friend-2"], false, "session-1")
	var denied := PresenterScript.describe(1, "stranger", ["friend-1"], false)
	var full := PresenterScript.describe(4, "friend-1", ["friend-1"], true)
	var empty_host := PresenterScript.describe(0, "friend-1", ["friend-1"], true)

	expect_equal(host["id"], "host_ready", "allowlisted host sees a ready lobby state")
	expect_equal(host["action"], "Start run", "host can start with a connected player")
	expect_true(host["action_enabled"], "host start action is enabled")
	expect_equal(host["session_id"], "session-1", "session identity is preserved")
	expect_equal(guest["id"], "guest_ready", "allowlisted guest sees a guest lobby state")
	expect_true(str(guest["message"]).contains("2/4"), "guest sees bounded player count")
	expect_equal(denied["id"], "invite_required", "non-invited account receives invite-only state")
	expect_true(not denied["action_enabled"], "invite rejection cannot start a run")
	expect_equal(full["id"], "full", "full lobby has a stable state")
	expect_equal(full["player_count"], 4, "full lobby reports the cap")
	expect_equal(empty_host["action"], "Waiting for players", "empty host lobby does not offer a premature start")
	return failures
