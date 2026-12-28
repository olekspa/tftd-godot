extends SceneTree
## Source-grid pixel centres, not rounded geographic landmark guesses.
const Geo := preload("res://geoscape/geo_math.gd")
const Terrain := preload("res://geoscape/orbit_terrain.gd")
const Orbit := preload("res://geoscape/orbit.gd")
const LOCATIONS := [
	[27.989583333,86.927083333,8584.],
	[11.347916667,142.202083333,-10352.],
	[-19.902083333,-173.747916667,-4066.],
	[-33.602083333,-70.160416667,3300.],
	[75.997916667,13.002083333,-1448.],
	[-18.202083333,-179.997916667,-2174.],
	[61.097916667,6.960416667,-907.],
	[40.718750000,-73.997916667,8.34375],
	[-3.068750000,37.356250000,5800.],
	[46.581250000,12.102083333,1514.],
	[-89.802083333,23.002083333,2824.],
	[89.797916667,133.002083333,-4216.],
	[12.347916667,-22.997916667,-4988.],
]
var failures := 0
var checks := 0

func check(ok: bool,label: String) -> void:
	checks += 1
	if ok: return
	push_error(label)
	failures += 1

func _initialize() -> void:
	run.call_deferred()

func run() -> void:
	if not Terrain.available(Orbit.DIRECTORY):
		print("Planetary stream not installed, global atlas fallback")
		quit()
		return
	var stream := Terrain.new()
	root.add_child(stream)
	var material := ShaderMaterial.new()
	material.shader = Orbit.SURFACE
	if not stream.setup(Orbit.DIRECTORY,material):
		push_error("Could not initialize world stream")
		quit(1)
		return
	check(stream.count()==0,"no overview allocations for disk pages")
	for site in LOCATIONS:
		stream.focus(Geo.to_vector(site[0],site[1]),1.07)
		var limit := Time.get_ticks_msec()+4000
		while not stream.settled() and Time.get_ticks_msec()<limit:
			stream.advance(.08)
			OS.delay_msec(3)
			await process_frame
		check(stream.settled() and stream.failures()==0,"load pages "+str(site))
		check(stream.count()<=Terrain.CAPACITY,"bounded cache")
		var z := stream.sample_height(site[0],site[1],-99999.,1.)
		check(absf(z-site[2])<.2,"wrong elevation %.4f for %s" % [z,site])
		check(stream.sample_height(site[0],site[1],12.,0.)==12.,"global blend endpoint")
		if site[1]<-179.:
			check(is_equal_approx(stream.sample_height(site[0],-180.,0.,1.),stream.sample_height(site[0],180.,0.,1.)),"date line is periodic")
			check(absf(stream.sample_height(site[0],-179.999999,0.,1.)-stream.sample_height(site[0],179.999999,0.,1.))<1.,"guard samples join across date line")
	var uploads := stream.uploads
	for i in 8:
		stream.focus(Geo.to_vector(12.347916667,-22.997916667),1.2)
		stream.advance(.05)
	check(stream.uploads==uploads,"stationary frames reuse pages")
	for i in 120: stream.focus(Geo.to_vector(0.,i*3.),1.1)
	stream.focus(Vector3.FORWARD,3.)
	check(stream.settled(),"cancel streaming after zoom-out")
	# Leave the scene with a pending disk operation. The worker must stop.
	stream.focus(Geo.to_vector(41.,139.),1.15)
	stream.queue_free()
	await process_frame
	await process_frame
	print("PLANET ",checks," checks, ",uploads," uploads, FAILS=",failures)
	quit(1 if failures else 0)
