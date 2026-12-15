extends RefCounted
class_name HandshakeService

var server_protocol_version: int

func _init(protocol_version: int = NetworkProtocol.PROTOCOL_VERSION) -> void:
	server_protocol_version = protocol_version

func handle_hello(message: Dictionary) -> Dictionary:
	return HandshakeRules.validate_hello(message, server_protocol_version)

