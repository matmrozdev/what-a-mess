extends RefCounted
class_name BalanceFixtures

const RUN_DURATION_SECONDS := 7200
const WAVE_INTERVAL_SECONDS := 60
const EXPECTED_WAVES := RUN_DURATION_SECONDS / WAVE_INTERVAL_SECONDS
const BASE_ENEMY_HP := 35.0
const BASE_KILL_XP := 25
const BASE_ENEMIES_PER_WAVE := 1
const PLANNING_KILLS_PER_PLAYER_PER_WAVE := 2

static func profile_for_players(player_count: int) -> Dictionary:
	var normalized_players := SessionRules.normalize_player_count(player_count)
	var planned_kills := EXPECTED_WAVES * PLANNING_KILLS_PER_PLAYER_PER_WAVE * normalized_players
	return {
		"duration_seconds": RUN_DURATION_SECONDS,
		"wave_interval_seconds": WAVE_INTERVAL_SECONDS,
		"expected_waves": EXPECTED_WAVES,
		"player_count": normalized_players,
		"base_enemy_hp": BASE_ENEMY_HP,
		"scaled_enemy_hp": BASE_ENEMY_HP * ScalingRules.enemy_hp_multiplier(normalized_players),
		"base_kill_xp": BASE_KILL_XP,
		"scaled_kill_xp": ScalingRules.xp_reward_for_kill(BASE_KILL_XP, normalized_players),
		"planned_kills": planned_kills,
		"planned_xp": planned_kills * ScalingRules.xp_reward_for_kill(BASE_KILL_XP, normalized_players)
	}

static func is_valid_profile(profile: Dictionary) -> bool:
	return int(profile.get("duration_seconds", 0)) == RUN_DURATION_SECONDS \
		and int(profile.get("wave_interval_seconds", 0)) == WAVE_INTERVAL_SECONDS \
		and int(profile.get("expected_waves", 0)) == EXPECTED_WAVES \
		and int(profile.get("player_count", 0)) >= SessionRules.MIN_PLAYERS \
		and int(profile.get("player_count", 0)) <= SessionRules.MAX_PLAYERS \
		and float(profile.get("scaled_enemy_hp", 0.0)) >= BASE_ENEMY_HP \
		and int(profile.get("scaled_kill_xp", 0)) > 0
