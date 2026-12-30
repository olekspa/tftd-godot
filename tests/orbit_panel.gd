extends SceneTree
## godot --headless --path project --script ../tests/orbit_panel.gd
## Exercise the real controls with an in-memory host. No campaign, music or Earth pack required.
const Strip := preload("res://geoscape/orbit_panel.gd")
const Clock := preload("res://geoscape/geo_clock.gd")
const Prefs := preload("res://geoscape/preferences.gd")

class Host extends Node:
	var state := {"funds": 5000000, "clock": Clock.new()}
	var _dialog := Control.new()
	var _tilted := false
	var _show_places := true
	var _earth_mode := 0
	var picking := false
	var actions: Array[String] = []

	func _ready() -> void:
		_dialog.hide()
		add_child(_dialog)

	func _set_earth_mode(index: int) -> void:
		_earth_mode = index

	func _toggle_tilt() -> void:
		_tilted = not _tilted

	func _on_panel(id: String) -> void:
		actions.append(id)
		if id.begins_with("speed"):
			state.clock.speed = int(id.trim_prefix("speed"))
			state.clock.paused = false

var host := Host.new()
var panel := Strip.new()
var failures := 0
var checks := 0

func _initialize() -> void:
	run.call_deferred()

func check(ok: bool, message: String) -> void:
	checks += 1
	if not ok:
		failures += 1
		push_error("%s at %s" % [message, root.size])

func settle() -> void:
	for i in 3:
		await process_frame

func click(b: Button) -> void:
	var point := b.get_global_rect().get_center()
	for down in [true, false]:
		var event := InputEventMouseButton.new()
		event.position = point
		event.global_position = point
		event.button_index = MOUSE_BUTTON_LEFT
		event.button_mask = MOUSE_BUTTON_MASK_LEFT if down else 0
		event.pressed = down
		root.push_input(event, true)

