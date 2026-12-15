extends TestCase

const PresenterScript = preload("res://client/features/combat/weapon_quality_presenter.gd")

func run() -> Array[String]:
	var rare := PresenterScript.describe({
		"condition": "pristine", "basic_skill": "slash", "skill_rarity": "rare"
	})
	var no_skill := PresenterScript.describe({
		"condition": "worn", "basic_skill": "", "skill_rarity": "none"
	})
	var broken := PresenterScript.describe({
		"condition": "broken", "basic_skill": "fire_bolt", "skill_rarity": "common"
	})
	var missing := PresenterScript.describe({})

	expect_equal(rare["condition_label"], "Pristine", "condition uses a readable label")
	expect_equal(rare["skill_label"], "slash", "available skill is shown by id")
	expect_true(rare["has_skill"], "generated skill is marked available")
	expect_equal(rare["warning"], "", "healthy skilled weapon has no warning")
	expect_equal(no_skill["skill_label"], "No skill", "no-skill state is explicit")
	expect_equal(no_skill["warning"], "No skill: basic attacks only", "no-skill warning explains behavior")
	expect_true(not no_skill["is_equip_blocked"], "no-skill weapon remains equippable")
	expect_equal(broken["warning"], "Broken: cannot equip", "broken state explains equip rejection")
	expect_true(broken["is_equip_blocked"], "broken state blocks equip")
	expect_equal(missing["condition_label"], "Unknown condition", "missing condition uses safe fallback")
	expect_equal(missing["skill_label"], "No skill", "missing skill uses explicit fallback")
	return failures
