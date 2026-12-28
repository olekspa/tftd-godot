# Tactical alien craft corner posts

The battle renderer looks for the two static corner posts `UINT3_09.glb`
and `UINT3_10.glb` in `cache/fidelity/aaa/models`. Build these with the
Blender model workshop and keep the regular terrain models installed. This
loader can be built and tested with the original models alone.

Each replacement is read on first placement and shared by all occurrences
of that post in the current terrain bank. The original geometry still
drives tile picking and placement. The drawn instance keeps its regular fog,
damage and cutaway logic. Doors, lift floors and other animated or walkable
pieces keep their existing models.

A replacement needs a single PBR surface, 4096 × 4096 albedo, normal,
packed occlusion/roughness/metallic and emissive maps, and minimum and
maximum bounds within 25 mm of the installed model. Use trusted local bakes.
A missing or mismatched post keeps the installed mesh. To select another
directory set `TFTD_TILE_DIR` to an absolute path. Set it to `stock` to
skip the workshop entirely. Restart after changing files.

## Check the Survey Ship

Rebuild the native extension and import the project. Supply local game data,
the original terrain and craft models. Run from the checkout root.

```powershell
$env:TFTD_TILE_DIR = "stock"
godot --headless --path project --script ../tests/workshop_posts.gd -- stock
# With both workshop GLBs installed
$env:TFTD_TILE_DIR = ""
godot --headless --path project --script ../tests/workshop_posts.gd -- detail
```

Compare the placement hashes for the two runs. Both should report eight
instances, two unique resources, and zero failures. The test also checks
fog before and after revealing the map. To exercise the bounds guard,
copy each GLB under the other post's name into a separate directory,
point `TFTD_TILE_DIR` there and run the stock check again.

The four maps per model increase load time and texture memory. The on-disk
size of a compressed GLB is a poor measure of its GPU memory cost. No
low-memory GPU performance measurements are available.
