extends RefCounted
## Original 24-unit line icons. Rasterize once at the actual control size, so the
## player needs neither an installed icon font nor an editor import step.
const STROKES := {
	"intercept": '<circle cx="12" cy="12" r="8"/><path d="M12 1.5v5M12 17.5v5M1.5 12h5M17.5 12h5"/><circle cx="12" cy="12" r="1.6" fill="white" stroke="none"/>',
	"bases": '<path d="M3 15v-1a9 9 0 0 1 18 0v1ZM8 15v-1a4 4 0 0 1 8 0v1M12 5V2M2 19q2.5-2 5 0t5 0 5 0 5 0"/>',
	"graphs": '<rect x="2.5" y="12" width="4" height="8" rx="1"/><rect x="10" y="4" width="4" height="16" rx="1"/><rect x="17.5" y="8" width="4" height="12" rx="1"/>',
	"ufopaedia": '<path d="M12 6Q7.5 3 2 4.6V19Q7.5 17.4 12 20.4Q16.5 17.4 22 19V4.6Q16.5 3 12 6V20.4"/>',
	"options": '<circle cx="12" cy="12" r="3.4"/><path d="M19.4 9.9 20.0 10.4 21.9 10.6 21.9 13.4 20.0 13.6 19.4 14.1 18.7 15.7 18.8 16.6 20.0 18.0 18.0 20.0 16.6 18.8 15.7 18.7 14.1 19.4 13.6 20.0 13.4 21.9 10.6 21.9 10.4 20.0 9.9 19.4 8.3 18.7 7.4 18.8 6.0 20.0 4.0 18.0 5.2 16.6 5.3 15.7 4.6 14.1 4.0 13.6 2.1 13.4 2.1 10.6 4.0 10.4 4.6 9.9 5.3 8.3 5.2 7.4 4.0 6.0 6.0 4.0 7.4 5.2 8.3 5.3 9.9 4.6 10.4 4.0 10.6 2.1 13.4 2.1 13.6 4.0 14.1 4.6 15.7 5.3 16.6 5.2 18.0 4.0 20.0 6.0 18.8 7.4 18.7 8.3Z"/>',
	"funding": '<ellipse cx="12" cy="6" rx="8.5" ry="3.4"/><path d="M3.5 6v11.6a8.5 3.4 0 0 0 17 0V6M3.5 11.8a8.5 3.4 0 0 0 17 0"/>',
	"pause": '<path stroke-width="4" d="M7.5 5v14M16.5 5v14"/>',
	"resume": '<path stroke-width="2.5" fill="white" d="M6 4l13 8-13 8Z"/>',
	"check": '<path stroke-width="3" d="m4 12 5.5 5.5L20 6.5"/>',
	"tilt": '<path d="m2 15 7-10h12l-4 10Zm0 4h15l5-10"/>',
	"labels": '<path d="M2.3 12s3.5-7 9.7-7 9.7 7 9.7 7-3.5 7-9.7 7-9.7-7-9.7-7Z"/><circle cx="12" cy="12" r="3.3"/>',
	"zoom_in": '<path stroke-width="2.4" d="M4 12h16M12 4v16"/>',
	"zoom_out": '<path stroke-width="2.4" d="M4 12h16"/>',
	"up": '<path stroke-width="3" d="m4 16 8-8 8 8"/>',
	"down": '<path stroke-width="3" d="m4 8 8 8 8-8"/>',
	"left": '<path stroke-width="3" d="m16 4-8 8 8 8"/>',
	"right": '<path stroke-width="3" d="m8 4 8 8-8 8"/>',
}

const GLOBE := """
<svg xmlns="http://www.w3.org/2000/svg" width="56" height="56" viewBox="0 0 56 56">
  <defs>
    <radialGradient id="ocean" cx="34%" cy="22%" r="83%">
      <stop stop-color="#73b8fb"/><stop offset="0.48" stop-color="#3a77c3"/><stop offset="1" stop-color="#193869"/>
    </radialGradient>
  </defs>
  <circle cx="28" cy="28" r="26" fill="url(#ocean)"/>
  <g transform="rotate(18 28 28)" fill="none" stroke="#c2e7ff" stroke-width="1.4" opacity="0.84">
    <circle cx="28" cy="28" r="25.5"/>
    <ellipse cx="28" cy="28" rx="13.2" ry="25.5"/>
    <path d="M28 2.5v51M2.5 28h51M6.5 14q21.5 6.5 43 0M6.5 42q21.5-6.5 43 0"/>
  </g>
</svg>"""

static func texture(id: String, pixels: int) -> ImageTexture:
	var svg: String = GLOBE if id == "globe" else (
		'<svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24">' +
		'<g fill="none" stroke="white" stroke-linecap="round" stroke-linejoin="round" stroke-width="1.8">' +
		STROKES[id] + '</g></svg>')
	var img := Image.new()
	var base := 56.0 if id == "globe" else 24.0
	var result := img.load_svg_from_string(svg, maxf(1., ceilf(2. * pixels / base)))
	if result != OK:
		push_error("Could not draw GeoScape icon " + id)
		return null
	img.resize(maxi(1, pixels), maxi(1, pixels), Image.INTERPOLATE_LANCZOS)
	return ImageTexture.create_from_image(img)
