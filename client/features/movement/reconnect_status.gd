extends RefCounted
class_name ReconnectStatus

const STATUS_CONNECTED := "connected"
const STATUS_RECONNECTING := "reconnecting"
const STATUS_RECONNECT_AVAILABLE := "reconnect_available"
const STATUS_SESSION_EXPIRED := "session_expired"
const STATUS_DISCONNECTED := "disconnected"

static func describe(connection_state: int, failure_reason: String) -> Dictionary:
	if connection_state == ConnectionState.Value.OPEN:
		return {"id": STATUS_CONNECTED, "text": "Connected", "can_retry": false}
	if connection_state == ConnectionState.Value.CONNECTING:
		return {"id": STATUS_RECONNECTING, "text": "Connecting…", "can_retry": false}
	if _is_expired_reason(failure_reason):
		return {
			"id": STATUS_SESSION_EXPIRED,
			"text": "Session expired — reconnect with a new session",
			"can_retry": false
		}
	if connection_state == ConnectionState.Value.CLOSED:
		return {"id": STATUS_RECONNECT_AVAILABLE, "text": "Disconnected — reconnect available", "can_retry": true}
	return {"id": STATUS_DISCONNECTED, "text": "Disconnected", "can_retry": true}

static func _is_expired_reason(failure_reason: String) -> bool:
	var normalized := failure_reason.to_lower()
	return normalized.contains("session_expired") or normalized.contains("expired_session")
