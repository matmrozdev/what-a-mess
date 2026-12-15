extends RefCounted
class_name LootRules

const TTL_SECONDS := 60.0

static func is_expired(created_at: float, now: float) -> bool:
	return now >= created_at + TTL_SECONDS

static func can_pick_up(owner_account_id: String, account_id: String, is_public: bool) -> bool:
	return is_public or owner_account_id.is_empty() or owner_account_id == account_id

