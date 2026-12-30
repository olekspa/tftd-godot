extends Control
## High-resolution version of the 64 x 200 campaign panel. Keep the same right edge
## and sequence as the classic controls without scaling a low-resolution canvas.

const GeoClock := preload("res://geoscape/geo_clock.gd")
const Prefs := preload("res://geoscape/preferences.gd")
const Icons := preload("res://geoscape/orbit_icons.gd")

const COMMANDS := [
	["intercept", "Intercept", "Choose a craft to intercept a target"],
	["bases", "Bases", "Manage bases and personnel"],
	["graphs", "Graphs", "View activity and finances (G)"],
	["ufopaedia", "UFOpaedia", "Browse the research archive"],
	["options", "Options", "Game options and saved games (Esc)"],
	["funding", "Funding", "View sponsoring countries and contributions"],
]
const LAYERS := [
	["Orbit", "Satellite view (O to cycle views)"],
	["Seabed", "Show the ocean floor (O to cycle views)"],
	["Chart", "Check campaign coastlines (O to cycle views)"],
]
const DIRECTIONS := ["up", "left", "right", "down"]
const DESIGN_HEIGHT := 720.0
const INSET := 14.0
const WIDTH := 202.0
const ROW := 40.0
const FACE := Color("343d59")
const INK := Color("f5f6ff")
const SECONDARY := Color("b9c2d9")
const DISABLED := Color("8b95ad")
const SELECTED := Color("bdcaff")
const DARK := Color("111b38")
const GOLD := Color("ffdc89")

var host: Node
var _commands: Array[Button] = []
var _mode_buttons: Array[Button] = []
var _speed_buttons: Array[Button] = []
var _directions: Array[Button] = []
var _all_buttons: Array[Button] = []
var _pause_button: Button
var _tilt_button: Button
var _labels_button: Button
var _minus: Button
var _plus: Button
var _rotate_title: Label
var _zoom_title: Label
var _funds_title: Label
var _funds_label: Label
var _clock_label: Label
var _date_label: Label
var _day_label: Label
var _check: TextureRect
var _globe: TextureRect
var _regular: Font
var _semibold: Font
var _backdrop := GradientTexture2D.new()
var _ui_scale := 0.0
var _last_seconds := -1
var _last_funds: Variant
var _last_paused: Variant
var _pause_icons: Array[Texture2D] = []


func setup(parent_geo: Node, with_layers: bool) -> void:
	host = parent_geo
	name = "OrbitPanel"
	set_anchors_and_offsets_preset(Control.PRESET_RIGHT_WIDE)
	mouse_filter = Control.MOUSE_FILTER_STOP
	_regular = _face(400)
	_semibold = _face(600)
	_build(with_layers)


func _ready() -> void:
	get_viewport().size_changed.connect(_resize_panel)
	_resize_panel()
	_sync_state()


func _face(weight: int) -> Font:
	var system := SystemFont.new()
	system.font_names = PackedStringArray(["Segoe UI", "Helvetica Neue", "Inter"])
	system.font_weight = weight
	var face := FontVariation.new()
	face.base_font = system
	face.opentype_features = {TextServerManager.get_primary_interface().name_to_tag("tnum"): 1}
	return face


func _build(with_layers: bool) -> void:
	_backdrop.gradient = Gradient.new()
	_backdrop.gradient.colors = PackedColorArray([Color("222b44"), Color("111624")])
	_backdrop.fill_to = Vector2.DOWN
	for item in COMMANDS:
		var b := _button(item[0], item[1], item[2])
		b.alignment = HORIZONTAL_ALIGNMENT_LEFT
		_commands.append(b)

	_funds_title = _label("Funds", SECONDARY)
	_funds_label = _label("", INK, true)
	_clock_label = _label("", INK)
	_clock_label.add_theme_font_override("font", _regular)
	_date_label = _label("", SECONDARY)
	_day_label = _label("", SECONDARY, true)
	_day_label.mouse_filter = Control.MOUSE_FILTER_STOP
	_day_label.tooltip_text = "Day of the year"
	_pause_button = _button("pause", "Pause", "Pause or resume time (Space)")
	for i in GeoClock.SPEEDS.size():
		var caption: String = GeoClock.SPEEDS[i][0]
		var b := _button("speed%d" % i, caption, "Advance %s per tick and resume" % caption.to_lower(), true)
		_speed_buttons.append(b)
	_check = _picture()

	if with_layers:
		for i in LAYERS.size():
			_mode_buttons.append(_button("layer%d" % i, LAYERS[i][0], LAYERS[i][1], true))
	else:
		_rotate_title = _label("Rotate", SECONDARY)
		_zoom_title = _label("Zoom", SECONDARY)
		_rotate_title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		_zoom_title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_globe = _picture()
	for id in DIRECTIONS:
		_directions.append(_button(id, "", "Rotate %s or drag the globe" % id))
	_minus = _button("zoom_out", "", "Zoom out (scroll down)")
	_plus = _button("zoom_in", "", "Zoom in (scroll up)")
	if with_layers:
		_tilt_button = _button("tilt", "Tilt", "Tilt the view (T or right-drag)", true)
		_labels_button = _button("labels", "Labels", "", true)


