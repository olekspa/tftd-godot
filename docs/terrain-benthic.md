# Kelp and seagrass

Pass `--benthic` after the output directory to give the ten `WEEDS` tiles closed,
folded blades and a second layer of finer leaves. The standard export keeps
the low-cost ribbon geometry. Both use the existing vertex colors, tile names
and placement. No game data or additional Blender packages are needed.

Run these commands from the repository root. Supply an optional library
filename after the output directory if you also want a Blender file.

```powershell
blender -b --factory-startup --python-exit-code 1 -P tools/blender/terrain/build_coral.py -- cache/stock
blender -b --factory-startup --python-exit-code 1 -P tools/blender/terrain/build_coral.py -- cache/benthic --benthic
godot --headless --path project --script ../tests/benthic.gd -- (Resolve-Path cache/stock) (Resolve-Path cache/benthic)
```

Each tile gains 5,492 triangles. For example, `WEEDS_03` goes from 6,160 to
11,652. The test imports both versions of all ten tiles and compares the
other 60 GLBs by hash. Use the same Blender version for both exports. These
review directories keep the game's existing model cache intact.
