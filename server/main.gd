extends SceneTree

const WebSocketServerTransportScript = preload("res://server/features/network/websocket_server.gd")

var server: WebSocketServerTransport

func _initialize() -> void:
	server = WebSocketServerTransportScript.new()
	root.add_child(server)
	var port := int(OS.get_environment("CO_ZA_SZPONT_PORT"))
	if port <= 0:
		port = 8080
	var result := server.start(port)
	if result != OK:
		push_error("Unable to start server: %s" % result)
		quit(1)
		return
	print("Co za szpont server listening on port %d" % port)

