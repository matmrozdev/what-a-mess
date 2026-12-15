extends RefCounted
class_name ConnectionBootstrap

var client_version: String

func _init(version: String) -> void:
	client_version = version

func create_hello(request_id: String, account_id := "", auth_token := "") -> Dictionary:
	return NetworkProtocol.build_hello(client_version, request_id, account_id, auth_token)
