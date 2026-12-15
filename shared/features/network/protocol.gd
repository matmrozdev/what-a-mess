extends RefCounted
class_name NetworkProtocol

const PROTOCOL_VERSION := 1
const MAX_MESSAGE_BYTES := 4096
const MESSAGE_HELLO := "hello"
const MESSAGE_HELLO_ACCEPTED := "hello_accepted"
const MESSAGE_HELLO_REJECTED := "hello_rejected"

static func build_hello(client_version: String, request_id: String) -> Dictionary:
	return {
		"type": MESSAGE_HELLO,
		"protocol_version": PROTOCOL_VERSION,
		"client_version": client_version,
		"request_id": request_id
	}

static func encode(message: Dictionary) -> String:
	return JSON.stringify(message)

static func decode(payload: String) -> Dictionary:
	if payload.to_utf8_buffer().size() > MAX_MESSAGE_BYTES:
		return {}
	var parsed = JSON.parse_string(payload)
	if typeof(parsed) != TYPE_DICTIONARY:
		return {}
	return parsed

static func is_supported_message(message: Dictionary) -> bool:
	return message.get("type", "") == MESSAGE_HELLO

