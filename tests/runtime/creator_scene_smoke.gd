extends SceneTree

const CreatorPanelScript = preload("res://client/features/creator/creator_panel.gd")

func _init() -> void:
	var panel := CreatorPanelScript.new()
	root.add_child(panel)
	await process_frame
	assert(panel.select_class("mage"), "creator accepts a supported class")
	assert(panel.select_cosmetic("forest_guard"), "creator accepts a cosmetic")
	panel.set_display_name("Ada")
	var profile := panel.current_profile()
	assert(profile.get("display_name") == "Ada", "creator trims and stores display name")
	assert(profile.get("class_id") == "mage", "creator stores selected class")
	assert(profile.get("cosmetic_id") == "forest_guard", "creator stores selected cosmetic")
	assert(panel.confirm_selection(), "valid creator selection can be confirmed")
	panel.set_display_name("")
	assert(not panel.confirm_selection(), "invalid creator selection is rejected")
	print("Creator scene accepted")
	quit(0)
