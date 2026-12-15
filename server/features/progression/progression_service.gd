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
