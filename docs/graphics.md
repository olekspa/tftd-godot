# Graphics field guide

The images on the [front page](../README.md) and in this gallery are Godot captures from a local integration build called **Unified**. Open any image at full resolution. The globe and tactical views are 3840 × 2160 JPEGs. The panel details below are lossless crops from 1920 × 1080 captures.

[![Daylight over Africa, Europe and the Indian Ocean in Orbit mode](images/unified/clouds.jpg)](images/unified/clouds.jpg)

## Geoscape command panel

[Build the graphics branch](https://github.com/olekspa/tftd-godot/blob/graphics/README.md#build-from-source) to use this panel. It appears on the standard globe with rotation and zoom controls. The optional [Earth pack](#try-the-orbital-geoscape) adds the three map views, **Tilt** and **Labels** shown below. Set `TFTD_ORBIT=0` to restore the classic globe and panel.

The six campaign commands are back at the top, with funds, the clock and the original two-column speed layout below. The first two captures show the same instant. The third shows the clock paused at the end of a leap year.

| Earlier panel | Unified · Running | Unified · Paused |
| --- | --- | --- |
| [![Earlier panel with numbered sections and three speed columns](images/unified/panel-earlier.png)](images/unified/panel-earlier.png) | [![Revised panel at 11:07:35 with the five-second speed selected](images/unified/panel-running.png)](images/unified/panel-running.png) | [![Paused gold clock at 23:59:59 with the Resume button, 30-minute speed and Chart view](images/unified/panel-paused.png)](images/unified/panel-paused.png) |

The clock uses fixed-width digits so the time stays steady as it advances. When paused, the clock turns gold and **Pause** changes to **Resume**. The checkmark keeps track of the selected speed. Use the gold arrows to turn the globe, **Tilt** to look along the surface and **Labels** to show or hide place names.

## Try the orbital Geoscape

1. Follow the [source build instructions](../README.md#build-from-source) on the [graphics branch](https://github.com/olekspa/tftd-godot/tree/graphics). Use your own English game data.
2. Follow [Build and check](https://github.com/olekspa/tftd-godot/blob/graphics/docs/geoscape-orbit.md#build-and-check) to assemble and verify the local Earth pack. Start with the global overview. The higher resolution terrain pages are a separate build and require additional storage.
3. Start a campaign. If the classic globe appears, check the pack verification output and make sure `TFTD_ORBIT` is not set to `0`. The Earth layers stay on disk during play.

| Action | Input |
| --- | --- |
| Turn the planet | Left or middle drag |
| Move closer to the location under the cursor | Wheel up. Wheel down pulls back. |
| Look along the surface | Right drag vertically, or Shift + left drag. Use Shift during base placement to keep right-click available for cancellation. |
| Toggle the tilted view | T outside dialogs and base placement |
| Cycle Orbit, Seabed and Chart | O |
| Toggle geographic annotations | L |
| Pause the campaign clock | Space |

Try following the coast at dusk, then switch to Seabed without changing location. The low-angle view makes the shelf break easier to see. If a coastal base location seems wrong, switch to Chart. The rules still use the original `WORLD.DAT` polygons, which can disagree with the satellite coastline.

## Tactical comparisons

These are matched views from the same development project. The earlier column is a comparison setting or earlier asset pass. It does not represent a particular upstream release.

| Earlier | Revised |
| --- | --- |
| [![Earlier Triton exterior with the roof cut away](images/unified/triton-earlier.jpg)](images/unified/triton-earlier.jpg) | [![Fitted hull panels and updated deck lighting](images/unified/triton.jpg)](images/unified/triton.jpg) |
| [![Alien colony with the earlier terrain meshes](images/unified/colony-earlier.jpg)](images/unified/colony-earlier.jpg) | [![Revised colony with the glowing Synomium device](images/unified/colony.jpg)](images/unified/colony.jpg) |
| [![Earlier Aquanaut glove material](images/unified/gloves-earlier.jpg)](images/unified/gloves-earlier.jpg) | [![New grip surface, wrist seals and knuckle contours](images/unified/gloves.jpg)](images/unified/gloves.jpg) |

The **Aquanaut** images are 1600 × 1440 inspection renders of the rigged game model. Both use the same pose and studio lights. Look at the transition from the wrist computer to the textured palm.

The **Triton** pair shows the transport in the tactical game. Compare its nose glazing, wing surfaces and the light around the open cabin. The **colony** pair uses a locked inspection camera in map block `A_BASE15`. Both views use the local NVIDIA renderer at native 4K with Ray Reconstruction. The revised scene loads nearby high-resolution materials and keeps the device’s light attached to its tile.

## Interception comparisons

The earlier D.U.P. launcher encloses three tubes in a single box. The revised model exposes the cylinders beneath two clamps. On the Ajax torpedo, follow the coloured bands back to the fins and the shrouded propulsor.

| Earlier | Revised |
| --- | --- |
| [![Earlier D.U.P. launcher with a flat lower housing](images/unified/dup-earlier.png)](images/unified/dup-earlier.png) | [![Three D.U.P. launch tubes with retaining clamps and machined rims](images/unified/dup.png)](images/unified/dup.png) |
| [![Earlier Ajax torpedo seen from the tail](images/unified/ajax-earlier.png)](images/unified/ajax-earlier.png) | [![Revised Ajax with a shrouded propulsor, fins and red bands](images/unified/ajax.png)](images/unified/ajax.png) |

These are inspection renders of the models loaded by the interception scene. Both columns use the same lighting, camera angles and framing procedure. The NVIDIA build renders at 2560 × 1440 and uses DLSS to produce the 3840 × 2160 PNGs. The revised models had their 4096 × 4096 material maps loaded before capture.

The three launchers and two torpedoes keep their existing firing and guidance points. Unified can switch to the earlier models for comparison. The weapon rules and damage values stay the same.

## What is public?

The [graphics branch review](https://github.com/olekspa/tftd-godot/blob/graphics/docs/graphics-review.md) lists public changes. See the [model workshop](https://github.com/olekspa/tftd-godot/blob/graphics/docs/model_workshop_viewer.md), [Air Lock](https://github.com/olekspa/tftd-godot/blob/graphics/docs/air-lock.md) and [craft preview](https://github.com/olekspa/tftd-godot/blob/graphics/docs/craft-preview.md) for focused tests. The [review media branch](https://github.com/olekspa/tftd-godot/tree/review-media) preserves earlier comparisons.

The latest cloud shading, additional scenery sets, streamed material cache and NVIDIA tactical configuration shown here remain specific to Unified. The [main campaign guide](geoscape.md) describes the default source branch.

## Earth data and credits

* [NASA Blue Marble Next Generation](https://science.nasa.gov/earth/earth-observatory/blue-marble-next-generation/) supplies the July 2004 land composite by Reto Stöckli, NASA Earth Observatory.
* [NASA Earth at Night](https://science.nasa.gov/earth/earth-observatory/earth-at-night/maps/) supplies the 2016 Black Marble VIIRS night lights.
* [Blue Marble cloud imagery](https://science.nasa.gov/earth/earth-observatory/the-blue-marble-true-color-global-imagery-at-1km-resolution/) is by Reto Stöckli with enhancements by Robert Simmon.
* [NOAA NCEI ETOPO 2022](https://doi.org/10.25921/fd45-gt74) provides global land elevation and ocean depth.

The campaign clock controls sunlight. The images combine historical observations with animated clouds. Terrain is exaggerated for readability and depth estimates are approximate. NASA and NOAA do not endorse this project.
