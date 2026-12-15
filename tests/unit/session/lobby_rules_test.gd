extends TestCase

const LobbyRulesScript = preload("res://shared/features/session/lobby_rules.gd")

func run() -> Array[String]:
	var allowed := LobbyRulesScript.can_join(1, "friend-1", ["friend-1", "friend-2"])
	var denied := LobbyRulesScript.can_join(1, "stranger", ["friend-1", "friend-2"])
	var full := LobbyRulesScript.can_join(4, "friend-2", ["friend-1", "friend-2"])

	expect_true(allowed["allowed"], "allowlisted account can join")
	expect_true(not denied["allowed"], "unknown account cannot join")
	expect_equal(denied["reason"], "account_not_allowed", "unknown account reason")
	expect_equal(full["reason"], "room_full", "full room reason")
	return failures

