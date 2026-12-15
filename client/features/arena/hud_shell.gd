extends CanvasLayer

const UiTokensScript = preload("res://client/ui/ui_tokens.gd")

const LEGACY_LABELS_REPLACED_BY_WIDGETS := ["Inventory"]

const PANEL_LAYOUT := {
	"PlayerPanel": Rect2(16.0, 12.0, 944.0, 316.0),
	"LoadoutPanel": Rect2(960.0, 12.0, 304.0, 520.0),
	"HelpPanel": Rect2(16.0, 650.0, 944.0, 54.0)
}

const LABEL_STYLES := {
	"Status": {"color": UiTokensScript.PAPER, "size": 20},
	"Progress": {"color": UiTokensScript.SUN_GOLD, "size": 18},
	"Offers": {"color": UiTokensScript.FOREST_LIGHT, "size": 17},
	"Stats": {"color": UiTokensScript.SKY, "size": 15},
	"Health": {"color": UiTokensScript.EMBER, "size": 15},
	"Reward": {"color": UiTokensScript.SUN_GOLD, "size": 17},
	"Inventory": {"color": UiTokensScript.SKY, "size": 15},
	"Event": {"color": UiTokensScript.SUN_GOLD, "size": 15},
	"Effects": {"color": UiTokensScript.MUTED, "size": 14},
	"Help": {"color": UiTokensScript.PAPER, "size": 14}
}

func _ready() -> void:
	_hide_replaced_legacy_labels()
	for panel_id in PANEL_LAYOUT:
		_add_panel(str(panel_id), PANEL_LAYOUT[panel_id])
	_style_labels()

func _hide_replaced_legacy_labels() -> void:
	for label_id in LEGACY_LABELS_REPLACED_BY_WIDGETS:
		if has_node(label_id):
			get_node(label_id).visible = false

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
	var accent := ColorRect.new()
	accent.name = "Accent"
	accent.position = Vector2(0, 0)
	accent.size = Vector2(bounds.size.x, 3)
	accent.color = UiTokensScript.SUN_GOLD if panel_id != "HelpPanel" else UiTokensScript.FOREST_LIGHT
	accent.mouse_filter = Control.MOUSE_FILTER_IGNORE
	panel.add_child(accent)

func _style_labels() -> void:
	for label_id in LABEL_STYLES:
		if not has_node(label_id):
			continue
		var label: Label = get_node(label_id)
		var style: Dictionary = LABEL_STYLES[label_id]
		label.add_theme_color_override("font_color", style["color"])
		label.add_theme_color_override("font_shadow_color", UiTokensScript.SHADOW)
		label.add_theme_constant_override("shadow_offset_x", 1)
		label.add_theme_constant_override("shadow_offset_y", 2)
		label.add_theme_font_size_override("font_size", int(style["size"]))
		label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
