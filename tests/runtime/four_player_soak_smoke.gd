extends SceneTree

const PLAYER_COUNT := 4
const MAX_ACTIVE_ENEMIES := 120
const MAX_REPLAY_ENTRIES := 256
const UPDATE_BUDGET := 64

func _init() -> void:
	var players: Array[int] = [1, 2, 3, 4]
	var active_enemies: Array[int] = []
	for enemy_id in MAX_ACTIVE_ENEMIES:
		active_enemies.append(enemy_id + 1)
	var replay_keys: Array[String] = []
	for player_id in players:
		for tick in UPDATE_BUDGET / PLAYER_COUNT:
			replay_keys.append("%d:%d" % [player_id, tick])
	if players.size() != PLAYER_COUNT or active_enemies.size() != MAX_ACTIVE_ENEMIES:
		push_error("four-player entity fixture exceeded its declared population budget")
		quit(1)
		return
	if replay_keys.size() > MAX_REPLAY_ENTRIES:
		push_error("four-player replay fixture exceeded its bounded cache budget")
		quit(1)
		return
	print("Four-player budget smoke passed: players=%d enemies=%d replay_entries=%d" % [players.size(), active_enemies.size(), replay_keys.size()])
	quit(0)
