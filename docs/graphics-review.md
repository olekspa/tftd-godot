# Reviewing the graphics preview

This fork keeps the upstream game as the starting point. The `graphics` branch combines the independent changes below for testing. Supply your own game data and generate the desired models and Earth layers locally. The ordinary upstream installer is unchanged.

## Visual review

Open the [side-by-side gallery](https://github.com/olekspa/tftd-godot/tree/review-media) to see the changes before building. The gallery lives on an independent branch so its images and videos stay out of the source diffs.

| Captures | Scope |
| --- | --- |
| [Zoom demonstration](https://github.com/olekspa/tftd-godot/tree/review-media/pointer) | Identical input on the stock globe, with overlays for the cursor and the projected surface point. |
| [Air Lock](https://github.com/olekspa/tftd-godot/tree/review-media/room) | Both Blender variants from the same three cameras. |
| [Orbital comparisons](https://github.com/olekspa/tftd-godot/tree/review-media/orbit) and [navigation videos](https://github.com/olekspa/tftd-godot/tree/review-media/motion) | Orbital Earth renderer with local data. See [imagery and relief credits](geoscape-orbit.md#source-imagery-and-relief). |
| [Tactical zoom](https://github.com/olekspa/tftd-godot/tree/review-media/zoom) | Same squad and level at the original size and 4×. |
| [Triton crew stations](https://github.com/olekspa/tftd-godot/tree/review-media/stations) | Record 38 in the game and record 39 in Blender. Compare each against the stock seat. |
| [Reef relief](https://github.com/olekspa/tftd-godot/tree/review-media/reef) | Same studio cameras for the limestone wall and an assembled four-piece rock. |
| [Kelp and seagrass](https://github.com/olekspa/tftd-godot/tree/review-media/kelp) | Two vegetation tiles with the camera and lighting fixed. |
| [Interceptor previews](https://github.com/olekspa/tftd-godot/tree/review-media/hangar) | Stock and workshop craft in the Godot interception rig with the same weapon pods. |
| [Blender workshop](https://github.com/olekspa/tftd-godot/tree/review-media/workshop) | Seven matched pairs. Follow the family links for earlier studies of the first 41 assemblies. |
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
| [Model workshop](https://github.com/rothmich/tftd-godot/pull/12) | Build and inspect 175 models in 13 families. Keep generated binaries outside Git. | Blender, 64-bit Python with the documented dependencies, a C++17 compiler and Godot. |
| [Aquanaut suits](https://github.com/rothmich/tftd-godot/pull/13) | Build all 24 TCR files in Blender and verify the stock and revised rigs. | Blender with NumPy and stock Godot. |
| [Aquatoid skin](https://github.com/rothmich/tftd-godot/pull/14) | Inspect the continuous skin and check both distances against the native headers. | Python with NumPy and SciPy, plus stock Godot. |
| [Weapons](https://github.com/rothmich/tftd-godot/pull/15) | Compare the three Gauss weapons and Hydro-Jet Cannon against stock bounds. | Blender and Godot. |
| [Volcanic vents](https://github.com/rothmich/tftd-godot/pull/16) | Compare 78 exports. Only nine vents gain geometry. | Blender and Godot. |
| [Triton deck and hatch](https://github.com/rothmich/tftd-godot/pull/17) | Measure the two fitted tiles in world space. Each adds a single mesh instance. | Blender and Godot. |
| [Unit models in battle](https://github.com/rothmich/tftd-godot/pull/18) | Check local near and far pairs and stock rig preservation. | Rebuilt extension and Godot. |
| [Battlefield routes](https://github.com/rothmich/tftd-godot/pull/19) | Test multi-turn connectivity on twelve seeds. | Local game data and Triton models. |
| [Triton fittings and alien hull supports](https://github.com/rothmich/tftd-godot/pull/20) | Check mesh reuse, door rigs and fog on the Survey Ship and Triton. | Both UINT3 posts, original terrain and fitted copies of the Triton partitions. |
| [Laboratory optics](https://github.com/rothmich/tftd-godot/pull/21) | Compare staff positions and interaction anchors. | Stock and detailed Laboratory exports. |
| [Alien surfaces](https://github.com/rothmich/tftd-godot/pull/22) | Verify native near and far vertex digests. | Blender and Godot. |
| [Underwater lighting](https://github.com/rothmich/tftd-godot/pull/23) | Check caustics, fog and material lifetime as the next battle replaces its terrain. | Godot with the active Blender coral bank. |
| [Scenery](https://github.com/rothmich/tftd-godot/pull/24) | Check shared PBR models and unchanged terrain records. | Prepared scenery and original terrain. |
| [Defence rooms](https://github.com/rothmich/tftd-godot/pull/25) | Check all four turret pivots, doors, roofs and crew positions. | Split defence GLBs. |
| [Model viewer](https://github.com/rothmich/tftd-godot/pull/26) | Inspect variants from Terrain with matched zoom and orbit. | One or more local models. |

## Defaults and comparisons

Build the [Earth pack](geoscape-orbit.md) once. It loads automatically. The original map is available with `TFTD_ORBIT=0`. The game can use the local [character exports](creature-models.md), [interception hulls](craft-preview.md) and [two stationary alien ship supports](workshop-posts.md) as soon as they are present. Use `stock` for the corresponding `TFTD_CREATURE_DIR`, `TFTD_CRAFT_PREVIEW_DIR` or `TFTD_TILE_DIR` to compare. The workshop also contains studies that need individual placement review before they can be used in play.

| Standard output | Rebuild the earlier variant |
| --- | --- |
| Air Lock and Laboratory | `hydraulic=0` and `lab-stock`, respectively |
| Triton crew stations and deck fittings | `--stock-seats` and `--stock-hull` |
| Coral and vegetation | `--stock-relief` and `--stock-benthic` |
| Volcanic vents | `--stock-vents` |
| Item icons and weapons | `--stock-ordnance` |

The [Geoscape command panel](geoscape-orbit.md#command-panel) loads on both globes. Without Earth maps, the standard globe keeps its pointer controls and the panel shows rotation and zoom. The Earth pack adds map layers, tilt and geographic labels. Set `TFTD_ORBIT=0` to compare the original globe and panel. Campaign rules still use the original map.

Run `godot --headless --path project --script ../tests/orbit_panel.gd` to check both layouts without game data or maps. The graphics suite also runs `geoscape_pointer.gd` with the default settings and with the classic panel. Use `--earth` to require the orbital controls as well.

## Reproduce the checks

1. Follow the [source build](../README.md#build-from-source) on this branch. Configure your own installation through `project/tftd-path.txt`. Do not commit that file.
2. Install NumPy and use [the mesh audit instructions](mesh-audit.md) to exercise the in-memory fixtures. The existing Geoscape interception test also needs the Blender exports listed below.
3. To include the optional checks, build both [Air Lock variants](air-lock.md), both [Triton seat sets](triton-stations.md), both [reef exports](reef_relief.md) with the active models also installed in `cache/terrain/models` and the [full Earth pack](geoscape-orbit.md#build-and-check). Leave out the respective flag when reviewing one feature at a time.
4. For `--benthic`, generate the two [vegetation banks](terrain-benthic.md). For `--workshop`, [stage and bake all 175 keys](../tools/blender/workshop/README.md) and generate the standard craft and weapons with the commands below. The two flags are independent.
5. For `--characters`, build all [Aquanaut](aquanaut-detail.md) and [Aquatoid](aquatoid-detail.md) variants. For `--triton`, use the two [deck and hatch exports](triton_surface_details.md). These commands already use the directories expected by the runner.
6. For `--weapons`, follow the [item instructions](weapon-details.md) using `cache/weapons-stock` and `cache/weapons-detail` as output roots. For `--vents`, follow the [volcanic instructions](volcanic-fissures.md) using `cache/volcanic-stock` and `cache/volcanic-fissured`. Separate directories prevent the different generators from sharing an output folder.
7. For `--fauna`, generate [all six alien meshes](fauna-detail.md). For `--laboratory`, export [both Laboratory variants](laboratory-scanhead.md) to `cache/laboratory-stock` and `cache/laboratory-detailed`.
8. Add `--model-banks` only with the [12 scenery test sets](scenery-bank.md), [four split rooms](defence-models.md), [fitted Triton models](workshop-posts.md) and a [viewer bank](model_workshop_viewer.md) installed. Use Python with Pillow. The combined check exercises both Triton modes and compares their placement hashes. Some tests need locally authored models beyond the public workshop recipes.
9. Run the checker from the repository root. Set `--godot` to the path of the console executable if necessary.

```sh
blender -b --factory-startup --python-exit-code 1 --python tools/blender/terrain/render_terrain.py -- cache/terrain 1 UEXT2 UEXT3 UINT1 UINT2 UINT3 TRITON
blender -b --factory-startup --python-exit-code 1 -P tools/blender/terrain/build_coral.py -- cache/terrain/models cache/terrain/coral.blend
blender -b --factory-startup --python-exit-code 1 -P tools/blender/craft/build_craft.py -- cache/base/models MANTA BARRACUDA LEVIATHAN HAMMERHEAD
blender -b --factory-startup --python-exit-code 1 -P tools/blender/craft/build_craft.py -- cache/craft/models WEAPONS
python tools/verify_graphics.py --godot godot --air-lock --earth --seats --reef --benthic --workshop --characters --weapons --vents --triton --laboratory --fauna
```

The runner uses a separate process for each headless check and writes the output to `cache/graphics-checks/`. It treats skipped tests, script errors and missing success messages as failures. The stock campaign checks run with the original globe. With `--earth` the runner exercises the 8K fallback, the full streamed map and the offline terrain verifier. The sonar and base raid checks run on both globes. With `--seats` it loads both sets from `cache/triton-seat-review` and runs a strict geometry audit on the detailed models. With `--reef` it compares the terrain in `cache/reef-stock` and `cache/reef-relief`. It also reloads the active terrain to verify that the old material is released and the new caustic passes are present. See the [matched lighting captures](https://github.com/olekspa/tftd-godot/tree/review-media/caustics). Run the headless editor import first as described in the build instructions.

The checker verifies the complete set of workshop model keys before import. It tests original and locally built craft independently. The two tactical post checks also compare the number of instances and shared resources before and after a fog reveal. See the [Triton bulkheads](https://github.com/olekspa/tftd-godot/tree/review-media/bulkheads), [battle captures](https://github.com/olekspa/tftd-godot/tree/review-media/deployment), [hull supports](https://github.com/olekspa/tftd-godot/tree/review-media/posts), [Laboratory optics](https://github.com/olekspa/tftd-godot/tree/review-media/scanner) and [alien models](https://github.com/olekspa/tftd-godot/tree/review-media/species).

For visual review, use [the fixed camera capture commands](geoscape-orbit.md#regression-checks) and compare views at identical times and positions. The headless checks alone do not validate GPU appearance or physical mouse input.

## Validation limits

The character comparisons use temporary projects with both levels of detail. The land models use the corresponding type slots in a second process. The Blender and Vulkan studio views show isolated models without held items. The weapon, terrain and Triton checks load GLBs directly. These passes leave the default model banks intact. The mesh audit flags the original over-shared deck seam, and the new volcanic surface strips have 48 boundary edges per changed tile. Neither is a duplicate or collapsed face.

The [deployment check](battlefield-reachability.md) now distinguishes a blocked route from a path longer than a single turn. `picking_and_chunks.gd` needs procedural chunks to sample. Installing all Blender coral models in the active terrain cache left that test with zero sampled rays for both versions of the reef. Use `picking_surfaces.gd` to check picking with the Blender models installed. The Laboratory exports retain the same 40 duplicate faces in both builds, so strict topology checks fail on both. A full campaign and cross-GPU performance remain unverified.

## Further candidates

- **Character and equipment art** — benchmark the refined bodies in a full squad, check hand contact with equipment and inspect deformation while aiming, turning and kneeling.
- **Remaining Triton sections, marine life and built environments** — compare module seams, clearance, collision and visibility at deployment height and at inspection zoom. Preserve the original gameplay footprints.
- **Lighting and sound** — separate material and shadow changes from optional audio effects. Test the default path and measure GPU cost on the same map and camera.
- **Experimental rendering** — keep vendor-specific engine changes and redistributable dependencies outside the stock build until they have independent compatibility, performance and distribution checks.

These candidates are outside the current preview. The initial contribution was developed with AI assistance. Review and build the code in the same way as any other contribution.
