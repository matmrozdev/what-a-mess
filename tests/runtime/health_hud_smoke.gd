extends SceneTree

const HealthHudPresenterScript = preload("res://client/features/session/health_hud_presenter.gd")

func _init() -> void:
	var snapshot := HealthHudPresenterScript.snapshot_from_message({"hp": 0, "max_hp": 100, "state": "downed", "tokens": 1}, 100.0, 100.0, "alive", 0)
	var text := HealthHudPresenterScript.format_health(snapshot)
	if not text.contains("HP: 0/100") or not text.contains("State: Downed") or not text.contains("Revive tokens: 1"):
		push_error("health HUD smoke did not render authoritative downed state")
		quit(1)
		return
	print("Health HUD downed transition presentation accepted")
	quit(0)
