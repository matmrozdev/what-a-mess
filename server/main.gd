extends SceneTree

const MovementServerScript = preload("res://server/features/movement/movement_server.gd")

var server: MovementServer

func _initialize() -> void:
	server = MovementServerScript.new()
	var port := int(OS.get_environment("CO_ZA_SZPONT_PORT"))
	if port <= 0:
		port = 8080
	server.port = port
	root.add_child(server)
	print("Co za szpont server listening on port %d" % port)
