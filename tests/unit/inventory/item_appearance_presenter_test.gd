extends TestCase

const PresenterScript = preload("res://client/features/inventory/item_appearance_presenter.gd")

func run() -> Array[String]:
	var metadata := {
		"type_id": "sword",
		"rarity_id": "rare",
		"appearance_seed": 42,
		"material_id": "jade",
		"silhouette_id": "long",
		"is_supported": true
	}
	var first := PresenterScript.appearance_for(metadata)
	var second := PresenterScript.appearance_for(metadata)
	expect_equal(first, second, "same metadata produces stable appearance variants")
	expect_equal(first["color_hex"], "5B8CFF", "rarity maps to a semantic appearance color")
	expect_equal(first["silhouette_id"], "long", "supported silhouette is preserved")
	expect_true(not bool(first["is_fallback"]), "supported metadata uses authored variant identifiers")
	var fallback := PresenterScript.appearance_for({"rarity_id": "unknown", "appearance_seed": 99, "is_supported": false})
	expect_equal(fallback["silhouette_id"], "base", "unknown metadata uses base silhouette fallback")
	expect_equal(fallback["material_id"], "fallback", "unknown metadata uses safe material fallback")
	expect_true(bool(fallback["is_fallback"]), "unsupported metadata is explicitly marked fallback")
	return failures
