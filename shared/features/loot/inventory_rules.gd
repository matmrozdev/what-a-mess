extends RefCounted
class_name InventoryRules

const DEFAULT_CAPACITY := 24
const MAX_CAPACITY := 60

static func normalized_capacity(requested: int) -> int:
	return clampi(requested, 1, MAX_CAPACITY)

static func can_add(item_count: int, capacity: int) -> bool:
	return item_count < normalized_capacity(capacity)

