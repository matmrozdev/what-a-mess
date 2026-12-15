extends RefCounted
class_name ConnectionState

enum Value {
	DISCONNECTED,
	CONNECTING,
	OPEN,
	CLOSED
}

static func is_open(state: Value) -> bool:
	return state == Value.OPEN

