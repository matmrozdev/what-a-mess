extends RefCounted
class_name LootGenerator

static func generate_weapon(seed_value: int, family: String, rarity: String) -> Dictionary:
	return WeaponGenerator.generate(seed_value, family, rarity)

