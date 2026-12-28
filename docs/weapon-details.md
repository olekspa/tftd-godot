# Optional marine ordnance detailing

Run the normal item builders with `--ordnance-detail` to make a second set of
four human weapons. The pass adds flush fasteners, small cooling louvers,
charge indicators and equipment fittings inside the original model bounds.
It uses the existing palette, inventory camera and mesh kit. Without the flag,
the regular item generation remains unchanged.

Supported item IDs and names verified against the upstream builders are 00
(Gauss Rifle), 05 (Gauss Pistol), 06 (Heavy Gauss) and 07 (Hydro-Jet Cannon).
With the flag and no item IDs the generator builds just these four items.
It rejects unsupported selections before creating output.

Set `BLENDER_EXE` and `GODOT_EXE` in PowerShell to the installed executable
paths. Run these commands from the repository root. Output locations are built
from the current directory so Blender can write reliably even when it changes
its own process directory during startup.

```powershell
$repo = (Get-Location).Path
$stock = Join-Path $repo "cache/stock"
$detail = Join-Path $repo "cache/detail"
& $env:BLENDER_EXE -b --factory-startup --python-exit-code 1 `
  -P tools/blender/items/render_items.py -- $stock 8 0 5 6 7
& $env:BLENDER_EXE -b --factory-startup --python-exit-code 1 `
  -P tools/blender/items/render_items.py -- $detail 8 0 5 6 7 --ordnance-detail
& $env:GODOT_EXE --headless --path project --script ../tests/weapon_details.gd `
  -- (Join-Path $stock "models") (Join-Path $detail "models")
```

The Godot check imports both versions. It requires every detailed model to add
geometry while retaining the original model bounds. A negative control runs the
stock directory as both inputs. It should report four failures and exit nonzero.

Generated GLBs and inventory pictures stay under `cache/`. The procedural
additions were developed with AI assistance and use the existing item kit.
