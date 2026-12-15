extends RefCounted
class_name NewSessionService

const CreatorRulesScript = preload("res://shared/features/creator/creator_rules.gd")

var _next_session_number := 1
var _sessions: Dictionary = {}

func start_session(account_id: String, saved_profile: Dictionary) -> Dictionary:
	if account_id.is_empty():
		return {"accepted": false, "reason": "invalid_account"}
	var session_profile := CreatorRulesScript.start_new_session(saved_profile)
	if session_profile.is_empty():
		return {"accepted": false, "reason": "invalid_profile"}
	var session_id := "session-%d" % _next_session_number
	_next_session_number += 1
	var state := {
		"session_id": session_id,
		"account_id": account_id,
		"profile": session_profile,
		"progression": {"level": 1, "xp": 0, "selected_upgrades": []},
		"player_state": "alive"
	}
	_sessions[session_id] = state
	return {"accepted": true, "session": state.duplicate(true)}

func snapshot_for(session_id: String) -> Dictionary:
	if not _sessions.has(session_id):
		return {}
	return _sessions[session_id].duplicate(true)
