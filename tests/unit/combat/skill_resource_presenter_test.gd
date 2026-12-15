extends TestCase

const Presenter = preload("res://client/features/combat/skill_resource_presenter.gd")

func run() -> Array[String]:
	var snapshot := Presenter.snapshot_from_message({
		"weapon_id": "staff",
		"skill_id": "fire_bolt",
		"key_binding": "Q",
		"cooldown": 2.0,
		"cooldown_remaining": 0.5,
		"resource": 3,
		"resource_max": 10,
		"ready": false
	})
	var formatted := Presenter.format_loadout(snapshot)
	expect_true(formatted.contains("Weapon: Staff") and formatted.contains("Skill: Fire Bolt"), "loadout identifies weapon and skill")
	expect_true(formatted.contains("Key: Q") and formatted.contains("Cooldown: 0.5/2"), "cooldown and key binding remain readable")
	expect_true(formatted.contains("Resource: 3/10") and formatted.contains("Not ready"), "resource and readiness remain explicit")
	var fallback := Presenter.snapshot_from_message({}, {"weapon_id": "sword", "skill_id": "slash"})
	expect_true(Presenter.format_loadout(fallback).contains("Weapon: Sword"), "missing optional fields use safe fallback")
	return failures
