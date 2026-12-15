extends RefCounted
class_name HandshakeRules

const REASON_INVALID_MESSAGE := "invalid_message"
const REASON_UNSUPPORTED_PROTOCOL := "unsupported_protocol"
const REASON_INVALID_CLIENT_VERSION := "invalid_client_version"
const REASON_INVALID_CREDENTIALS := "invalid_credentials"

static func validate_hello(message: Dictionary, server_protocol_version: int, allowed_accounts: Dictionary = {}) -> Dictionary:
	if not NetworkProtocol.is_supported_message(message):
		return _rejected(REASON_INVALID_MESSAGE)
	if message.get("protocol_version", -1) != server_protocol_version:
		return _rejected(REASON_UNSUPPORTED_PROTOCOL)
	if not _is_valid_string(message.get("client_version", ""), 1, 32):
		return _rejected(REASON_INVALID_CLIENT_VERSION)
	if not _is_valid_string(message.get("request_id", ""), 1, 64):
		return _rejected(REASON_INVALID_MESSAGE)
	if not allowed_accounts.is_empty():
		var raw_account_id: Variant = message.get("account_id", "")
		var raw_auth_token: Variant = message.get("auth_token", "")
		if not _is_valid_string(raw_account_id, 1, 64) or not _is_valid_string(raw_auth_token, 1, 256):
			return _rejected(REASON_INVALID_CREDENTIALS)
		var account_id: String = raw_account_id
		var auth_token: String = raw_auth_token
		if not allowed_accounts.has(account_id) or allowed_accounts[account_id] != auth_token:
			return _rejected(REASON_INVALID_CREDENTIALS)
	var accepted := {
		"accepted": true,
		"type": NetworkProtocol.MESSAGE_HELLO_ACCEPTED,
		"protocol_version": server_protocol_version,
		"request_id": message["request_id"]
	}
	if message.has("account_id"):
		accepted["account_id"] = message["account_id"]
	return accepted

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
