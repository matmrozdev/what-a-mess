extends RefCounted
class_name ReconnectRules

static func validate_snapshot(snapshot: Dictionary, session_id: String, account_id: String) -> Dictionary:
	if snapshot.get("session_id", "") != session_id:
		return {"valid": false, "reason": "session_mismatch"}
	if snapshot.get("account_id", "") != account_id:
		return {"valid": false, "reason": "account_mismatch"}
	if not snapshot.has("player_state"):
		return {"valid": false, "reason": "missing_player_state"}
	return {"valid": true, "reason": "ok"}

