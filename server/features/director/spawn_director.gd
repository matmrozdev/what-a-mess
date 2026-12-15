extends RefCounted
class_name SpawnDirector

const MAX_ACTIVE_UNITS := 120

var elapsed_seconds := 0.0
var active_units := 0
var threat_budget := 0
var player_count := 1

func _init(players := 1) -> void:
	player_count = SessionRules.normalize_player_count(players)

func tick(delta: float) -> void:
	elapsed_seconds += maxf(delta, 0.0)
	threat_budget = int(elapsed_seconds / 10.0) + player_count

func set_player_count(count: int) -> void:
	player_count = SessionRules.normalize_player_count(count)

func spawn_budget() -> int:
	var player_multiplier := ScalingRules.spawn_budget_multiplier(player_count)
	var desired := maxi(1, int(threat_budget * player_multiplier))
	return mini(desired, MAX_ACTIVE_UNITS - active_units)

func register_spawn(count: int) -> int:
	var accepted := clampi(count, 0, MAX_ACTIVE_UNITS - active_units)
	active_units += accepted
	return accepted

func register_despawn(count: int) -> void:
	active_units = maxi(0, active_units - maxi(count, 0))
