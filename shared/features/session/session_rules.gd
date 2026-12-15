extends RefCounted
class_name SessionRules

const MIN_PLAYERS := 1
const MAX_PLAYERS := 4
const BASE_RECONNECT_PROTECTION_SECONDS := 15.0
const SOLO_REVIVE_DELAY_SECONDS := 5.0
const TOKEN_REGENERATION_INTERVAL_SECONDS := 180.0
const TEAM_REVIVE_HP_FRACTION := 0.5

static func normalize_player_count(player_count: int) -> int:
	return clampi(player_count, MIN_PLAYERS, MAX_PLAYERS)

static func token_capacity(player_count: int) -> int:
	return normalize_player_count(player_count)

static func reconnect_protection_seconds() -> float:
	return BASE_RECONNECT_PROTECTION_SECONDS

static func solo_revive_delay_seconds() -> float:
	return SOLO_REVIVE_DELAY_SECONDS

static func team_revive_hp_fraction() -> float:
	return TEAM_REVIVE_HP_FRACTION

static func token_regeneration_interval_seconds() -> float:
	return TOKEN_REGENERATION_INTERVAL_SECONDS
