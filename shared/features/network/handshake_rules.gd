extends RefCounted
class_name HandshakeRules

const REASON_INVALID_MESSAGE := "invalid_message"
const REASON_UNSUPPORTED_PROTOCOL := "unsupported_protocol"
const REASON_INVALID_CLIENT_VERSION := "invalid_client_version"

static func validate_hello(message: Dictionary, server_protocol_version: int) -> Dictionary:
	if not NetworkProtocol.is_supported_message(message):
		return _rejected(REASON_INVALID_MESSAGE)
	if message.get("protocol_version", -1) != server_protocol_version:
		return _rejected(REASON_UNSUPPORTED_PROTOCOL)
	if not _is_valid_string(message.get("client_version", ""), 1, 32):
		return _rejected(REASON_INVALID_CLIENT_VERSION)
	if not _is_valid_string(message.get("request_id", ""), 1, 64):
		return _rejected(REASON_INVALID_MESSAGE)
	return {
		"accepted": true,
		"type": NetworkProtocol.MESSAGE_HELLO_ACCEPTED,
		"protocol_version": server_protocol_version,
		"request_id": message["request_id"]
	}

static func _rejected(reason: String) -> Dictionary:
	return {
		"accepted": false,
		"type": NetworkProtocol.MESSAGE_HELLO_REJECTED,
		"reason": reason
	}

static func _is_valid_string(value: Variant, min_length: int, max_length: int) -> bool:
	if typeof(value) != TYPE_STRING:
		return false
	var length: int = value.length()
	return length >= min_length and length <= max_length
