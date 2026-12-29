# The Geoscape

The Geoscape shows the world, campaign clock, bases, X-COM craft, alien contacts and
sites. It connects campaign management to tactical missions and interception battles. This guide describes the version
on the repository's `main` branch.

> **Graphics work is on a separate branch.** The higher-detail orbital globe preview and its implementation notes are
> in the public [`graphics` branch](https://github.com/olekspa/tftd-godot/blob/graphics/docs/geoscape-orbit.md).
> The globe and terrain changes from that branch are not part of the `main` branch described here. See the
> [graphics overview](graphics.md) for the current branch map and screenshots.

## Starting a campaign

Run `godot --path project` from the repository root. The main menu offers **Skirmish**, **New Game**, **Battle Only**,
**Load Game**, **Terrain**, **Settings** and **Quit**. New Game starts a campaign at the selected difficulty, with an
optional Ironman save. Load Game opens the campaign records screen. Battle Only starts a selected tactical mission
without a campaign. Skirmish opens the mission setup screen. Terrain opens the terrain gallery.

Use this command to launch a standalone battle for testing.

```text
godot --path project -- --seed=4 --hour=12
```

Run the headless Geoscape check from the repository root.

```text
godot --path project --headless --script ../tests/geoscape.gd
```

## Globe and controls

The globe uses the game's `WORLD.DAT`, `TEXTURE.DAT` and Geoscape palette from the local game data. `WORLD.DAT` stores
each polygon in 20 bytes. Four longitude and latitude pairs in eighths of a degree precede the texture number. A fourth longitude of -1 marks a triangle. In *Terror from the Deep*, the 733 polygons describe seas. The remaining area is land.
`TEXTURE.DAT` contains 39 tiles of 32 by 32 pixels, in three sets of thirteen for three camera distances. The map is
painted in memory when the Geoscape opens. The files are read from the user's game data and are not copied into this
repository.

On the globe, longitude 0 faces +Z, east turns toward +X, and north is +Y. A map
tile repeats every eight degrees. The globe is shaded for day and night from the campaign clock and season. This
`main`-branch implementation uses the original game's map and texture set. It does not provide the higher-resolution
global terrain relief in the separate graphics branch.

Drag with the left mouse button to rotate the globe. Use the mouse wheel or the panel's zoom buttons to zoom. The
panel's turn buttons adjust the view in steps. The six speed buttons advance campaign time. **Space** pauses or resumes
the clock. The **Bases**, **Graphs**, **Ufopaedia**, **Funding**, **Intercept** and **Options** buttons open the
corresponding campaign screens or actions. The clock begins at noon on 1 January 2040. Its six speeds advance by 5
seconds, 1 minute, 5 minutes, 30 minutes, 1 hour or 1 day per tick. The calendar includes leap years.

## Campaign systems

The saved campaign tracks bases and facilities, personnel, craft and equipment, alien vessels and contacts, mission
sites, research, production, funding, score, campaign history and recovery. The campaign desk provides the records,
base operations, research, manufacture, graphs, Ufopaedia, funding and settings screens. Research and production
progress with campaign time, while alien activity, contact detection, mission sites, craft movement, interception
opportunities and monthly events update the campaign.

Craft can be sent to eligible sites or detected alien contacts. The campaign tracks craft condition, crew, equipment,
fuel and return trips. Interception availability depends on contact and craft state. Selecting an interception opens
the 3D underwater interception scene, whose result is applied back to the campaign. Selecting a mission site prepares
its tactical deployment from the campaign and site state. Returning from battle applies the outcome, casualties and
recovery to the campaign and resumes the Geoscape.

## Source map

| File | Responsibility |
|---|---|
| `src/loaders/tftd_geo.*` | Reads `WORLD.DAT`, `TEXTURE.DAT` and the Geoscape palette. |
| `src/bridge/tftd_geo_world.*` | Builds the sea map used by the globe material and resolves a sea at a point. |
| `project/geoscape/geo_math.gd` | Globe coordinates, nautical-mile distances, great-circle movement, sun position and local time. |
| `project/geoscape/geo_clock.gd` | Campaign clock, calendar and time-speed steps. |
| `project/geoscape/geo_state.gd` | Campaign data, saves, craft movement, contacts, mission setup and applied results. |
| `project/geoscape/geoscape.gd`, `globe.gdshader` | Geoscape scene, globe, camera, markers, panel and campaign interactions. |
| `project/geoscape/main_menu.gd` | Main menu and campaign, skirmish and battle entry points. |
| `project/geoscape/geo_art.gd`, `art_screen.gd` | Reads and draws original 320 by 200 game screens, palette, background tints and fonts at integer pixel scale. |
| `project/geoscape/geo_music.gd` | Reads menu, Geoscape and interception tunes from game data and keeps the shared player across strategy screens. |

## Tactical handoff

Mission setup is carried into the battle through campaign mission state. It includes the deployment and terrain,
selected craft, local time and depth, and the available squad. When battle ends, its result returns to the campaign for
the debrief and recovery flow. The Geoscape then resumes with the updated campaign state.
