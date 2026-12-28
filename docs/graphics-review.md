# Reviewing the graphics preview

This fork keeps the upstream game as the starting point. The `graphics` branch combines the orbital renderer, model inspection tool and an opt-in base room. It includes neither game data nor a generated model or Earth library. The ordinary upstream installer is unchanged.

## Visual review

Open the [side-by-side gallery](https://github.com/olekspa/tftd-godot/tree/review-media) to see the changes before building. The gallery lives on an independent branch so its images and videos stay out of the source diffs.

| Captures | Scope |
| --- | --- |
| [Zoom demonstration](https://github.com/olekspa/tftd-godot/tree/review-media/pointer) | Identical input on the stock globe, with overlays for the cursor and the projected surface point. |
| [Air Lock](https://github.com/olekspa/tftd-godot/tree/review-media/room) | Both Blender variants from the same three cameras. |
| [Orbital comparisons](https://github.com/olekspa/tftd-godot/tree/review-media/orbit) and [navigation videos](https://github.com/olekspa/tftd-godot/tree/review-media/motion) | Optional Earth renderer with local data. See [imagery and relief credits](geoscape-orbit.md#source-imagery-and-relief). |
| [Model studies](https://github.com/olekspa/tftd-godot/tree/review-media/models) and [unit comparisons](https://github.com/olekspa/tftd-godot/tree/review-media/units) | Development work outside this source preview. These models require separate review. |

## Independent contributions

| Branch | What to review | Requirements |
| --- | --- | --- |
| [Geoscape pointer](https://github.com/rothmich/tftd-godot/pull/1) | Zoom towards the pointer, drag a geographic point, preserve base-site clicks and block input over dialogs. | Stock Godot and the usual game data. Independent of the orbital renderer. |
| [Mesh audit](https://github.com/rothmich/tftd-godot/pull/2) | Inspect exported geometry, with per-file hashes, isolated fixtures and optional strict validation. | Python and NumPy. No game installation needed. |
| [Air Lock](https://github.com/rothmich/tftd-godot/pull/4) | Compare the original and lined dive pool with the same camera. Check that animated doors, water and crew markers retain their transforms. | Blender for generation, Godot for the comparison. |
| [Orbital Geoscape](https://github.com/olekspa/tftd-godot/tree/preview/orbital-geoscape) | Switch between satellite, exposed seafloor and rules views. Review streaming and the original globe fallback separately. | Standard Godot 4.6.3, a 64-bit Python environment and optional NASA and NOAA source downloads. |
| [PowerShell build](https://github.com/rothmich/tftd-godot/pull/3) | Keep the Godot API version in one argument when configuring CMake. | Documentation only. |

The orbital branch and pointer PR both edit the Geoscape camera. The preview implements pointer navigation with additional tilt, interpolation and elevation sampling. Do not stack those two changes without reconciling the camera code.

## Reproduce the checks

1. Follow the [source build](../README.md#build-from-source) on this branch. Configure your own installation through `project/tftd-path.txt`. Do not commit that file.
2. Install NumPy and use [the mesh audit instructions](mesh-audit.md) to exercise the in-memory fixtures. The existing Geoscape interception test also needs the Blender exports listed below.
3. To include the optional checks, build both [Air Lock variants](air-lock.md) and the [full Earth pack](geoscape-orbit.md#build-and-check). Leave out the respective flag when reviewing one feature at a time.

```sh
blender -b --factory-startup --python-exit-code 1 --python tools/blender/terrain/render_terrain.py -- cache/terrain 1 UEXT2 UEXT3 UINT1 UINT2 UINT3 TRITON
python tools/verify_graphics.py --godot godot --air-lock --earth
```

The runner uses a separate process for each headless check and writes the output to `cache/graphics-checks/`. It treats skipped tests, script errors and missing success messages as failures. The stock campaign checks run with the original globe. With `--earth` the runner exercises the 8K fallback and full streamed map separately. Run the headless editor import first as described in the build instructions.

For visual review, use [the fixed camera capture commands](geoscape-orbit.md#regression-checks) and compare views at identical times and positions. The headless checks alone do not validate GPU appearance or physical mouse input.

## Further candidates

- **Character and equipment art** — isolate the Aquanaut and alien generators, check deformation, compare hand contact with equipment and inspect atlas coverage before shipping individual families.
- **Triton, reefs and built environments** — compare module seams, clearance, collision and visibility at deployment height and at inspection zoom. Preserve the original gameplay footprints.
- **Lighting and sound** — separate material and shadow changes from optional audio effects. Test the default path and measure GPU cost on the same map and camera.
- **Experimental rendering** — keep vendor-specific engine changes and redistributable dependencies outside the stock build until they have independent compatibility, performance and distribution checks.

These candidates are outside the current preview. The initial contribution was developed with AI assistance. Review and build the code in the same way as any other contribution.
