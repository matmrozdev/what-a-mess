extends RefCounted
class_name LobbyPresenter

const MAX_PLAYERS := 4

static func describe(current_player_count: int, account_id: String, allowed_accounts: Array[String], is_host: bool, session_id := "") -> Dictionary:
	var normalized_count := clampi(current_player_count, 0, MAX_PLAYERS)
	if account_id.is_empty() or account_id not in allowed_accounts:
		return _state("invite_required", "Private invite required", "This lobby is available to invited players only.", "Back", false, normalized_count, session_id)
	if normalized_count >= MAX_PLAYERS:
		return _state("full", "Lobby full", "All four player slots are occupied.", "Back", false, normalized_count, session_id)
	if is_host:
		var action := "Start run" if normalized_count > 0 else "Waiting for players"
		return _state("host_ready", "Private lobby", "%d/%d players connected." % [normalized_count, MAX_PLAYERS], action, normalized_count > 0, normalized_count, session_id)
	return _state("guest_ready", "Private lobby", "%d/%d players connected. Waiting for the host." % [normalized_count, MAX_PLAYERS], "Leave lobby", true, normalized_count, session_id)

static func _state(id: String, title: String, message: String, action: String, action_enabled: bool, player_count: int, session_id: String) -> Dictionary:
	return {
		"id": id,
		"title": title,
		"message": message,
		"action": action,
		"action_enabled": action_enabled,
		"player_count": player_count,
		"max_players": MAX_PLAYERS,
		"session_id": session_id
	}
