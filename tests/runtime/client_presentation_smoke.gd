extends SceneTree

const ArenaScene = preload("res://client/features/arena/arena.tscn")

var arena: Node3D
var elapsed := 0.0
var phase := 0

func _initialize() -> void:
	arena = ArenaScene.instantiate()
	root.add_child(arena)

func _process(delta: float) -> bool:
	elapsed += delta
	if phase == 0 and elapsed >= 0.1:
		if not arena.enemy_views.has(1):
			push_error("presentation smoke did not create the default enemy view")
			quit(1)
			return true
		arena.get_node("Player").visual.play_attack()
		if arena.get_node("Player").visual.combat_visual.effect == null:
			push_error("presentation smoke did not connect player attack to CombatVisual")
			quit(1)
			return true
		var visual: Node = arena.get_node("Player").visual
		visual.set_animation("walk")
		var initial_leg_rotation: float = float(visual.get_node("left_leg").rotation.z)
		visual._process(0.1)
		if is_equal_approx(visual.get_node("left_leg").rotation.z, initial_leg_rotation):
			push_error("presentation smoke did not advance the walking leg animation")
			quit(1)
			return true
		arena.get_node("Player").visual.face_direction(Vector3.RIGHT)
		if not is_equal_approx(arena.get_node("Player").visual.rotation.y, -PI / 2.0):
			push_error("presentation smoke did not rotate player toward movement direction")
			quit(1)
			return true
		arena._on_message_received({
			"type": "enemy_spawn",
			"enemy_id": 9,
			"family": "wolf",
			"variant": "gray",
			"position": {"x": 3.0, "y": 0.8, "z": 2.0},
			"hp": 40.0,
			"max_hp": 40.0
		})
		if arena.enemy_views[9].displayed_health_ratio() != 1.0:
			push_error("presentation smoke did not initialize enemy health bar")
			quit(1)
			return true
		var enemy_view: Node = arena.enemy_views[9]
		enemy_view.set_snapshot(Vector3(4.0, 0.8, 2.0), 40.0, 40.0, "alive")
		if enemy_view.current_animation != "walk" or is_equal_approx(enemy_view.rotation.y, 0.0):
			push_error("presentation smoke did not animate and rotate a moving enemy")
			quit(1)
			return true
		enemy_view.play_attack()
		if enemy_view.current_animation != "attack":
			push_error("presentation smoke did not start enemy attack animation")
			quit(1)
			return true
		var snapshot: Dictionary = arena.enemy_views[9].presentation_snapshot()
		if not snapshot["has_ground_ring"] or snapshot["label"] != "Wolf · Gray":
			push_error("presentation smoke did not create enemy threat markers")
			quit(1)
			return true
		arena._on_message_received({
			"type": "event_state",
			"status": "active",
			"event_type": "shrine_defense",
			"objective": "Defend the shrine"
		})
		if arena.get_node("HUD/Event").text != "Event [Active] — Defend the shrine":
			push_error("presentation smoke did not render director event state")
			quit(1)
			return true
		phase = 1
	if phase == 1 and arena.enemy_views.has(9):
		arena._on_message_received({
			"type": "enemy_state",
			"enemy_id": 9,
			"position": {"x": 4.0, "y": 0.8, "z": 2.0},
			"hp": 35.0,
			"max_hp": 40.0,
			"state": "alive"
		})
		if arena.enemy_views[9].global_position.x != 4.0:
			push_error("presentation smoke did not apply enemy state position")
			quit(1)
			return true
		arena._on_message_received({
			"type": "attack_result",
			"accepted": true,
			"enemy_id": 9,
			"damage": 10.0,
			"remaining_hp": 30.0
		})
		if arena.enemy_views[9].reaction != "hit":
			push_error("presentation smoke did not trigger enemy hit reaction")
			quit(1)
			return true
		if arena.enemy_views[9].displayed_health_ratio() != 0.75:
			push_error("presentation smoke did not update enemy health bar")
			quit(1)
			return true
		phase = 2
	if phase == 2:
		arena._on_message_received({"type": "enemy_despawn", "enemy_id": 9, "reason": "defeated"})
		phase = 3
	if phase == 3 and elapsed >= 1.0:
		if arena.enemy_views.has(9):
			push_error("presentation smoke did not remove despawned enemy")
			quit(1)
			return true
		print("Client enemy presentation accepted")
		quit(0)
		return true
	if elapsed >= 3.0:
		push_error("presentation smoke timed out")
		quit(1)
		return true
	return false
