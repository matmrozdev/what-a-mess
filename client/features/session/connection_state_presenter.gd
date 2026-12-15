extends RefCounted
class_name ConnectionStatePresenter

const STATE_LOADING := "loading"
const STATE_RECONNECTING := "reconnecting"
const STATE_UNAVAILABLE := "unavailable"
const STATE_EMPTY := "empty"
const STATE_ERROR := "error"
const STATE_READY := "ready"

static func describe(state: String, details := {}) -> Dictionary:
	var normalized := state.strip_edges().to_lower().replace("-", "_")
	if normalized == STATE_LOADING:
		return _state(STATE_LOADING, "Loading", "Preparing your forest run…", "Please wait", false)
	if normalized == STATE_RECONNECTING:
		return _state(STATE_RECONNECTING, "Reconnecting", "Connection interrupted. Retrying…", "Retry now", true)
	if normalized == STATE_UNAVAILABLE:
		return _state(STATE_UNAVAILABLE, "Unavailable", "This service is unavailable right now.", "Back to lobby", false)
	if normalized == STATE_EMPTY:
		return _state(STATE_EMPTY, "Nothing here yet", _detail_text(details, "There is nothing to show yet."), "Refresh", true)
	if normalized == STATE_ERROR or normalized == "server_error":
		return _state(STATE_ERROR, "Something went wrong", _detail_text(details, "The server could not complete that request."), "Retry", true)
	return _state(STATE_READY, "Ready", "", "", false)

static func _detail_text(details: Dictionary, fallback: String) -> String:
	var message := str(details.get("message", details.get("reason", ""))).strip_edges()
	return message if not message.is_empty() else fallback

static func _state(id: String, title: String, message: String, action: String, can_retry: bool) -> Dictionary:
	return {
		"id": id,
		"title": title,
		"message": message,
		"action": action,
		"can_retry": can_retry,
		"is_blocking": id != STATE_READY
	}
