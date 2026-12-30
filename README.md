# TFTD Godot · Graphics fork

[Visual comparisons](docs/graphics.md) · [Graphics branch](https://github.com/olekspa/tftd-godot/tree/graphics) · [Build from source](#build-from-source) · [Campaign guide](docs/geoscape.md)

[![The Geoscape at dusk, with city lights across Asia and the redesigned command panel on the right](docs/images/unified/dusk.jpg)](docs/images/unified/dusk.jpg)

*The Geoscape at dusk in the Unified development build. [Compare the earlier and redesigned command panels](docs/graphics.md#geoscape-command-panel) or open the image at full resolution.*

This fork of [rothmich/tftd-godot](https://github.com/rothmich/tftd-godot) explores how much more of the world you can read from the command screen and on the seabed. Follow the sunset across Earth, tilt down to a trench, then inspect the squad inside its transport.

## From orbit to the ocean floor

| Himalayan relief | Mariana Trench |
| --- | --- |
| [![A low view across the plains toward snow-covered mountains](docs/images/unified/peaks.jpg)](docs/images/unified/peaks.jpg) | [![Ridges and a trench at a grazing angle in Seabed view](docs/images/unified/pacific.jpg)](docs/images/unified/pacific.jpg) |

**Orbit** combines satellite imagery, drifting clouds and city lights with the campaign clock. Switch to **Seabed** to follow the ridges below the water. **Chart** shows the coastlines the game uses for base placement. The [globe guide](docs/graphics.md#try-the-orbital-geoscape) covers the camera and local Earth data.

## On the tactical map

[![Aquanauts, deck lighting and equipment inside the submerged Triton](docs/images/unified/deployment.jpg)](docs/images/unified/deployment.jpg)

| Triton cutaway | Alien colony |
| --- | --- |
| [![The transport with its roof hidden to show deployment positions](docs/images/unified/triton.jpg)](docs/images/unified/triton.jpg) | [![A Synomium device lights the surrounding colony room](docs/images/unified/colony.jpg)](docs/images/unified/colony.jpg) |

The cutaway shows the Triton on turn one. Zoom in on the hull to see how the blue panels meet around the cockpit, then [step inside the cabin](docs/images/unified/triton-console.jpg). The colony image uses a fixed inspection camera on a tactical map.

## Vehicles and base defense

| Coelacanth · Aqua Jet | Displacer · Pulse Wave Torpedo |
| --- | --- |
| [![Tracked yellow Coelacanth with two banks of rockets](docs/images/unified/coelacanth.jpg)](docs/images/unified/coelacanth.jpg) | [![Bronze Displacer with a clear forward intake](docs/images/unified/displacer.jpg)](docs/images/unified/displacer.jpg) |

These are the in-game vehicles on the Unified inspection stage. [See both drive assemblies and compare the earlier Displacer](docs/graphics.md#vehicle-inspection).

[![A domed installation surrounded by blue floor panels and red service lines in an X-COM base](docs/images/unified/base-defense.jpg)](docs/images/unified/base-defense.jpg)

The base floor now follows the seams of the underlying tiles. [Compare the same room before and after the hardware changes](docs/graphics.md#tactical-comparisons) or open the image at native 4K.

## Which build should I use?

| Goal | Where to start |
| --- | --- |
| Build the campaign and tactical game | [`main`](https://github.com/olekspa/tftd-godot/tree/main) contains the game source and this guide. |
| Try the public graphics changes | [`graphics`](https://github.com/olekspa/tftd-godot/tree/graphics) includes the orbital renderer, terrain and model tools. The [setup notes](docs/graphics.md) explain which assets to generate locally. |
| See the latest work | The images here come from **Unified**, a local integration build with additional assets, shaders and NVIDIA renderer tests. There is no public Unified installer. |
| Play the upstream Windows beta | Visit [upstream releases](https://github.com/rothmich/tftd-godot/releases). Those packages use the upstream visuals. |

**You need your own installed English copy of X-COM: Terror from the Deep.** Locate the `TFD` folder containing `GEODATA`, `GEOGRAPH`, `MAPS`, `ROUTES`, `TERRAIN` and `UNITS`. Keep those files on your machine.

## Build from source

Use Godot 4.6.3, a C++20 compiler, Python 3, CMake, Ninja and Git. For the public graphics preview, start with

```sh
git clone -b graphics https://github.com/olekspa/tftd-godot.git
cd tftd-godot
```

For the campaign baseline, use `-b main` instead. With the game closed, run these commands from the repository root.

```sh
git clone https://github.com/godotengine/godot-cpp.git thirdparty/godot-cpp
git -C thirdparty/godot-cpp checkout 7d69bf214ce5f4bd2a75ce9047f606bdd536e679
cmake -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DGODOTCPP_API_VERSION=4.6
cmake --build build -j
godot --headless --editor --path project --import
```

Put the absolute path to your `TFD` folder on one line in `project/tftd-path.txt` or use the default Steam path. Start with `godot --path project`.

## Play and test

Choose **New Game** to place a base, **Skirmish** to configure a mission, **Battle Only** for a quick encounter or **Terrain** to inspect maps. To repeat a daytime island mission, run `godot --path project -- --terrain=ISLAND --seed=42 --hour=12`.

The campaign runs through the T’leth mission. Long campaigns and multi-stage missions still need playtesting. Keep separate saves when switching builds. For reports, include the branch, commit, renderer, active packs and steps to reproduce the issue.

[Controls and tests](docs/reference.md) · [Campaign checks](docs/campaign_parity.md) · [Base operations](docs/base_operations.md) · [Interception](docs/interception.md) · [Mission rules](docs/original_missions.md) · [Contributing](CONTRIBUTING.md)

Generated Blender libraries live under `cache/` outside version control. A fresh checkout can look different from the packaged beta. See the [terrain notes](docs/reference.md#terrain-modelled-in-blender) and [Windows packaging guide](tools/win64/README.md).

## Credits and license

Project code and original contributions are released under the [GNU GPL v3.0](LICENSE). Rules draw on [OpenXcom](https://github.com/OpenXcom/OpenXcom) (GPL-3.0). Instruments come from [VSCO 2 Community Edition](https://github.com/sgossner/VSCO-2-CE) by Versilian Studios (CC0). See the [mesh credits](project/meshes/README.md) for Blender Studio’s human base meshes (CC0) and the [Earth imagery credits](docs/graphics.md#earth-data-and-credits) for NASA and NOAA sources.

This unofficial fan project has no affiliation with or endorsement from the owners of X-COM. The original game and artwork visible in screenshots remain the property of their respective owners. Please keep original game files out of the repository and releases.