func _button(id: String, caption: String, hint: String, toggle := false) -> Button:
	var b := Button.new()
	b.name = id
	b.text = caption
	b.tooltip_text = hint
	b.toggle_mode = toggle
	# Keep Space and the direction keys assigned to the campaign after a click.
	b.focus_mode = Control.FOCUS_NONE
	b.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	b.add_theme_font_override("font", _semibold)
	b.pressed.connect(_activate.bind(id))
	add_child(b)
	_all_buttons.append(b)
	return b


func _label(caption: String, tint: Color, right := false) -> Label:
	var label := Label.new()
	label.text = caption
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	if right:
		label.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	label.add_theme_color_override("font_color", tint)
	label.add_theme_font_override("font", _semibold)
	label.clip_text = true
	add_child(label)
	return label


func _picture() -> TextureRect:
	var picture := TextureRect.new()
	picture.mouse_filter = Control.MOUSE_FILTER_IGNORE
	picture.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	add_child(picture)
	return picture


func _px(value: float) -> int:
	return roundi(value * _ui_scale)


func _rect(x: float, y: float, w: float, h: float) -> Rect2:
	# Round the two edges, not the size. Adjacent segments share a pixel boundary.
	var start := Vector2(_px(x), _px(y))
	return Rect2(start, Vector2(_px(x + w), _px(y + h)) - start)


func _place(node: Control, x: float, y: float, w: float, h: float, font_size := 0.) -> void:
	var bounds := _rect(x, y, w, h)
	if font_size > 0:
		node.add_theme_font_size_override("font_size", maxi(1, _px(font_size)))
	node.position = bounds.position
	# Label recomputes line metrics at the end of the frame. A synchronous
	# shrink would clamp its height to the previous font's minimum.
	if node is Label:
		node.set_deferred("size", bounds.size)
	else:
		node.size = bounds.size


func _resize_panel() -> void:
	var height := get_viewport_rect().size.y
	if height <= 0 or is_equal_approx(_ui_scale, height / DESIGN_HEIGHT):
		return # The right anchor handles width-only changes.
	offset_left = -height * .32
	_ui_scale = height / DESIGN_HEIGHT
	for i in _commands.size():
		var b := _commands[i]
		b.icon = Icons.texture(b.name, _px(20))
		b.add_theme_constant_override("h_separation", _px(12))
		_style(b, Color.TRANSPARENT, 8., Color("c6d3ff"), _px(13))
		_place(b, INSET, INSET + ROW * i, WIDTH, ROW, 16.)

	_place(_funds_title, 18, 266, 43, 25, 13.)
	_fit_funds()
	_place(_clock_label, 17, 296, 115, 38, 27.)
	_place(_date_label, 18, 336, 132, 22, 12.5)
	_place(_day_label, 151, 336, 61, 22, 12.5)
	_pause_icons = [Icons.texture("pause", _px(14)), Icons.texture("resume", _px(14))]
	_pause_button.icon = _pause_icons[int(host.state.clock.paused)]
	_icon_action(_pause_button, _rect(132, 299, 80, 33), "Resume")
	_check.texture = Icons.texture("check", _px(12))
	for i in _speed_buttons.size():
		var b := _speed_buttons[i]
		_style(b)
		_place(b, INSET + (i % 2) * 104, 372 + (i / 2) * 41, 98, 35, 14.)
	_place_check()

	for i in _mode_buttons.size():
		var b := _mode_buttons[i]
		_style(b, Color.TRANSPARENT, 7.)
		_place(b, 16 + i * 66, 522, 66, 32, 12.5)
	if _mode_buttons.is_empty():
		_place(_rotate_title, INSET, 530, 120, 24, 13.)
		_place(_zoom_title, 142, 530, 74, 24, 13.)

	_globe.texture = Icons.texture("globe", _px(54))
	_place(_globe, 47, 608, 54, 54)
	var center := Vector2(74, 635)
	var axes := [Vector2.UP, Vector2.LEFT, Vector2.RIGHT, Vector2.DOWN]
	for i in _directions.size():
		var b := _directions[i]
		var at: Vector2 = center + axes[i] * 43.
		b.icon = Icons.texture(b.name, _px(18))
		b.icon_alignment = HORIZONTAL_ALIGNMENT_CENTER
		_style(b, Color.TRANSPARENT, 16., GOLD)
		_place(b, at.x - 17, at.y - 17, 34, 34)
	for b in [_minus, _plus]:
		b.icon = Icons.texture(b.name, _px(17))
		b.icon_alignment = HORIZONTAL_ALIGNMENT_CENTER
		_style(b, Color.TRANSPARENT, 7.)
		if _mode_buttons.is_empty():
			_place(b, 142, 575 if b == _plus else 635, 74, 60)
		else:
			_place(b, 142 if b == _minus else 179, 575, 37, 36)
	if _tilt_button:
		for b in [_tilt_button, _labels_button]:
			b.icon = Icons.texture(b.name, _px(16))
			_icon_action(b, _rect(142, 617 if b == _tilt_button else 659, 74, 36), b.text)
	queue_redraw()


