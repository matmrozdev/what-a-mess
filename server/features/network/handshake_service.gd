extends RefCounted
class_name HandshakeService

var server_protocol_version: int
var allowed_accounts: Dictionary

func _init(protocol_version: int = NetworkProtocol.PROTOCOL_VERSION, accounts: Dictionary = {}) -> void:
	server_protocol_version = protocol_version
	allowed_accounts = accounts.duplicate()

func handle_hello(message: Dictionary) -> Dictionary:
	return HandshakeRules.validate_hello(message, server_protocol_version, allowed_accounts)
