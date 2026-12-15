extends RefCounted
class_name ReviveService

var players: Dictionary = {}
var tokens := 0
var session_ended := false

func register_player(account_id: String, player_count: int, hp: float) -> void:
	if players.has(account_id):
		return
	players[account_id] = {
		"state": DeathRules.STATE_ALIVE,
		"hp": maxf(hp, 0.0),
		"max_hp": maxf(hp, 0.0),
		"downed_at": -1.0
	}
	tokens = maxi(tokens, SessionRules.token_capacity(player_count))

func down_player(account_id: String, now: float) -> bool:
	if not players.has(account_id) or players[account_id]["state"] != DeathRules.STATE_ALIVE:
		return false
	players[account_id]["state"] = DeathRules.STATE_DOWNED
	players[account_id]["downed_at"] = now
	return true

func revive_by_teammate(reviver_id: String, target_id: String) -> bool:
	if reviver_id == target_id or tokens <= 0 or not players.has(target_id):
		return false
	if players[target_id]["state"] != DeathRules.STATE_DOWNED:
		return false
	tokens -= 1
	_restore(target_id)
	return true

func update_solo(now: float) -> void:
	if players.size() != 1:
		return
	var account_id: String = players.keys()[0]
	if players[account_id]["state"] != DeathRules.STATE_DOWNED:
		return
	if now < players[account_id]["downed_at"] + SessionRules.solo_revive_delay_seconds():
		return
	if tokens > 0:
		tokens -= 1
		_restore(account_id)
	else:
		session_ended = true

func _restore(account_id: String) -> void:
	players[account_id]["state"] = DeathRules.STATE_ALIVE
	players[account_id]["hp"] = players[account_id]["max_hp"] * SessionRules.team_revive_hp_fraction()
	players[account_id]["downed_at"] = -1.0

