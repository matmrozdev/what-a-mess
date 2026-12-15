extends RefCounted
class_name LobbyService

var allowed_accounts: Array[String]
var members: Array[String] = []

func _init(accounts: Array[String] = []) -> void:
	allowed_accounts = accounts.duplicate()

func join(account_id: String) -> Dictionary:
	if account_id in members:
		return {"allowed": false, "reason": "already_joined"}
	var result := LobbyRules.can_join(members.size(), account_id, allowed_accounts)
	if result["allowed"]:
		members.append(account_id)
	return result

func leave(account_id: String) -> bool:
	if account_id not in members:
		return false
	members.erase(account_id)
	return true

