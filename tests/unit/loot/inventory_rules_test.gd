extends TestCase

const InventoryRulesScript = preload("res://shared/features/loot/inventory_rules.gd")
const LootRulesScript = preload("res://shared/features/loot/loot_rules.gd")

func run() -> Array[String]:
	expect_equal(InventoryRulesScript.normalized_capacity(100), 60, "capacity has upper limit")
	expect_true(InventoryRulesScript.can_add(23, 24), "inventory accepts item below capacity")
	expect_true(not InventoryRulesScript.can_add(24, 24), "inventory rejects item at capacity")
	expect_true(LootRulesScript.can_pick_up("friend-1", "friend-1", false), "owner can pick private loot")
	expect_true(not LootRulesScript.can_pick_up("friend-1", "friend-2", false), "other player cannot pick private loot")
	expect_true(LootRulesScript.is_expired(0.0, 60.0), "loot expires after TTL")
	return failures