func _icon_action(b: Button, bounds: Rect2, widest: String) -> void:
	# Reserve the icon and the longer caption in both states. A wider fallback
	# font can use some of the side padding without moving the button.
	var px := maxi(1, _px(12.5))
	var gap := _px(4)
	var width := _semibold.get_string_size(widest, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x
	var space := bounds.size.x - width - b.icon.get_width() - gap
	_style(b, FACE, 8., INK, clampi(floori(space * .5), 0, _px(7)))
	b.add_theme_constant_override("h_separation", gap)
	b.add_theme_font_size_override("font_size", px)
	b.position = bounds.position
	b.size = bounds.size


func _box(fill: Color, radius: float, inset := 0, raised := false) -> StyleBoxFlat:
	var box := StyleBoxFlat.new()
	box.bg_color = fill
	box.set_corner_radius_all(_px(radius))
	box.corner_detail = 12
	box.set_content_margin_all(0.)
	box.content_margin_left = inset
	box.content_margin_right = inset
	if raised:
		box.border_width_top = maxi(1, _px(.65))
		box.border_color = fill.lightened(.14)
		box.shadow_color = Color(0., 0., 0., .22)
		box.shadow_offset = Vector2(0, _px(1.))
		box.shadow_size = maxi(1, _px(1.))
	return box


func _style(b: Button, fill := FACE, radius := 8., icon_tint := INK, inset := 0) -> void:
	var raised := fill.a > 0
	b.add_theme_stylebox_override("normal", _box(fill, radius, inset, raised))
	b.add_theme_stylebox_override("hover", _box(Color("495573"), radius, inset, raised))
	b.add_theme_stylebox_override("disabled", _box(Color(fill, fill.a * .46), radius, inset))
	var pressed := SELECTED if b.toggle_mode else Color("202944")
	b.add_theme_stylebox_override("pressed", _box(pressed, radius, inset, b.toggle_mode))
	b.add_theme_stylebox_override("hover_pressed", _box(pressed.lightened(.12) if b.toggle_mode else pressed, radius, inset))
	for state in ["", "hover_", "pressed_", "hover_pressed_", "disabled_"]:
		var tint := DARK if b.toggle_mode and "pressed" in state else INK
		if state == "disabled_":
			tint = DISABLED
		b.add_theme_color_override("font_" + state + "color", tint)
		if state != "":
			b.add_theme_color_override("icon_" + state + "color", tint)
	b.add_theme_color_override("icon_normal_color", icon_tint)


func _draw() -> void:
	draw_texture_rect(_backdrop, Rect2(Vector2.ZERO, size), false)
	draw_rect(Rect2(0, 0, 1, size.y), Color("46506b"))
	var rule := maxi(1, _px(.65))
	draw_style_box(_box(FACE, 11., 0, true), _rect(INSET, INSET, WIDTH, ROW * _commands.size()))
	for i in range(1, _commands.size()):
		draw_rect(Rect2(_px(59), _px(INSET + ROW * i), _px(144), rule), Color("4a5470"))
	draw_rect(Rect2(_px(INSET), _px(503), _px(WIDTH), rule), Color("3c455f"))
	if _mode_buttons.is_empty():
		draw_style_box(_box(FACE, 8., 0, true), _rect(142, 575, 74, 120))
		draw_rect(Rect2(_px(154), _px(635), _px(50), rule), Color("586382"))
	else:
		draw_style_box(_box(Color("0e1322"), 9.), _rect(INSET, 520, WIDTH, 36))
		for x in [82, 148]:
			draw_rect(Rect2(_px(x), _px(530), rule, _px(16)), Color("424b64"))
		draw_style_box(_box(FACE, 8., 0, true), _rect(142, 575, 74, 36))
		draw_rect(Rect2(_px(179), _px(584), rule, _px(18)), Color("586382"))
	var center := Vector2(_px(74), _px(635))
	draw_circle(center, _px(60), Color("2a334c"), true, -1., true)
	draw_arc(center, _px(59.5), 0, TAU, 128, Color("49536e"), rule, true)
	draw_circle(center, _px(29), Color("101929"), true, -1., true)


func _process(_delta: float) -> void:
	_sync_state()


func _sync_state() -> void:
	visible = not host.has_node("CampaignDesk")
	if not visible or _pause_icons.is_empty():
		return
	# The host creates its dialog immediately after attaching this panel.
	var blocked: bool = host._dialog != null and host._dialog.visible
	var labels_allowed := bool(Prefs.value("labels", true))
	for b in _all_buttons:
		var locked: bool = blocked or (host.picking and b not in _mode_buttons) or (b == _labels_button and not labels_allowed)
		if b.disabled != locked:
			b.disabled = locked
			b.mouse_default_cursor_shape = Control.CURSOR_ARROW if locked else Control.CURSOR_POINTING_HAND
	var state = host.state
	if state.funds != _last_funds:
		_last_funds = state.funds
		_funds_label.text = _format_currency(state.funds)
		_funds_label.add_theme_color_override("font_color", Color("ffab9f") if state.funds < 0 else INK)
		_fit_funds()
	var clock = state.clock
	if clock.seconds != _last_seconds:
		_last_seconds = clock.seconds
		var c: Dictionary = clock.now()
		_clock_label.text = "%02d:%02d:%02d" % [c.hour, c.minute, c.second]
		_date_label.text = "%s, %d %s %04d" % [GeoClock.WEEKDAYS[c.weekday].left(3), c.day,
			GeoClock.MONTHS[c.month - 1].left(3), c.year]
		_day_label.text = "Day %03d" % (c.day_of_year + 1)
	if clock.paused != _last_paused:
		_last_paused = clock.paused
		_pause_button.text = "Resume" if clock.paused else "Pause"
		_pause_button.icon = _pause_icons[int(clock.paused)]
		_clock_label.add_theme_color_override("font_color", GOLD if clock.paused else INK)
	for i in _speed_buttons.size():
		_speed_buttons[i].set_pressed_no_signal(i == clock.speed)
	for i in _mode_buttons.size():
		_mode_buttons[i].set_pressed_no_signal(i == host._earth_mode)
	if _tilt_button:
		_tilt_button.set_pressed_no_signal(host._tilted)
		_labels_button.set_pressed_no_signal(labels_allowed and host._show_places)
		_labels_button.tooltip_text = "Show or hide place names (L)" if labels_allowed else "Enable location labels in Options → Settings"
	_place_check()


func _place_check() -> void:
	if host.state.clock.speed < 0 or host.state.clock.speed >= _speed_buttons.size():
		_check.hide()
		return
	_check.show()
	var speed: Button = _speed_buttons[host.state.clock.speed]
	_check.modulate = DISABLED if speed.disabled else DARK
	_check.size = Vector2.ONE * _px(12)
	_check.position = speed.position + Vector2(_px(6), roundf((speed.size.y - _check.size.y) * .5))


func _format_currency(amount: int) -> String:
	var digits := str(amount).trim_prefix("-")
	var result := ""
	while digits.length() > 3:
		result = "," + digits.right(3) + result
		digits = digits.left(-3)
	return ("−$" if amount < 0 else "$") + digits + result


func _fit_funds() -> void:
	# Give exceptionally long balances the full line before reducing type.
	var px := maxi(1, _px(16))
	var text := _funds_label.text
	_funds_title.visible = _semibold.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x <= _px(148)
	var x := 64 if _funds_title.visible else 18
	var width := _px(212) - _px(x)
	while px > 1 and _semibold.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x > width:
		px -= 1
	_funds_label.add_theme_font_size_override("font_size", px)
	_place(_funds_label, x, 266, 212 - x, 25)


func _activate(id: String) -> void:
	if host._dialog.visible or host.has_node("CampaignDesk"):
		return
	if id.begins_with("layer"):
		host._set_earth_mode(int(id.trim_prefix("layer")))
	elif not host.picking:
		match id:
			"pause": host.state.clock.paused = not host.state.clock.paused
			"tilt": host._toggle_tilt()
			"labels": host._show_places = not host._show_places
			_: host._on_panel(id)
	_sync_state()
