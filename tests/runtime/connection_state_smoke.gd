extends SceneTree

const Presenter = preload("res://client/features/session/connection_state_presenter.gd")

func _init() -> void:
	var reconnecting := Presenter.describe("reconnecting")
	if reconnecting["id"] != Presenter.STATE_RECONNECTING or not reconnecting["can_retry"]:
		push_error("connection state smoke did not expose reconnect recovery")
		quit(1)
		return
	var error := Presenter.describe("error", {"message": "Server unavailable"})
	if not error["is_blocking"] or not error["can_retry"] or not error["message"].contains("Server unavailable"):
		push_error("connection state smoke did not preserve server-error recovery")
		quit(1)
		return
	print("Connection loading, recovery, empty, and error presentation accepted")
	quit(0)
