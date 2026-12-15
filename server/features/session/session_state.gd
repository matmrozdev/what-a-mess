extends RefCounted
class_name SessionState

var session_id: String
var players: Dictionary = {}

func _init(id: String) -> void:
	session_id = id

func add_player(account_id: String, player_state: Dictionary) -> bool:
	if players.has(account_id) or players.size() >= LobbyRules.MAX_PLAYERS:
		return false
	players[account_id] = {
		"account_id": account_id,
		"player_state": player_state.duplicate(true),
		"connected": true
	}
	return true

func mark_disconnected(account_id: String) -> bool:
	if not players.has(account_id):
		return false
	players[account_id]["connected"] = false
	return true

func snapshot_for(account_id: String) -> Dictionary:
	if not players.has(account_id):
		return {}
	return {
		"session_id": session_id,
		"account_id": account_id,
		"player_state": players[account_id]["player_state"].duplicate(true)
	}

func reconnect(account_id: String, snapshot: Dictionary) -> bool:
	var validation := ReconnectRules.validate_snapshot(snapshot, session_id, account_id)
	if not validation["valid"] or not players.has(account_id):
		return false
	players[account_id]["player_state"] = snapshot["player_state"].duplicate(true)
	players[account_id]["connected"] = true
	return true

