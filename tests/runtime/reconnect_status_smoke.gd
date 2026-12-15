extends SceneTree

const ReconnectStatusScript = preload("res://client/features/movement/reconnect_status.gd")

func _init() -> void:
	var retry := ReconnectStatusScript.describe(ConnectionState.Value.CLOSED, "transport_closed")
	if retry["id"] != ReconnectStatusScript.STATUS_RECONNECT_AVAILABLE:
		push_error("reconnect status smoke did not expose a retry state")
		quit(1)
		return
	var expired := ReconnectStatusScript.describe(ConnectionState.Value.CLOSED, "handshake_rejected:session_expired")
	if expired["id"] != ReconnectStatusScript.STATUS_SESSION_EXPIRED:
		push_error("reconnect status smoke did not expose expired-session feedback")
		quit(1)
		return
	print("Reconnect status and expired-session feedback accepted")
	quit(0)
