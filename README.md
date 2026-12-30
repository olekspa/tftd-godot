# TFTD Godot

> **Graphics preview** · Combined source branch for reviewing graphics changes to [rothmich/tftd-godot](https://github.com/rothmich/tftd-godot). The upstream beta download below does not include these changes.

**[Build this branch](#build-from-source)** to get the [new Geoscape command panel](https://github.com/olekspa/tftd-godot/blob/main/docs/graphics.md#geoscape-command-panel). It works on the standard globe with your installed game data. The optional Earth pack adds the three map views, tilt and place names.

| Try a feature | How to review it |
| --- | --- |
| [Orbital Geoscape](docs/geoscape-orbit.md) | Build the Earth layers and switch between satellite, seabed and campaign views. No data downloads during play. |
| [Air Lock](docs/air-lock.md) | The regular room build includes the lined diving pool. Use `hydraulic=0` for the original. |
| [GLB inspection](docs/mesh-audit.md) | Check generated models for duplicate faces, degenerate triangles and edge topology. The scanner leaves files untouched. |
| [Tactical camera](docs/tactical-inspection-zoom.md) | Hold Ctrl and scroll over the isometric battlefield to inspect a location at up to 4×. Home restores 1×. |
| [Triton seats](docs/triton-stations.md) | The normal terrain build includes both upgraded seats. Both versions can be built in separate directories. |
| [Reef relief](docs/reef_relief.md) | Compare 36 limestone and rock variants with the original terrain at the same triangle count. |
| [Underwater lighting](https://github.com/rothmich/tftd-godot/pull/23) | Share caustic passes across terrain instances and release them with the previous battle. |
| [Kelp and seagrass](docs/terrain-benthic.md) | Use folded leaf profiles on ten vegetation tiles. |
| [Craft preview](docs/craft-preview.md) | Four locally baked hulls load automatically in interception. Two also appear in sub pens. |
| [Blender workshop](tools/blender/workshop/README.md) | Build one of 175 editable craft, crew and scenery models and its individual 4K maps. |
| [Aquanaut suits](docs/aquanaut-detail.md) | Compare suit contours and fitted hardware on helmeted and land variants. |
| [Aquatoid skin](docs/aquatoid-detail.md) | Compare the cranial crest, eye sockets and chest in Blender and Vulkan. |
| [Weapons](docs/weapon-details.md) | Full inventory frames and enlarged details for four weapons. |
| [Volcanic vents](docs/volcanic-fissures.md) | Follow the new basalt rims on VOLC_15 and VOLC_40. |
| [Triton deck and hatch](docs/triton_surface_details.md) | Check the deck and roof in the same studio setup. |
| [Units in battle](docs/creature-models.md) | Load complete near and far pairs automatically with the original physical rigs. |
| [Static ship fittings](docs/workshop-posts.md) | Fit the Triton partitions and check 4K supports on a Survey Ship. |
| [Scenery](docs/scenery-bank.md) | Use compatible baked tiles automatically and share textures across a map. |
| [Defence rooms](docs/defence-models.md) | Install rooms with independently moving turrets. |
| [3D Model Workshop](docs/model_workshop_viewer.md) | From Terrain, compare local models and texture sizes at the same angle. |
| [Laboratory optics](docs/laboratory-scanhead.md) | Build the scanner lens and emitters as part of the room. |
| [Alien surfaces](docs/fauna-detail.md) | Generate both render distances for the Gillman, Lobster Man and Tasoth. |

Rebuild the native extension before running this branch. The revised room, weapon and terrain generators are the defaults. Generate the art locally and keep the original game data in place. The game never downloads a model or the Earth pack at startup.

[Browse the comparisons and videos](https://github.com/olekspa/tftd-godot/tree/review-media) or [review the individual PRs and run the regression suite](docs/graphics-review.md). The standard globe includes the [pointer controls](https://github.com/rothmich/tftd-godot/pull/1). Set `TFTD_ORBIT=0` before launch to restore the original globe and panel.

An unofficial 3D remake of *X-COM: Terror from the Deep* in Godot 4.6 and C++20. Build an underwater base, intercept alien subs and send a squad down the Triton ramp into the dark. The aim is to keep the tension of the original turn-based game while making depth, damage and movement easier to read.

**[Download the Windows x64 beta](https://github.com/rothmich/tftd-godot/releases/download/v0.1.0-beta.6/TFTD-Godot-Win64-Setup.exe)** · [Release notes and checksum](https://github.com/rothmich/tftd-godot/releases/tag/v0.1.0-beta.6) · [Report a bug](https://github.com/rothmich/tftd-godot/issues/new)

**Requires your own installed English copy of Terror from the Deep.** The beta includes the campaign, individual battles and terrain viewer. The original game data stays on your computer.

![Aquanauts inside the Triton on the seabed before deployment](docs/images/battle.png)

## Play on Windows

1. Install the original game. Find its `TFD` folder containing `GEODATA`, `GEOGRAPH`, `MAPS`, `ROUTES`, `TERRAIN` and `UNITS`.
2. Run the unsigned x64 installer. Select that data folder and a separate, empty installation directory for the remake. The installer recognises the default Steam location.
3. Start `game\TFTD-Godot.exe` or use the shortcut. Choose **New Game** to select a difficulty and place your first base. **Skirmish** lets you configure a mission, squad and loadout. **Battle Only** starts a quick battle after you pick a difficulty. **Terrain** opens the map gallery.

If you move the original game, update the single line in `game\tftd-path.txt`. Keep separate beta saves for now. Save compatibility across releases is still being tested.

The **Terrain** gallery also opens a local 3D model workshop when generated model banks are available. See the [model workshop guide](docs/model_workshop_viewer.md) for source selection, preview controls and the headless check.

## From first contact to recovery

| Geoscape | Base management |
| --- | --- |
| ![Picking a site in the North Atlantic](docs/images/globe.png) | ![Meridian base and its facilities](docs/images/base.png) |

Manage research, production, crews, fuel and funding as alien activity changes across the globe. Choose which contacts to chase, how close to engage and when to pull back.

For an optional satellite view, seafloor relief and the campaign chart, see [Orbital Geoscape](docs/geoscape-orbit.md). The source build uses the standard globe unless you prepare the Earth layers and opt in.

![A Barracuda closing on an alien survey ship](docs/images/fight.png)

Damage from an interception carries over to the crash site. On the ground, floors can collapse, light affects sight and surviving aliens can be stunned for capture. Bring the squad and recovered equipment home, then prepare for the next contact.

## Rebuilt terrain

The map blocks are drawn with the project's own Blender terrain library. Some tiles still use fallback artwork.

For a base room example, [compare the original and lined Air Lock](docs/air-lock.md) and build either version with Blender.

| Island building | Underwater ruins |
| --- | --- |
| ![Island building with rebuilt palms, railings and walls](docs/images/island-blender.png) | ![Rebuilt underwater ruins](docs/images/atlantis-blender.png) |

## Beta status

The campaign runs from base placement through the T’leth mission. A complete playthrough still needs testing. Especially useful reports cover long campaigns, multi-stage missions, terrain gaps, targeting, and saves before and after a crash recovery. See [campaign checks](docs/campaign_parity.md), [base operations](docs/base_operations.md), [interception](docs/interception.md) and [mission rules](docs/original_missions.md).

[Controls, technical notes and tests](docs/reference.md) · [How to contribute](CONTRIBUTING.md)

See [Triton surface details](docs/triton_surface_details.md) to build and compare the optional deck fittings and service hatch.

## Build from source

Use Godot 4.6.3, a C++20 compiler, Python 3, CMake, Ninja and Git. For a fresh checkout, select the graphics branch explicitly.

```sh
git clone -b graphics https://github.com/olekspa/tftd-godot.git
cd tftd-godot
```

From the repository root, with the game closed, run

```sh
git clone https://github.com/godotengine/godot-cpp.git thirdparty/godot-cpp
git -C thirdparty/godot-cpp checkout 7d69bf214ce5f4bd2a75ce9047f606bdd536e679
cmake -B build -G Ninja -DCMAKE_BUILD_TYPE=Release "-DGODOTCPP_API_VERSION=4.6"
cmake --build build -j
godot --headless --editor --path project --import
```

Put the absolute path to your original game’s `TFD` directory on one line in `project/tftd-path.txt` or use the default Steam path. Run `godot --path project`. To reproduce an island mission, run `godot --path project -- --terrain=ISLAND --seed=42 --hour=12`.

Generated Blender libraries live under `cache/` outside version control. A fresh checkout can look different from the packaged beta. See the [terrain notes](docs/reference.md#terrain-modelled-in-blender) and [Windows packaging guide](tools/win64/README.md).

For a read-only check of generated GLBs, see [Check exported Blender meshes](docs/mesh-audit.md).

## Credits and license

Project code and original contributions are released under the [GNU GPL v3.0](LICENSE). Rules draw on [OpenXcom](https://github.com/OpenXcom/OpenXcom) (GPL-3.0). Instruments come from [VSCO 2 Community Edition](https://github.com/sgossner/VSCO-2-CE) by Versilian Studios (CC0). See the [mesh credits](project/meshes/README.md) for Blender Studio’s human base meshes (CC0).

This unofficial fan project has no affiliation with or endorsement from the owners of X-COM. The original game and artwork visible in screenshots remain the property of their respective owners. Please keep original game files out of the repository and releases.
