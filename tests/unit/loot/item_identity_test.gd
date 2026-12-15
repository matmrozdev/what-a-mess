extends TestCase

const IdentityScript = preload("res://shared/features/loot/item_identity.gd")

func run() -> Array[String]:
	var item := {"seed": 42, "family": "sword", "rarity": "rare", "affixes": ["damage", "max_hp"]}
	var first := IdentityScript.presentation_metadata(item)
	var second := IdentityScript.presentation_metadata(item)
	expect_equal(first, second, "same server-owned item fields produce stable metadata")
	expect_equal(first["type_id"], "sword", "item type is preserved")
	expect_equal(first["rarity_id"], "rare", "rarity is preserved")
	expect_equal(first["affix_ids"], ["damage", "max_hp"], "affixes are copied as presentation identity")
	expect_equal(first["appearance_seed"], 42, "appearance remains tied to server seed")
	expect_true(bool(first["is_supported"]), "known item identity is supported")
	var unknown := IdentityScript.presentation_metadata({"seed": 1, "type": "axe", "rarity": "unknown"})
	expect_true(not bool(unknown["is_supported"]), "unknown type or rarity is marked unsupported")
	return failures
