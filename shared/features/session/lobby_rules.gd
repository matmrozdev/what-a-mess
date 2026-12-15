extends RefCounted
class_name LobbyRules

const MAX_PLAYERS := 4

static func can_join(current_player_count: int, account_id: String, allowed_accounts: Array[String]) -> Dictionary:
	if account_id.is_empty() or account_id not in allowed_accounts:
		return {"allowed": false, "reason": "account_not_allowed"}
	if current_player_count >= MAX_PLAYERS:
		return {"allowed": false, "reason": "room_full"}
	return {"allowed": true, "reason": "ok"}

