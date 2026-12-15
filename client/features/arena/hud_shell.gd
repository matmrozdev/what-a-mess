extends CanvasLayer

const UiTokensScript = preload("res://client/ui/ui_tokens.gd")

const PANEL_LAYOUT := {
	"PlayerPanel": Rect2(16.0, 12.0, 944.0, 316.0),
	"LoadoutPanel": Rect2(960.0, 12.0, 304.0, 520.0),
	"HelpPanel": Rect2(16.0, 650.0, 944.0, 54.0)
}

func _ready() -> void:
	for panel_id in PANEL_LAYOUT:
		_add_panel(str(panel_id), PANEL_LAYOUT[panel_id])

func _add_panel(panel_id: String, bounds: Rect2) -> void:
	var panel := Panel.new()
	panel.name = panel_id
	panel.position = bounds.position
	panel.size = bounds.size
	panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	panel.z_index = -1
	var style := StyleBoxFlat.new()
	style.bg_color = UiTokensScript.PANEL["background_color"]
	style.border_color = UiTokensScript.PANEL["border_color"]
	style.set_border_width_all(UiTokensScript.PANEL["border_width"])
	style.set_corner_radius_all(UiTokensScript.PANEL["corner_radius"])
	style.content_margin_left = UiTokensScript.SPACING["md"]
	style.content_margin_top = UiTokensScript.SPACING["sm"]
	style.content_margin_right = UiTokensScript.SPACING["md"]
	style.content_margin_bottom = UiTokensScript.SPACING["sm"]
	panel.add_theme_stylebox_override("panel", style)
	add_child(panel)
