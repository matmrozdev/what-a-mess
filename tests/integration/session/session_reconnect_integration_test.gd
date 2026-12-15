extends TestCase

const LobbyServiceScript = preload("res://server/features/session/lobby_service.gd")
const SessionStateScript = preload("res://server/features/session/session_state.gd")

func run() -> Array[String]:
	var lobby := LobbyServiceScript.new(["friend-1"])
	var session := SessionStateScript.new("session-1")
	var joined := lobby.join("friend-1")
	var stranger := lobby.join("stranger")
	var added := session.add_player("friend-1", {"level": 4, "hp": 80, "state": "downed"})
	var snapshot := session.snapshot_for("friend-1")

	expect_true(joined["allowed"], "friend joins allowlisted lobby")
	expect_true(not stranger["allowed"], "stranger is rejected")
	expect_true(added, "player is added to session")
	expect_equal(snapshot["player_state"]["level"], 4, "snapshot preserves player state")
	expect_true(session.mark_disconnected("friend-1"), "disconnect is recorded")
	expect_true(session.reconnect("friend-1", snapshot), "matching snapshot reconnects")
	expect_equal(session.snapshot_for("friend-1")["player_state"]["state"], "downed", "reconnect does not reset downed state")
	return failures
