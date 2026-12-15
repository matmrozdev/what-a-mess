extends RefCounted
class_name SpawnDirector

const MAX_ACTIVE_UNITS := 120
const SPAWN_MARGIN := 1.0
const FIRST_WAVE_DELAY_SECONDS := 10.0
const POPULATION_STEP_SECONDS := 20.0

var elapsed_seconds := 0.0
var active_units := 0
var threat_budget := 0
var player_count := 1

func _init(players := 1) -> void:
	player_count = SessionRules.normalize_player_count(players)

func tick(delta: float) -> void:
	elapsed_seconds += maxf(delta, 0.0)
	threat_budget = int(elapsed_seconds / POPULATION_STEP_SECONDS)

func set_player_count(count: int) -> void:
	player_count = SessionRules.normalize_player_count(count)

func spawn_budget() -> int:
	if elapsed_seconds < FIRST_WAVE_DELAY_SECONDS:
		return 0
	var player_multiplier := ScalingRules.spawn_budget_multiplier(player_count)
	# The budget represents the desired total population, not a per-tick spawn count.
	# This prevents the director from spawning one more enemy every process interval
	# after the desired population has already been reached.
	var desired_population := maxi(1, 1 + int(threat_budget * player_multiplier))
	return clampi(desired_population - active_units, 0, MAX_ACTIVE_UNITS - active_units)

func register_spawn(count: int) -> int:
	var accepted := clampi(count, 0, MAX_ACTIVE_UNITS - active_units)
	active_units += accepted
	return accepted

func register_despawn(count: int) -> void:
	active_units = maxi(0, active_units - maxi(count, 0))

func spawn_position(slot: int) -> Vector3:
	# Spawn on one of the four arena walls so enemies visibly enter the arena.
	var offset := float((absi(slot) * 7) % 39) - 19.0
	match absi(slot) % 4:
		0:
			return Vector3(MovementRules.ARENA_HALF_EXTENT - SPAWN_MARGIN, 1.0, offset)
		1:
			return Vector3(-MovementRules.ARENA_HALF_EXTENT + SPAWN_MARGIN, 1.0, offset)
		2:
			return Vector3(offset, 1.0, MovementRules.ARENA_HALF_EXTENT - SPAWN_MARGIN)
		_:
			return Vector3(offset, 1.0, -MovementRules.ARENA_HALF_EXTENT + SPAWN_MARGIN)
