extends RefCounted
class_name RunResetService

func reset_run(
		combat_service: RefCounted,
		progression_service: RefCounted,
		inventory_service: RefCounted,
		event_director: RefCounted,
		account_ids: Array[String]
	) -> Dictionary:
	combat_service.reset_runtime()
	progression_service.reset_runtime(account_ids)
	inventory_service.reset_world_runtime()
	event_director.reset_runtime()
	return {
		"accepted": true,
		"state": "lobby",
		"accounts_reset": account_ids.duplicate()
	}
