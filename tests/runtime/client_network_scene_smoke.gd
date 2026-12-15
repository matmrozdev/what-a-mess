extends SceneTree

const ClientScene = preload("res://client/main.tscn")

var elapsed := 0.0
var first_client: Node
var second_client: Node

func _initialize() -> void:
	first_client = ClientScene.instantiate()
	second_client = ClientScene.instantiate()
	root.add_child(first_client)
	root.add_child(second_client)

func _process(delta: float) -> bool:
	elapsed += delta
	if elapsed < 2.0:
		return false
	var first_has_remote := first_client.has_node("Arena/Players/RemotePlayer_2")
	var second_has_remote := second_client.has_node("Arena/Players/RemotePlayer_1")
	if not first_has_remote or not second_has_remote:
		push_error("network scene smoke did not create both remote player views")
		quit(1)
		return true
	print("Network scene remote player presentation accepted")
	quit(0)
	return true
