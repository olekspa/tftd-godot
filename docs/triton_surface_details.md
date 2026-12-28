# Optional Triton surface details

This opt-in Blender pass adds deck tie-down fittings and panel joins to `TRITON_02`, plus a gasketed service hatch to `TRITON_15`. It imports the existing tile GLBs and writes replacements to another directory. It leaves source generators, default artwork, tile dimensions, gameplay nodes and collision data alone. Exported parts are shallow and stay within 40 mm of the original upper surface.

The small additions use Blender primitives and four locally defined PBR materials. They need Blender 5.3.1, the project's existing `render_terrain.py` generator and the Godot 4.6.3 runtime. The Blender generator batches fittings into a single additional mesh per tile. The procedural design was developed with AI assistance. No game installation or third-party model/texture download is required.

From the repository root, create just the two stock tiles and their optional detailed variants.

```powershell
blender --background --factory-startup --python-exit-code 1 --python tools/blender/terrain/render_terrain.py -- (Join-Path $PWD "cache/triton-stock") 8 TRITON_02 TRITON_15
blender --background --factory-startup --python-exit-code 1 --python tools/blender/terrain/triton_detail.py -- cache/triton-stock/models cache/triton-detailed/models
```

Review exact before/after close-ups from the same camera and lighting.

```powershell
blender --background --factory-startup --python-exit-code 1 --python tools/blender/terrain/triton_detail_review.py -- cache/triton-stock/models/TRITON_02.glb cache/triton-detailed/models/TRITON_02.glb cache/triton-review TRITON_02
blender --background --factory-startup --python-exit-code 1 --python tools/blender/terrain/triton_detail_review.py -- cache/triton-stock/models/TRITON_15.glb cache/triton-detailed/models/TRITON_15.glb cache/triton-review TRITON_15
```

`cache/triton-review/` contains four 1440 × 1080 example renders made with Blender 5.3.1. Each pair is rendered with the same orthographic framing, Cycles settings and lighting. Run the headless regression against stock and detailed outputs.

```powershell
godot --headless --path project --script ../tests/triton_detail.gd -- ../cache/triton-stock/models ../cache/triton-detailed/models
```

The regression imports both GLBs through Godot's glTF parser, counts triangles and compares transformed mesh bounds. It requires a single additional mesh per tile, added triangles, unchanged horizontal footprint and lower datum, and 12–40 mm of added top detail. A negative control can be checked by pointing both arguments at the stock folder. It must exit nonzero because neither tile gains geometry.

The generated GLBs are intentionally not part of this change. A maintainer can opt into the detail by copying the two reviewed variants into the generated terrain-model cache. This keeps the change independently reviewable and avoids committing cache output or altering the default tile generator.