func text_width(node: Control, value: String) -> float:
	var px := node.get_theme_font_size("font_size")
	return node.get_theme_font("font").get_string_size(value, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x

func geometry() -> void:
	var bounds := panel.get_global_rect()
	check(absf(bounds.size.x - root.size.y * .32) < 1 and absf(bounds.end.x - root.size.x) < 1, "aligned to map")
	var occupied: Array[Rect2] = []
	for node in panel.get_children():
		if not (node is Label or node is Button) or not node.visible:
			continue
		var r: Rect2 = node.get_global_rect()
		check(bounds.encloses(r), "contained " + node.name)
		check(not occupied.any(func(other): return r.intersects(other)), "overlap at " + node.name)
		occupied.append(r)
		if node is Label:
			check(text_width(node, node.text) <= r.size.x, "clipped " + node.text)
		if node is Button:
			check(r.size.y >= root.size.y * .042, "short hit region " + node.name)
			check(not node.text.is_empty() or (node.icon and node.tooltip_text), "missing glyph or description")
	for i in 6:
		var b := panel._speed_buttons[i]
		var row := panel._speed_buttons[i - i % 2]
		check(b.position.y == row.position.y and (i % 2 == 0 or b.position.x > row.position.x), "speed order")
		var margin := (b.size.x - text_width(b, b.text)) * .5
		check(margin > panel._check.size.x + panel._check.position.x - panel._speed_buttons[host.state.clock.speed].position.x,
			"checkmark crowds " + b.text)
	var clock := panel._clock_label
	check(text_width(clock, "11:11:11") == text_width(clock, "08:48:58"), "clock digits change width")
	check(text_width(panel._date_label, "Wed, 30 Sep 2048") <= panel._date_label.size.x, "long date fits")
	for action in [panel._pause_button, panel._labels_button, panel._tilt_button]:
		if not action:
			continue
		var max_width := 80. if action == panel._pause_button else 74.
		check(action.size.x <= max_width * root.size.y / 720. + 1., "action exceeds its column " + action.text)

func actions() -> void:
	var commands := ["intercept", "bases", "graphs", "ufopaedia", "options", "funding"]
	for b in panel._commands:
		click(b)
	check(host.actions == commands, "classic command order and dispatch")
	for b in panel._directions + [panel._plus, panel._minus]:
		click(b)
	check(host.actions.slice(6) == ["up", "left", "right", "down", "zoom_in", "zoom_out"], "camera dispatch")
	for i in 6:
		host.state.clock.paused = true
		click(panel._speed_buttons[i])
		check(host.state.clock.speed == i and not host.state.clock.paused, "select speed %d and resume" % i)
		check(panel._speed_buttons[i].button_pressed and panel._speed_buttons[i].get_rect().encloses(panel._check.get_rect()),
			"selected speed %d" % i)
	click(panel._pause_button)
	check(host.state.clock.paused and panel._pause_button.text == "Resume", "pause")
	click(panel._pause_button)
	check(not host.state.clock.paused and panel._pause_button.text == "Pause", "resume")
	click(panel._tilt_button)
	click(panel._labels_button)
	check(host._tilted and not host._show_places, "tilt and labels")
	host._tilted = false
	host._show_places = true
	host.state.clock.paused = true
	host.picking = true
	await settle()
	click(panel._mode_buttons[2])
	click(panel._speed_buttons[0])
	check(host._earth_mode == 2 and host.state.clock.paused, "placement allows only layer changes")
	check(not panel._tilt_button.button_pressed and panel._labels_button.button_pressed, "external toggle changes")
	host._dialog.show()
	await settle()
	click(panel._mode_buttons[1])
	check(host._earth_mode == 2 and panel._all_buttons.all(func(b): return b.disabled), "modal disables all controls")
	host._dialog.hide()
	host.picking = false
	Prefs.config.set_value("settings", "labels", false)
	await settle()
	check(panel._labels_button.disabled and not panel._labels_button.button_pressed, "respect hidden location labels")
	var desk := Node.new()
	desk.name = "CampaignDesk"
	host.add_child(desk)
	await settle()
	check(not panel.visible, "campaign desk hides panel")

func run() -> void:
	Prefs.loaded = true # Never read or write the player's preference file.
	root.add_child(host)
	panel.setup(host, false)
	host.add_child(panel)
	for size in [Vector2i(880,493), Vector2i(1280,720), Vector2i(1920,1080), Vector2i(3840,2160)]:
		root.size = size
		await settle()
		geometry()
	check(panel._mode_buttons.is_empty() and panel._plus.position.y < panel._minus.position.y,
		"standard globe has a vertical zoom control")
	panel.free()
	panel = Strip.new()
	panel.setup(host, true)
	host.add_child(panel)
	host.state.clock.seconds = 365 * 86400 + 86399
	for size in [Vector2i(1920,1080), Vector2i(3840,2160), Vector2i(1024,768), Vector2i(1280,720),
			Vector2i(2560,1440), Vector2i(1366,768), Vector2i(960,540), Vector2i(880,493), Vector2i(1280,720)]:
		root.size = size
		host.state.clock.paused = true
		await settle()
		geometry()
		for amount in [-1234567890, -9223372036854775807, 0, 5000000]:
			host.state.funds = amount
			await settle()
			var balance := panel._funds_label
			check(text_width(balance, balance.text) <= balance.size.x, "balance fits " + balance.text)
			check(absf(balance.get_rect().end.x - panel._day_label.get_rect().end.x) <= 1, "right-aligned numbers")
	check(panel._clock_label.text == "23:59:59" and panel._date_label.text == "Mon, 31 Dec 2040"
			and panel._day_label.text == "Day 366", "leap year rollover")
	check(panel._format_currency(-1234567890) == "−$1,234,567,890" and panel._format_currency(0) == "$0"
			and panel._funds_label.text == "$5,000,000" and panel._funds_title.visible, "funds grouping and sign")
	await actions()
	host.queue_free()
	await settle()
	print("Orbit panel ", checks, " checks FAILS=", failures)
	quit(1 if failures else 0)
