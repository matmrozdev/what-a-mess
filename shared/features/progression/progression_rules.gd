extends RefCounted
class_name ProgressionRules

static func level_after_xp(current_level: int, total_xp: int) -> int:
	return XpRules.level_from_total_xp(maxi(total_xp, 0))

static func offer_seed(session_seed: int, account_id: String, level: int) -> int:
	return session_seed + hash(account_id) + level * 7919

static func upgrade_offers(session_seed: int, account_id: String, level: int, pool: Array[String], count := 3) -> Array[String]:
	if pool.is_empty():
		return []
	var generator := RandomNumberGenerator.new()
	generator.seed = offer_seed(session_seed, account_id, level)
	var candidates := pool.duplicate()
	var offers: Array[String] = []
	while not candidates.is_empty() and offers.size() < count:
		var index := generator.randi_range(0, candidates.size() - 1)
		offers.append(candidates[index])
		candidates.remove_at(index)
	return offers

