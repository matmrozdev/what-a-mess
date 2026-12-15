extends SceneTree

const WebSocketClientTransportScript = preload("res://client/features/network/websocket_client.gd")

var client: WebSocketClientTransport
var elapsed := 0.0
var finished := false

func _initialize() -> void:
	client = WebSocketClientTransportScript.new()
	root.add_child(client)
	client.connected.connect(_on_connected)
	client.connection_failed.connect(_on_connection_failed)
	var result := client.connect_to_server(
		"ws://127.0.0.1:8080",
		"runtime-smoke",
		"0.1.2",
		OS.get_environment("CO_ZA_SZPONT_ACCOUNT_ID"),
		OS.get_environment("CO_ZA_SZPONT_AUTH_TOKEN")
	)
	if result != OK:
		push_error("client connect call failed: %s" % result)
		quit(1)

func _process(delta: float) -> bool:
	if finished:
		return false
	elapsed += delta
	if elapsed >= 5.0:
		push_error("websocket smoke timed out")
		quit(1)
	return false

func _on_connected(handshake: Dictionary) -> void:
	if handshake.get("accepted", false):
		print("WebSocket smoke handshake accepted")
		finished = true
		quit(0)

func _on_connection_failed(reason: String) -> void:
	push_error("WebSocket smoke handshake failed: %s" % reason)
	finished = true
	quit(1)
