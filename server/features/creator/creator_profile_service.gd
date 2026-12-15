extends RefCounted
class_name CreatorProfileService

const CreatorRulesScript = preload("res://shared/features/creator/creator_rules.gd")
const PersistenceServiceScript = preload("res://server/features/persistence/persistence_service.gd")

const ALLOWED_COSMETICS := ["blue_hood", "red_cloak", "forest_guard"]

var persistence: RefCounted

func _init(persistence_path := PersistenceServiceScript.DEFAULT_STORAGE_PATH) -> void:
	persistence = PersistenceServiceScript.new(persistence_path)

func save_profile(account_id: String, display_name: String, class_id: String, cosmetic_id: String) -> Dictionary:
	var profile := CreatorRulesScript.create_profile(display_name, class_id, cosmetic_id)
	if account_id.is_empty() or profile.is_empty():
		return {"accepted": false, "reason": "invalid_profile"}
	if cosmetic_id not in ALLOWED_COSMETICS:
		return {"accepted": false, "reason": "invalid_cosmetic"}
	var snapshot: Dictionary = persistence.load_account_snapshot(account_id)
	snapshot["account_id"] = account_id
	snapshot["creator_profile"] = profile
	if not persistence.save_account_snapshot(account_id, snapshot):
		return {"accepted": false, "reason": "persistence_unavailable"}
	return {"accepted": true, "profile": profile.duplicate(true)}

func load_profile(account_id: String) -> Dictionary:
	if account_id.is_empty():
		return {}
	var snapshot: Dictionary = persistence.load_account_snapshot(account_id)
	var profile: Dictionary = snapshot.get("creator_profile", {})
	if profile.is_empty() or not _is_valid_saved_profile(profile):
		return {}
	return profile.duplicate(true)

func _is_valid_saved_profile(profile: Dictionary) -> bool:
	return CreatorRulesScript.is_valid_name(str(profile.get("display_name", ""))) \
		and CreatorRulesScript.is_valid_class(str(profile.get("class_id", ""))) \
		and str(profile.get("cosmetic_id", "")) in ALLOWED_COSMETICS
