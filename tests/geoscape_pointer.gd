extends SceneTree
## Exercise the actual viewport, including routing over the sidebar and modal windows.
## godot --headless --path project --script ../tests/geoscape_pointer.gd

const Geo := preload("res://geoscape/geo_math.gd")
const Scene := preload("res://geoscape/geoscape.tscn")
const Navigation := preload("res://geoscape/orbit_navigation.gd")
var globe
var checks := 0
var failures := 0

func _initialize() -> void:
	_run.call_deferred()

func _check(ok: bool, description: String) -> void:
	checks += 1
	if not ok:
		failures += 1
		print("FAIL: ", description)

func _button(at: Vector2, index: MouseButton, down := true, factor := 1.0) -> void:
	var event := InputEventMouseButton.new()
	event.position = at
	event.global_position = at
	event.pressed = down
	event.button_index = index
	event.factor = factor
	if down and index == MOUSE_BUTTON_LEFT:
		event.button_mask = MOUSE_BUTTON_MASK_LEFT
	if down and index == MOUSE_BUTTON_MIDDLE:
		event.button_mask = MOUSE_BUTTON_MASK_MIDDLE
	root.push_input(event, true)
	if down and index in [MOUSE_BUTTON_WHEEL_UP, MOUSE_BUTTON_WHEEL_DOWN]:
		_button(at, index, false, factor)

func _settle_zoom() -> void:
	if not globe._navigation:
		return # The classic camera applies its wheel step immediately.
	for i in 90:
		if globe._navigation._target <= 0.0:
			return
		await process_frame
	_check(globe._navigation._target <= 0.0, "wheel easing settles")

func _move(at: Vector2, delta: Vector2, mask := MOUSE_BUTTON_MASK_LEFT) -> void:
	var event := InputEventMouseMotion.new()
	event.position = at
	event.global_position = at
	event.relative = delta
	event.button_mask = mask
	root.push_input(event, true)

func _point(at: Vector2) -> Vector3:
	var ll: Vector2 = globe.pick(at)
	return Geo.to_vector(ll.x, ll.y) if ll.is_finite() else Vector3.ZERO

func _gesture(size: Vector2i, lat: float, lon: float) -> void:
	root.size = size
	await process_frame
	globe._dist = 3.2
	globe._look_at(lat, lon)
	var start := Vector2(size.x * 0.41, size.y * 0.54)
	var end := start + Vector2(0.095, 0.045) * size.y
	var held := _point(start)
	_check(held != Vector3.ZERO, "start on the globe")
	_button(start, MOUSE_BUTTON_LEFT)
	_move(start + Vector2.ONE, Vector2.ONE)
	_check(globe._pitch == lat, "a small click motion leaves the camera still")
	_move(end, end - start - Vector2.ONE)
	_button(end, MOUSE_BUTTON_LEFT, false)
	_check(held.distance_to(_point(end)) < 0.0001, "drag follows the surface at %s" % size)
	var before := _point(end)
	_button(end, MOUSE_BUTTON_WHEEL_UP, true, 0.5)
	await _settle_zoom()
	var half_step := 1.0 + (3.2 - 1.0) * sqrt(Navigation.STEP) if globe._navigation else 3.2 * sqrt(0.9)
	_check(is_equal_approx(globe._dist, half_step), "half wheel step")
	_check(before.distance_to(_point(end)) < 0.0001, "zoom stays under cursor at %s" % size)
	_button(end, MOUSE_BUTTON_WHEEL_UP, true, 0.5)
	await _settle_zoom()
	_button(end, MOUSE_BUTTON_WHEEL_DOWN)
	await _settle_zoom()
	_check(is_equal_approx(globe._dist, 3.2) and before.distance_to(_point(end)) < 0.0001,
		"two half steps and one reverse step return to the same point")
	var sidebar := Vector2(size.x - 12, size.y * 0.45)
	var distance: float = globe._dist
	_button(sidebar, MOUSE_BUTTON_WHEEL_UP)
	await _settle_zoom()
	_check(globe._dist == distance, "sidebar owns the wheel")
	_button(start, MOUSE_BUTTON_LEFT)
	_move(end, end - start)
	_button(sidebar, MOUSE_BUTTON_LEFT, false)
	var orientation := Vector2(globe._pitch, globe._yaw)
	_move(start, start - end, 0)
	_check(orientation == Vector2(globe._pitch, globe._yaw), "release over the sidebar ends the drag")

func _edges() -> void:
	var p := Vector2(780, 540)
	for i in 30:
		_button(p, MOUSE_BUTTON_WHEEL_DOWN)
	await _settle_zoom()
	_check(is_equal_approx(globe._dist, Navigation.MAX_RANGE if globe._navigation else 6.0), "far zoom limit")
	var sky := Vector2(50, 100)
	var yaw: float = globe._yaw
	_button(sky, MOUSE_BUTTON_MIDDLE)
	_move(sky + Vector2(60, 0), Vector2(60, 0), MOUSE_BUTTON_MASK_MIDDLE)
	_check(not is_equal_approx(yaw, globe._yaw), "turn from outside the globe")
	globe.notification(MainLoop.NOTIFICATION_APPLICATION_FOCUS_OUT)
	yaw = globe._yaw
	_move(sky, Vector2(-60, 0), MOUSE_BUTTON_MASK_MIDDLE)
	_button(sky, MOUSE_BUTTON_MIDDLE, false)
	_check(yaw == globe._yaw, "focus loss cancels the gesture")
	globe._look_at(80, 359)
	_button(p, MOUSE_BUTTON_LEFT)
	_move(p + Vector2(0, 120), Vector2(0, 120))
	_button(p + Vector2(0, 120), MOUSE_BUTTON_LEFT, false)
	_check(absf(globe._pitch) <= 85.0 and is_finite(globe._yaw), "polar drag stays bounded")
	for i in 30:
		_button(p, MOUSE_BUTTON_WHEEL_UP)
	await _settle_zoom()
	_check(is_equal_approx(globe._dist, Navigation.MIN_RANGE if globe._navigation else 1.35), "near zoom limit")

