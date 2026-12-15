extends RefCounted
class_name ScalingRules

const SPAWN_BUDGET_PER_EXTRA_PLAYER := 0.75
const ENEMY_HP_PER_EXTRA_PLAYER := 0.15
const BOSS_HP_PER_EXTRA_PLAYER := 0.35

static func spawn_budget_multiplier(player_count: int) -> float:
	return 1.0 + SPAWN_BUDGET_PER_EXTRA_PLAYER * _extra_players(player_count)

static func enemy_hp_multiplier(player_count: int) -> float:
	return 1.0 + ENEMY_HP_PER_EXTRA_PLAYER * _extra_players(player_count)

static func boss_hp_multiplier(player_count: int) -> float:
	return 1.0 + BOSS_HP_PER_EXTRA_PLAYER * _extra_players(player_count)

static func xp_per_kill_multiplier(player_count: int) -> float:
	return 1.0 / spawn_budget_multiplier(player_count)

static func _extra_players(player_count: int) -> int:
	return SessionRules.normalize_player_count(player_count) - SessionRules.MIN_PLAYERS

