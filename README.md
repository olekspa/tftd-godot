# TFTD Godot · visual review

**New comparisons** · [Aquanaut](aquanauts/) · [Aquatoid](aquatoid/) · [Weapons](gauss/) · [Volcanic terrain](vents/) · [Triton deck and roof](triton/)

The [Geoscape pointer](pointer/), [Air Lock](room/), [orbital renderer](orbit/) and [battle zoom](zoom/) each have dedicated comparisons. The [Triton seats](stations/) and [reef relief](reef/) also have matched renders. The [workshop](workshop/), [craft previews](hangar/) and [seagrass](kelp/) have their own comparisons below. The other model studies and rendering experiments may include features outside these pull requests.

[Graphics source](https://github.com/olekspa/tftd-godot/tree/graphics) · [Build and test notes](https://github.com/olekspa/tftd-godot/blob/graphics/docs/graphics-review.md) · [NASA imagery and NOAA ETOPO relief credits](https://github.com/olekspa/tftd-godot/blob/graphics/docs/geoscape-orbit.md#source-imagery-and-relief)

[Controls PR](https://github.com/rothmich/tftd-godot/pull/1) · [Mesh inspection PR](https://github.com/rothmich/tftd-godot/pull/2) · [PowerShell PR](https://github.com/rothmich/tftd-godot/pull/3) · [Air Lock PR](https://github.com/rothmich/tftd-godot/pull/4)

[Orbital Geoscape PR](https://github.com/rothmich/tftd-godot/pull/5) · [Battle restart fix](https://github.com/rothmich/tftd-godot/pull/6) · [Tactical camera PR](https://github.com/rothmich/tftd-godot/pull/7) · [Triton seats PR](https://github.com/rothmich/tftd-godot/pull/8) · [Reef relief PR](https://github.com/rothmich/tftd-godot/pull/9)

[Kelp and seagrass PR](https://github.com/rothmich/tftd-godot/pull/10) · [Craft preview PR](https://github.com/rothmich/tftd-godot/pull/11) · [Blender workshop PR](https://github.com/rothmich/tftd-godot/pull/12)

[Aquanaut PR](https://github.com/rothmich/tftd-godot/pull/13) · [Aquatoid PR](https://github.com/rothmich/tftd-godot/pull/14) · [Weapons PR](https://github.com/rothmich/tftd-godot/pull/15) · [Volcanic terrain PR](https://github.com/rothmich/tftd-godot/pull/16) · [Triton deck and roof PR](https://github.com/rothmich/tftd-godot/pull/17)

## Earth from orbit

| Campaign globe | Orbital preview |
| --- | --- |
| ![Earth · Campaign globe](orbit/orbit-before.jpg) | ![Earth · Orbital preview](orbit/orbit-after.jpg) |

[Watch navigation · 11 s](https://github.com/olekspa/tftd-godot/raw/refs/heads/review-media/motion/navigation.mp4) · [Tokyo Bay to the Japan Trench · 14 s](https://github.com/olekspa/tftd-godot/raw/refs/heads/review-media/motion/tokyo-bay.mp4)

| Andes | Tonga Trench |
| --- | --- |
| ![Terrain · Andes](preview/andes.jpg) | ![Terrain · Tonga Trench](preview/tonga.jpg) |

## Tactical camera

| Original view · 1× | Inspection · 4× |
| --- | --- |
| ![Triton deployment · Original view · 1×](zoom/squad-before.jpg) | ![Triton deployment · Inspection · 4×](zoom/squad-after.jpg) |

## Room and equipment studies

| Air Lock · upstream | Air Lock · lined |
| --- | --- |
| ![Dive pool · Air Lock · upstream](room/pool-before.jpg) | ![Dive pool · Air Lock · lined](room/pool-after.jpg) |

| Triton · stock | Triton · detailed seat |
| --- | --- |
| ![Tile 38 · Triton · stock](stations/cabin-before.jpg) | ![Tile 38 · Triton · detailed seat](stations/cabin-after.jpg) |

| Limestone · stock | Limestone · relief |
| --- | --- |
| ![CORAL_10 · Limestone · stock](reef/coral-before.jpg) | ![CORAL_10 · Limestone · relief](reef/coral-after.jpg) |

## Recent pull requests

[Tactical scenery](https://github.com/rothmich/tftd-godot/pull/24) · [Defence turrets](https://github.com/rothmich/tftd-godot/pull/25) · [3D Model Workshop](https://github.com/rothmich/tftd-godot/pull/26)

| Procedural defence rooms | Split 4K models |
| --- | --- |
| ![Defence room cutaways · Procedural defence rooms](defences/turrets-before.jpg) | ![Defence room cutaways · Split 4K models](defences/turrets-after.jpg) |

| Installed terrain | Baked scenery |
| --- | --- |
| ![Pipeline control room · Installed terrain](scenery/station-before.jpg) | ![Pipeline control room · Baked scenery](scenery/station-after.jpg) |

[Six 4K viewer captures](library/) · [Fitted Triton window](triton-fit/) · [Alien hull fittings](fittings/)

[Models in battle](https://github.com/rothmich/tftd-godot/pull/18) · [Deployment routes](https://github.com/rothmich/tftd-godot/pull/19) · [Alien ship supports](https://github.com/rothmich/tftd-godot/pull/20) · [Laboratory optics](https://github.com/rothmich/tftd-godot/pull/21) · [Alien surfaces](https://github.com/rothmich/tftd-godot/pull/22)

[Alien turn test results](restarts/) · [Seabed lighting comparisons](caustics/)

[Triton pressure door and partitions](bulkheads/) · [Seabed material fix](https://github.com/rothmich/tftd-godot/pull/23)

## Antigravity workshop

| Original lift | Revised lift |
| --- | --- |
| ![UEXT2_00 · Original lift](hatches/lift-before.jpg) | ![UEXT2_00 · Revised lift](hatches/lift-after.jpg) |

| Earlier build | Revised assembly |
| --- | --- |
| ![UINT2_01 · Earlier build](ufo/uint2_01-before.jpg) | ![UINT2_01 · Revised assembly](ufo/uint2_01-after.jpg) |

## Unit models in battle

| Installed models | Revised models |
| --- | --- |
| ![Aquanauts · Installed models](deployment/suit-before.jpg) | ![Aquanauts · Revised models](deployment/suit-after.jpg) |

## New model comparisons

| Godot · original | Godot · preview |
| --- | --- |
| ![Manta · Godot · original](hangar/manta-before.jpg) | ![Manta · Godot · preview](hangar/manta-after.jpg) |

| Upstream | Workshop |
| --- | --- |
| ![Barracuda · Upstream](workshop/craft-barracuda-before.jpg) | ![Barracuda · Workshop](workshop/craft-barracuda-after.jpg) |

| Upstream | Workshop |
| --- | --- |
| ![Base worker · Upstream](workshop/worker-before.jpg) | ![Base worker · Workshop](workshop/worker-after.jpg) |

| Upstream | Folded blades |
| --- | --- |
| ![Kelp · Upstream](kelp/weeds-03-before.jpg) | ![Kelp · Folded blades](kelp/weeds-03-after.jpg) |

## Browse the captures

Open a section below, then select any still for the original pixel dimensions. The JPEGs use lossy compression. The video files contain no audio.

| Section | Views |
| --- | ---: |
| [Limestone and boulders](reef/) | 2 |
| [Triton crew stations](stations/) | 2 |
| [Tactical inspection zoom](zoom/) | 1 |
| [Cursor-anchored zoom](pointer/) | 2 |
| [Windows build verification](windows/) | 1 |
| [Air Lock](room/) | 3 |
| [Original Geoscape and orbital preview](orbit/) | 10 |
| [Four views from the graphics branch](preview/) | 4 |
| [Geoscape in motion](motion/) | 2 |
| [Planetary terrain and city lights](planet/) | 12 |
| [Terrain, water and atmosphere](relief/) | 8 |
| [Tilted views and site selection](horizon/) | 7 |
| [Models, rooms and terrain](models/) | 20 |
| [Unit silhouettes](units/) | 27 |
| [Unit close-ups](details/) | 27 |
| [Campaign and tactical views](field/) | 8 |
| [Tactical rendering trials](rendering/) | 9 |
| [Interception hulls in Godot](hangar/) | 2 |
| [Kelp and seagrass](kelp/) | 2 |
| [Fresh workshop builds](workshop/) | 7 |
| [Fleet and base worker](ships/) | 14 |
| [Harbour equipment and furniture](quay/) | 22 |
| [Alien interiors](interior/) | 30 |
| [Ruins, wreckage and island scenery](sunken/) | 16 |
| [Aquanaut suits and equipment](aquanauts/) | 8 |
| [Aquatoid skin and crest](aquatoid/) | 4 |
| [Gauss weapons and Hydro-Jet Cannon](gauss/) | 8 |
| [Volcanic terrain](vents/) | 2 |
| [Triton deck and service hatch](triton/) | 2 |
| [Unit models in battle](deployment/) | 3 |
| [Alien craft components](ufo/) | 2 |
| [Battlefield connectivity](routes/) | 1 |
| [Survey Ship corner posts](posts/) | 2 |
| [Alien hull and lift](hatches/) | 1 |
| [Laboratory scanner optics](scanner/) | 1 |
| [Gillman, Lobster Man and Tasoth](species/) | 6 |
| [Pipeline and pyramid models](station-tiles/) | 2 |
| [Restart during alien actions](restarts/) | 1 |
| [Shared underwater lighting](caustics/) | 3 |
| [Triton door and partitions](bulkheads/) | 6 |
| [Scenery on the tactical map](scenery/) | 5 |
| [Alien hull and interior fittings](fittings/) | 4 |
| [Defence rooms in Godot](defences/) | 1 |
| [3D Model Workshop](viewer/) | 3 |
| [Triton window partition](triton-fit/) | 1 |
| [Six models in the combined build](library/) | 6 |

Only review media and captions are stored on this branch. No game data archives, installers, texture packs or playable builds are included. The comparison pairs include earlier project builds as well as upstream views. The labels identify the baseline for each pair.
