# Optional Triton crew stations

The two seats in the Triton occupy terrain records 38 and 39. Record 38 has its back to the west. Both variants keep the original floor contact, height and facing. The revised frames add contoured cushions, headrests, restraints, armrests, a sprung column and a bolted deck flange.

The Blender generator writes two GLBs, two editable `.blend` files and `triton-stations.json` under the chosen output folder's `models` directory. The native terrain loader applies the existing Triton paint shader to the seven surfaces. The shader interprets the material colors and roughness, so expect a different finish from a studio render. These models use material colors without new texture maps.

## Compare both sets

Run from the repository root with Blender 5.3. These commands leave the active terrain cache alone.

```powershell
blender -b --factory-startup --python-exit-code 1 --python tools/blender/terrain/render_terrain.py -- cache/triton-seat-review/stock 8 TRITON_38 TRITON_39
blender -b --factory-startup --python-exit-code 1 --python tools/blender/terrain/triton_stations.py -- cache/triton-seat-review/detailed
blender -b --factory-startup --python-exit-code 1 --python tools/blender/terrain/compare_triton_stations.py -- cache/triton-seat-review/stock/models cache/triton-seat-review/detailed/models cache/triton-seat-review/comparison.png
```

Open `cache/triton-seat-review/comparison.png` to compare record 39 under the same orthographic camera and studio lights. The original is on the left.

## Check in Godot

After the [source build and initial project import](../README.md#build-from-source), run the following command from the repository root.

```powershell
godot --headless --path project --script ../tests/triton_stations.gd -- ../cache/triton-seat-review/stock/models ../cache/triton-seat-review/detailed/models
```

The test imports all four GLBs, measures transformed bounds and checks that each revised seat fits the original footprint and retains its height within 1 mm. It checks the 2 m tile width and 2.4 m level height, at least seven surfaces, at least six distinct material colors and a limit of 50,000 triangles per detailed station. This limit guards against accidental increases in mesh complexity. It does not establish a frame rate.

## Try in a battle

Generate the usual Blender Triton terrain first. Back up any custom versions of `TRITON_38.glb` and `TRITON_39.glb` from `cache/terrain/models`. Copy only those two GLBs from `cache/triton-seat-review/detailed/models` into that directory. Start a fresh battle with the Blender craft and inspect the cabin on the lowest level.

To restore the original seats, copy the same two filenames from `cache/triton-seat-review/stock/models` or your backup into `cache/terrain/models` and restart the battle. Running the standard Triton generator again also restores the original seats.
