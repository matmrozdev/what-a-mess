extends Node

const WebSocketClientTransportScript = preload("res://client/features/network/websocket_client.gd")

var network_transport: WebSocketClientTransport

func _ready() -> void:
	print("Co za szpont client bootstrap")
	print("Mode: desktop web prototype")
	network_transport = WebSocketClientTransportScript.new()
	add_child(network_transport)
	$Arena.configure_network(network_transport)
	var server_url := OS.get_environment("CO_ZA_SZPONT_SERVER_URL")
	if server_url.is_empty():
		server_url = "ws://127.0.0.1:8080"
	var request_id := OS.get_environment("CO_ZA_SZPONT_CLIENT_NAME")
	if request_id.is_empty():
		request_id = "local-browser"
	var account_id := OS.get_environment("CO_ZA_SZPONT_ACCOUNT_ID")
	var auth_token := OS.get_environment("CO_ZA_SZPONT_AUTH_TOKEN")
	network_transport.connect_to_server(server_url, request_id, "0.1.2", account_id, auth_token)