func _sidebar() -> void:
	var strip = globe._orbit_panel
	if OS.get_environment("TFTD_ORBIT") == "0":
		_check(strip == null and globe._panel.visible, "explicit opt-out restores the classic panel")
		return
	_check(strip != null and strip.visible and not globe._panel.visible, "new panel is the default, even without maps")
	if not strip:
		return
	if OS.get_environment("TFTD_ORBIT") == "1":
		_check(globe._orbit != null, "Earth pack loaded for the orbital test")
	var before: float = globe._dist
	for button in [strip._minus, strip._plus]:
		var center: Vector2 = button.get_global_rect().get_center()
		_button(center, MOUSE_BUTTON_LEFT)
		_button(center, MOUSE_BUTTON_LEFT, false)
		if button == strip._minus:
			_check(globe._dist > before, "zoom out reaches the camera")
		else:
			_check(is_equal_approx(globe._dist, before), "zoom in restores the distance")
	if not globe._orbit:
		_check(strip._mode_buttons.is_empty() and not strip._tilt_button and not strip._labels_button,
			"standard globe only offers supported controls")
		return
	var labels: Button = strip._labels_button
	if not globe.Prefs.value("labels", true):
		_check(labels.disabled and not labels.button_pressed, "global label preference disables the control")
		return
	var at := labels.get_global_rect().get_center()
	var initial: bool = globe._show_places
	_button(at, MOUSE_BUTTON_LEFT)
	_button(at, MOUSE_BUTTON_LEFT, false)
	_check(globe._show_places != initial and labels.button_pressed == globe._show_places, "label control reaches the globe")
	var shortcut := InputEventKey.new()
	shortcut.keycode = KEY_L
	shortcut.pressed = true
	root.push_input(shortcut, true)
	await process_frame
	await process_frame
	_check(globe._show_places == initial and labels.button_pressed == initial, "L keeps the sidebar in sync")

func _placement() -> void:
	globe._dist = 2.25
	globe._look_at(35, 320)
	globe._begin_new_base()
	var p: Vector2 = globe._cam.unproject_position(Geo.to_vector(35, 320))
	var delta := Vector2(40, -12)
	_button(p, MOUSE_BUTTON_LEFT, false)
	_check(not globe._dialog.visible, "an unmatched release never chooses a site")
	if globe._dialog.visible:
		globe._on_dialog(globe._dialog.button_ids().back())
	_button(p, MOUSE_BUTTON_LEFT)
	_button(p, MOUSE_BUTTON_WHEEL_UP)
	_button(p, MOUSE_BUTTON_LEFT, false)
	_check(not globe._dialog.visible, "zoom with the button held does not choose a site")
	if globe._dialog.visible:
		globe._on_dialog(globe._dialog.button_ids().back())
	_button(p, MOUSE_BUTTON_WHEEL_DOWN)
	_button(p, MOUSE_BUTTON_LEFT)
	_move(p + delta, delta)
	_button(p + delta, MOUSE_BUTTON_LEFT, false)
	_check(globe.picking and not globe._dialog.visible, "rotating does not choose a site")
	_button(p + delta, MOUSE_BUTTON_LEFT)
	_move(p + delta + Vector2.ONE, Vector2.ONE)
	_button(p + delta + Vector2.ONE, MOUSE_BUTTON_LEFT, false)
	_check(globe._dialog.visible, "a click still opens the site dialog")
	await _settle_zoom()
	var distance: float = globe._dist
	_button(p, MOUSE_BUTTON_WHEEL_UP)
	await process_frame
	_check(is_equal_approx(globe._dist, distance), "a dialog blocks the wheel")
	if globe._dialog.visible:
		globe._on_dialog(globe._dialog.button_ids().back())

func _run() -> void:
	AudioServer.set_bus_mute(0, true)
	globe = Scene.instantiate()
	root.add_child(globe)
	globe.state.clock.paused = true
	root.size = Vector2i(1920, 1080)
	await process_frame
	await _placement()
	globe._end_new_base()
	await _gesture(Vector2i(1280, 720), 20, 179)
	await _gesture(Vector2i(3840, 2160), -45, 359)
	await _gesture(Vector2i(1920, 1080), 57, 5)
	await _edges()
	await _sidebar()
	globe._music.stop()
	globe._music.queue_free()
	globe.queue_free()
	await process_frame
	print("Geoscape pointer: ", checks, " checks, ", failures, " failures")
	quit(1 if failures else 0)
