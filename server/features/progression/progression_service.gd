extends RefCounted
class_name ProgressionService

var session_xp := 0
var players: Dictionary = {}
var upgrade_pool: Array[String] = ["damage", "attack_speed", "max_hp", "movement_speed"]
var session_seed: int

func _init(seed_value: int) -> void:
	session_seed = seed_value

func register_player(account_id: String) -> void:
	if players.has(account_id):
		return
	players[account_id] = {
		"level": 1,
		"xp": 0,
		"offers": [],
		"selected_upgrades": []
	}

func restore_player(account_id: String, snapshot: Dictionary) -> bool:
	if account_id.is_empty() or not players.has(account_id) or snapshot.is_empty():
		return false
	var level := maxi(int(snapshot.get("level", 1)), 1)
	var xp := maxi(int(snapshot.get("xp", 0)), 0)
	var selected: Array[String] = []
	for upgrade_id in snapshot.get("selected_upgrades", []):
		var normalized := str(upgrade_id)
		if normalized in upgrade_pool and normalized not in selected:
			selected.append(normalized)
	players[account_id]["level"] = level
	players[account_id]["xp"] = xp
	players[account_id]["selected_upgrades"] = selected
	players[account_id]["offers"] = []
	session_xp = maxi(session_xp, xp)
	return true

func snapshot_for(account_id: String) -> Dictionary:
	if not players.has(account_id):
		return {}
	var state: Dictionary = players[account_id]
	return {
		"level": int(state.get("level", 1)),
		"xp": int(state.get("xp", 0)),
		"selected_upgrades": state.get("selected_upgrades", []).duplicate()
	}

func grant_shared_xp(amount: int) -> Array[String]:
	var gained := maxi(amount, 0)
	session_xp += gained
	var leveled_accounts: Array[String] = []
	for account_id in players:
		players[account_id]["xp"] = session_xp
		var next_level := ProgressionRules.level_after_xp(players[account_id]["level"], session_xp)
		if next_level > players[account_id]["level"]:
			players[account_id]["level"] = next_level
			players[account_id]["offers"] = ProgressionRules.upgrade_offers(
				session_seed, account_id, next_level, upgrade_pool
			)
			leveled_accounts.append(account_id)
	return leveled_accounts

func choose_upgrade(account_id: String, upgrade_id: String) -> bool:
	if not players.has(account_id):
		return false
	var offers: Array = players[account_id]["offers"]
	if upgrade_id not in offers:
		return false
	players[account_id]["selected_upgrades"].append(upgrade_id)
	players[account_id]["offers"] = []
	return true

func state_for(account_id: String) -> Dictionary:
	return players.get(account_id, {}).duplicate(true)

func reset_runtime(accounts: Array[String]) -> void:
	session_xp = 0
	for account_id in accounts:
		if not players.has(account_id):
			continue
		players[account_id] = {
			"level": 1,
			"xp": 0,
			"offers": [],
			"selected_upgrades": []
		}
