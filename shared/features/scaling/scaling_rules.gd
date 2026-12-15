extends RefCounted
class_name ScalingRules

const SPAWN_BUDGET_PER_EXTRA_PLAYER := 0.75
const ENEMY_HP_PER_EXTRA_PLAYER := 0.15
const BOSS_HP_PER_EXTRA_PLAYER := 0.35
const BOSS_DAMAGE_PER_EXTRA_PLAYER := 0.20
const EVENT_REWARD_PER_EXTRA_PLAYER := 0.50

static func spawn_budget_multiplier(player_count: int) -> float:
	return 1.0 + SPAWN_BUDGET_PER_EXTRA_PLAYER * _extra_players(player_count)

static func enemy_hp_multiplier(player_count: int) -> float:
	return 1.0 + ENEMY_HP_PER_EXTRA_PLAYER * _extra_players(player_count)

static func boss_hp_multiplier(player_count: int) -> float:
	return 1.0 + BOSS_HP_PER_EXTRA_PLAYER * _extra_players(player_count)

static func boss_damage_multiplier(player_count: int) -> float:
	return 1.0 + BOSS_DAMAGE_PER_EXTRA_PLAYER * _extra_players(player_count)

static func boss_profile(base_hp: float, base_damage: float, player_count: int) -> Dictionary:
	var normalized_players := SessionRules.normalize_player_count(player_count)
	return {
		"player_count": normalized_players,
		"hp": maxf(base_hp, 0.0) * boss_hp_multiplier(normalized_players),
		"damage": maxf(base_damage, 0.0) * boss_damage_multiplier(normalized_players)
	}

static func event_reward_for_players(base_reward: int, player_count: int) -> int:
	if base_reward <= 0:
		return 0
	return maxi(1, roundi(float(base_reward) * (1.0 + EVENT_REWARD_PER_EXTRA_PLAYER * _extra_players(player_count))))

static func xp_per_kill_multiplier(player_count: int) -> float:
	return 1.0 / spawn_budget_multiplier(player_count)

static func xp_reward_for_kill(base_xp: int, player_count: int) -> int:
	if base_xp <= 0:
		return 0
	return maxi(1, roundi(float(base_xp) * xp_per_kill_multiplier(player_count)))

static func _extra_players(player_count: int) -> int:
	return SessionRules.normalize_player_count(player_count) - SessionRules.MIN_PLAYERS
