extends SceneTree

const BalanceFixturesScript = preload("res://shared/features/scaling/balance_fixtures.gd")

func _init() -> void:
	var solo := BalanceFixturesScript.profile_for_players(1)
	var party := BalanceFixturesScript.profile_for_players(4)
	if not BalanceFixturesScript.is_valid_profile(solo) or not BalanceFixturesScript.is_valid_profile(party):
		_fail("balance profiles are valid for solo and four-player runs")
		return
	if int(solo["expected_waves"]) != 120 or int(party["planned_xp"]) != 7680:
		_fail("two-hour projections match the documented fixture")
		return
	print("MVP balance fixture accepted")
	quit()

func _fail(message: String) -> void:
	push_error(message)
	quit(1)
