extends TestCase

const ReconnectStatusScript = preload("res://client/features/movement/reconnect_status.gd")

func run() -> Array[String]:
	var connected := ReconnectStatusScript.describe(ConnectionState.Value.OPEN, "")
	expect_equal(connected["id"], ReconnectStatusScript.STATUS_CONNECTED, "open transport reports connected")
	expect_true(not connected["can_retry"], "connected transport does not show retry action")

	var closed := ReconnectStatusScript.describe(ConnectionState.Value.CLOSED, "transport_closed")
	expect_equal(closed["id"], ReconnectStatusScript.STATUS_RECONNECT_AVAILABLE, "unexpected close offers reconnect")
	expect_true(closed["can_retry"], "unexpected close permits retry")

	var expired := ReconnectStatusScript.describe(ConnectionState.Value.CLOSED, "handshake_rejected:session_expired")
	expect_equal(expired["id"], ReconnectStatusScript.STATUS_SESSION_EXPIRED, "expired session gets explicit feedback")
	expect_true(not expired["can_retry"], "expired session does not retry the stale session")
	return failures
