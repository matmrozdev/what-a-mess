extends RefCounted
class_name SessionLifecycleService

const LobbyServiceScript = preload("res://server/features/session/lobby_service.gd")
const SessionStateScript = preload("res://server/features/session/session_state.gd")

const STATE_LOBBY := "lobby"
const STATE_ACTIVE := "active"
const STATE_TERMINAL := "terminal"

var state := STATE_LOBBY
var lobby: RefCounted
var session: RefCounted

func _init(session_id: String, allowed_accounts: Array[String] = []) -> void:
	lobby = LobbyServiceScript.new(allowed_accounts)
	session = SessionStateScript.new(session_id)

func join(account_id: String, player_state: Dictionary = {}) -> Dictionary:
	if state != STATE_LOBBY:
		return {"allowed": false, "reason": "session_not_in_lobby"}
	var result: Dictionary = lobby.join(account_id)
	if not bool(result.get("allowed", false)):
		return result
	if not session.add_player(account_id, player_state):
		lobby.leave(account_id)
		return {"allowed": false, "reason": "session_full"}
	return {"allowed": true, "reason": "ok", "state": state}

func start() -> Dictionary:
	if state != STATE_LOBBY:
		return {"accepted": false, "reason": "invalid_transition"}
	if lobby.members.is_empty():
		return {"accepted": false, "reason": "no_players"}
	state = STATE_ACTIVE
	return {"accepted": true, "state": state, "player_count": lobby.members.size()}

func finish(reason := "completed") -> Dictionary:
	if state != STATE_ACTIVE:
		return {"accepted": false, "reason": "invalid_transition"}
	state = STATE_TERMINAL
	return {"accepted": true, "state": state, "reason": reason}

func state_id() -> String:
	return state

func can_accept_late_join() -> bool:
	return state == STATE_LOBBY

func snapshot_for(account_id: String) -> Dictionary:
	var snapshot: Dictionary = session.snapshot_for(account_id)
	if snapshot.is_empty():
		return {}
	snapshot["session_state"] = state
	return snapshot
