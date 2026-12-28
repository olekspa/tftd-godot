# Reviewing the graphics preview

This fork keeps the upstream game as the starting point. The `graphics` branch combines the independent changes below for testing. Supply your own game data and generate any optional models and Earth layers locally. The ordinary upstream installer is unchanged.

## Visual review

Open the [side-by-side gallery](https://github.com/olekspa/tftd-godot/tree/review-media) to see the changes before building. The gallery lives on an independent branch so its images and videos stay out of the source diffs.

| Captures | Scope |
| --- | --- |
| [Zoom demonstration](https://github.com/olekspa/tftd-godot/tree/review-media/pointer) | Identical input on the stock globe, with overlays for the cursor and the projected surface point. |
| [Air Lock](https://github.com/olekspa/tftd-godot/tree/review-media/room) | Both Blender variants from the same three cameras. |
| [Orbital comparisons](https://github.com/olekspa/tftd-godot/tree/review-media/orbit) and [navigation videos](https://github.com/olekspa/tftd-godot/tree/review-media/motion) | Optional Earth renderer with local data. See [imagery and relief credits](geoscape-orbit.md#source-imagery-and-relief). |
| [Tactical zoom](https://github.com/olekspa/tftd-godot/tree/review-media/zoom) | Same squad and level at the original size and 4×. |
| [Triton crew stations](https://github.com/olekspa/tftd-godot/tree/review-media/stations) | Record 38 in the game and record 39 in Blender. Compare each against the stock seat. |
| [Reef relief](https://github.com/olekspa/tftd-godot/tree/review-media/reef) | Same studio cameras for the limestone wall and an assembled four-piece rock. |
| [Kelp and seagrass](https://github.com/olekspa/tftd-godot/tree/review-media/kelp) | Two vegetation tiles with the camera and lighting fixed. |
| [Interceptor previews](https://github.com/olekspa/tftd-godot/tree/review-media/hangar) | Stock and workshop craft in the Godot interception rig with the same weapon pods. |
| [Blender workshop](https://github.com/olekspa/tftd-godot/tree/review-media/workshop) | Seven matched pairs. Follow the family links for earlier studies of all 41 assemblies. |
| [Aquanaut suits](https://github.com/olekspa/tftd-godot/tree/review-media/aquanauts) | Compare suit contours and fitted hardware on helmeted and land variants. |
| [Aquatoid skin](https://github.com/olekspa/tftd-godot/tree/review-media/aquatoid) | Compare the cranial crest, eye sockets and chest in Blender and Vulkan. |
| [Weapons](https://github.com/olekspa/tftd-godot/tree/review-media/gauss) | Full inventory frames and enlarged details for four weapons. |
| [Volcanic vents](https://github.com/olekspa/tftd-godot/tree/review-media/vents) | Follow the new basalt rims on VOLC_15 and VOLC_40. |
| [Triton deck and hatch](https://github.com/olekspa/tftd-godot/tree/review-media/triton) | Check the deck and roof in the same studio setup. |
| [Model studies](https://github.com/olekspa/tftd-godot/tree/review-media/models) and [unit comparisons](https://github.com/olekspa/tftd-godot/tree/review-media/units) | Development work outside this source preview. These models require separate review. |

## Independent contributions

| Branch | What to review | Requirements |
| --- | --- | --- |
| [Geoscape pointer](https://github.com/rothmich/tftd-godot/pull/1) | Zoom towards the pointer, drag a geographic point, preserve base-site clicks and block input over dialogs. | Stock Godot and the usual game data. Independent of the orbital renderer. |
| [Mesh audit](https://github.com/rothmich/tftd-godot/pull/2) | Inspect exported geometry, with per-file hashes, isolated fixtures and optional strict validation. | Python and NumPy. No game installation needed. |
| [PowerShell build](https://github.com/rothmich/tftd-godot/pull/3) | Keep the Godot API version in one argument when configuring CMake. | Documentation only. |
| [Air Lock](https://github.com/rothmich/tftd-godot/pull/4) | Compare the original and lined dive pool with the same camera. Check that animated doors, water and crew markers retain their transforms. | Blender for generation, Godot for the comparison. |
| [Orbital Geoscape](https://github.com/rothmich/tftd-godot/pull/5) | Switch between satellite, exposed seafloor and rules views. Review streaming and the original globe fallback separately. | Standard Godot 4.6.3, a 64-bit Python environment and optional NASA and NOAA source downloads. |
| [Alien turn restart](https://github.com/rothmich/tftd-godot/pull/6) | Interrupt a suspended action by starting a new battle. Check the next roster and AI state. | Standard source build with local game data. |
| [Tactical inspection](https://github.com/rothmich/tftd-godot/pull/7) | Ctrl and wheel, 1× to 4×, UI consumption and ground picking in the original view. | Standard source build and the usual game data. |
| [Triton crew stations](https://github.com/rothmich/tftd-godot/pull/8) | Compare both seats, check the original footprint and height, then inspect the GLBs. | Blender 5.3 for generation, Godot and NumPy for checks. |
| [Reef relief](https://github.com/rothmich/tftd-godot/pull/9) | Compare all 70 terrain exports, including the walkable caps and boundary points. | Blender 5.3 and Godot. |
| [Seabed vegetation](https://github.com/rothmich/tftd-godot/pull/10) | Compare the ten WEEDS models and check the other 60 terrain files by hash. | Blender and Godot. |
| [Alternate hulls](https://github.com/rothmich/tftd-godot/pull/11) | Check fallback and weapon mounts with a partial preview directory. | Godot. The fixture creates its own GLBs. |
| [Model workshop](https://github.com/rothmich/tftd-godot/pull/12) | Inspect the five families separately. The 41 bakes remain outside the game cache. | Blender, 64-bit Python with the documented dependencies, a C++17 compiler and Godot. |
| [Aquanaut suits](https://github.com/rothmich/tftd-godot/pull/13) | Build all 24 TCR files in Blender and verify the stock and revised rigs. | Blender with NumPy and stock Godot. |
| [Aquatoid skin](https://github.com/rothmich/tftd-godot/pull/14) | Inspect the continuous skin and check both distances against the native headers. | Python with NumPy and SciPy, plus stock Godot. |
| [Weapons](https://github.com/rothmich/tftd-godot/pull/15) | Compare the three Gauss weapons and Hydro-Jet Cannon against stock bounds. | Blender and Godot. |
| [Volcanic vents](https://github.com/rothmich/tftd-godot/pull/16) | Compare 78 exports. Only nine vents gain geometry. | Blender and Godot. |
| [Triton deck and hatch](https://github.com/rothmich/tftd-godot/pull/17) | Measure the two fitted tiles in world space. Each adds a single mesh instance. | Blender and Godot. |

The pointer and orbital contributions can be applied together. The ordinary globe keeps its pointer controls when the orbital switch is off or the required maps are missing. The orbital mode adds tilt and terrain sampling. Campaign rules still use the original map.

## Reproduce the checks

1. Follow the [source build](../README.md#build-from-source) on this branch. Configure your own installation through `project/tftd-path.txt`. Do not commit that file.
2. Install NumPy and use [the mesh audit instructions](mesh-audit.md) to exercise the in-memory fixtures. The existing Geoscape interception test also needs the Blender exports listed below.
3. To include the optional checks, build both [Air Lock variants](air-lock.md), both [Triton seat sets](triton-stations.md), both [reef exports](reef_relief.md) and the [full Earth pack](geoscape-orbit.md#build-and-check). Leave out the respective flag when reviewing one feature at a time.
4. For `--benthic`, generate the two [vegetation banks](terrain-benthic.md). For `--workshop`, [stage and bake all 41 keys](../tools/blender/workshop/README.md) and generate the standard craft and weapons with the commands below. The two flags are independent.
5. For `--characters`, build all [Aquanaut](aquanaut-detail.md) and [Aquatoid](aquatoid-detail.md) variants. For `--triton`, use the two [deck and hatch exports](triton_surface_details.md). These commands already use the directories expected by the runner.
6. For `--weapons`, follow the [item instructions](weapon-details.md) using `cache/weapons-stock` and `cache/weapons-detail` as output roots. For `--vents`, follow the [volcanic instructions](volcanic-fissures.md) using `cache/volcanic-stock` and `cache/volcanic-fissured`. Separate directories prevent the different generators from sharing an output folder.
7. Run the checker from the repository root. Set `--godot` to the path of the console executable if necessary.

```sh
blender -b --factory-startup --python-exit-code 1 --python tools/blender/terrain/render_terrain.py -- cache/terrain 1 UEXT2 UEXT3 UINT1 UINT2 UINT3 TRITON
blender -b --factory-startup --python-exit-code 1 -P tools/blender/craft/build_craft.py -- cache/base/models MANTA BARRACUDA LEVIATHAN HAMMERHEAD
blender -b --factory-startup --python-exit-code 1 -P tools/blender/craft/build_craft.py -- cache/craft/models WEAPONS
python tools/verify_graphics.py --godot godot --air-lock --earth --seats --reef --benthic --workshop --characters --weapons --vents --triton
```

The runner uses a separate process for each headless check and writes the output to `cache/graphics-checks/`. It treats skipped tests, script errors and missing success messages as failures. The stock campaign checks run with the original globe. With `--earth` the runner exercises the 8K fallback, the full streamed map and the offline terrain verifier. The sonar and base raid checks run on both globes. With `--seats` it loads both sets from `cache/triton-seat-review` and runs a strict geometry audit on the detailed models. With `--reef` it compares the terrain in `cache/reef-stock` and `cache/reef-relief`. Run the headless editor import first as described in the build instructions.

To try the alternate player craft, set `TFTD_CRAFT_PREVIEW_DIR` to the absolute path of `cache/fidelity/aaa/models` before launching the game. The [preview loader](craft-preview.md) handles four player craft during interception and two in the base. The other workshop models remain available for inspection. The checker clears this variable for the baseline runs and sets it for the alternate hull check.

For visual review, use [the fixed camera capture commands](geoscape-orbit.md#regression-checks) and compare views at identical times and positions. The headless checks alone do not validate GPU appearance or physical mouse input.

## Validation limits

The character comparisons use temporary projects with both levels of detail. The land models use the corresponding type slots in a second process. The Blender and Vulkan studio views show isolated models without held items. The weapon, terrain and Triton checks load GLBs directly. These passes leave the default model banks intact. The mesh audit flags the original over-shared deck seam, and the new volcanic surface strips have 48 boundary edges per changed tile. Neither is a duplicate or collapsed face.

The focused runner covers the checks listed above. In wider testing, `battlefield.gd` reported the same alien reachability failures on the original code and on the tactical camera branch. `picking_and_chunks.gd` needs procedural chunks to sample. Installing all Blender coral models in the active terrain cache left that test with zero sampled rays for both versions of the reef. Use `picking_surfaces.gd` to check picking with the Blender models installed. A full campaign and cross-GPU performance remain unverified.

## Further candidates

- **Character and equipment art** — benchmark the refined bodies in a full squad, check hand contact with equipment and inspect deformation while aiming, turning and kneeling.
- **Remaining Triton sections, marine life and built environments** — compare module seams, clearance, collision and visibility at deployment height and at inspection zoom. Preserve the original gameplay footprints.
- **Lighting and sound** — separate material and shadow changes from optional audio effects. Test the default path and measure GPU cost on the same map and camera.
- **Experimental rendering** — keep vendor-specific engine changes and redistributable dependencies outside the stock build until they have independent compatibility, performance and distribution checks.

These candidates are outside the current preview. The initial contribution was developed with AI assistance. Review and build the code in the same way as any other contribution.
