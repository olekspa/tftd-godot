"""Run the graphics preview checks from a prepared checkout. See docs/graphics-review.md."""

import argparse
import json
import os
import re
import shutil
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
LOGS = ROOT / "cache" / "graphics-checks"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--godot", default="godot", help="Godot 4.6.3 executable")
    parser.add_argument("--air-lock", action="store_true", help="requires both room variants")
    parser.add_argument("--seats", action="store_true", help="requires both Triton seat sets")
    parser.add_argument("--reef", action="store_true", help="requires stock and relief terrain sets")
    parser.add_argument("--earth", action="store_true", help="requires the full offline Earth pack")
    parser.add_argument("--benthic", action="store_true", help="requires stock and folded leaf exports")
    parser.add_argument("--workshop", action="store_true", help="requires all 175 workshop models, standard craft and weapons")
    parser.add_argument("--characters", action="store_true", help="requires all 26 generated TCR files")
    parser.add_argument("--weapons", action="store_true", help="requires both four-weapon exports")
    parser.add_argument("--vents", action="store_true", help="requires both volcanic terrain banks")
    parser.add_argument("--triton", action="store_true", help="requires deck and hatch comparison sets")
    parser.add_argument("--laboratory", action="store_true", help="requires both Laboratory exports")
    parser.add_argument("--fauna", action="store_true", help="requires six alien surface exports")
    parser.add_argument("--model-banks", action="store_true",
                        help="check installed scenery, fitted Triton parts, defence rooms and the viewer")
    args = parser.parse_args()
    LOGS.mkdir(parents=True, exist_ok=True)
    failures = []

    def check(label, command, success, orbit=False, overview=False):
        env = dict(os.environ, TFTD_EARTH_8K=str(int(overview)))
        env.pop("TACTICAL_ZOOM_CAPTURE_DIR", None)
        env.pop("TFTD_CRAFT_PREVIEW_DIR", None)
        env.pop("TFTD_CREATURE_DIR", None)
        env.pop("TFTD_TILE_DIR", None)
        if label == "interception_models":
            env["TFTD_CRAFT_PREVIEW_DIR"] = "stock"
        if label in ("posts-stock", "fitted-stock"):
            env["TFTD_TILE_DIR"] = "stock"
        if orbit is None or label.startswith("earth"):
            env.pop("TFTD_ORBIT", None)
        else:
            env["TFTD_ORBIT"] = str(int(orbit))
        log = LOGS / (label + ".log")
        try:
            with log.open("wb") as output:
                result = subprocess.run(command, cwd=ROOT, env=env, stdout=output,
                                        stderr=subprocess.STDOUT, timeout=900 if label in ("workshop", "scenery") else 360, check=False)
        except (OSError, subprocess.TimeoutExpired) as exc:
            print(f"{label} failed to run: {exc}")
            failures.append(label)
            return
        text = log.read_text(encoding="utf8", errors="replace")
        errors = re.search(r"(?m)^(?:SCRIPT ERROR|ERROR|FAIL|SKIP):", text)
        if result.returncode or errors or not re.search(success, text, re.MULTILINE):
            failures.append(label)
            print(f"{label} FAILED, see {log}")
        else:
            print(f"{label} passed")

    def scene(test, success, orbit=False, overview=False):
        command = [args.godot, "--headless", "--path", "project", "--fixed-fps", "60",
                   "--script", f"../tests/{test}.gd"]
        label = test + ("-8k" if overview else "-orbit" if orbit else "")
        if orbit is None:
            label += "-default"
        check(label, command, success, orbit, overview)

    check("mesh-audit", [sys.executable, "tests/audit_meshes.py"], r"^OK$")
    scene("geoscape", r"^FAILS=0$")
    scene("geoscape_pointer", r"^Geoscape pointer: \d+ checks, 0 failures$")
    scene("geoscape_pointer", r"^Geoscape pointer: \d+ checks, 0 failures$", orbit=None)
    scene("orbit_panel", r"^Orbit panel \d+ checks FAILS=0$")
    scene("sonar_controls", r"^FIVE SECOND PASS$")
    scene("base_raid", r"^CINEMATIC AND AUDIO PASS$")
    scene("campaign_start", r"^NEW GAME AND SERVICE PASS$")
    scene("alien_turn_restart", r"^FAILS=0$")
    scene("tactical_inspection_zoom", r"^TACTICAL INSPECTION ZOOM \d+ checks, FAILS=0$")
    check("deployment-connectivity", [
        args.godot, "--headless", "--path", "project", "--fixed-fps", "60",
        "--script", "../tests/battlefield.gd", "--", "--reachability-only",
    ], r"^reachability deployments: 12 seeds, FAILS=0$")
    if args.model_banks:
        check("scenery-converter", [
            sys.executable, "-B", "tools/blender/terrain/test_prepare_scenery.py",
        ], r"^OK$")
        check("scenery", [
            args.godot, "--headless", "--path", "project", "--fixed-fps", "60",
            "--script", "../tests/scenery_bank.gd", "--", "ISLAND", "PORT", "PIPES", "PLANE",
            "ATLAN", "MU", "GAL", "ALART", "GRUNGE", "CRYPT", "SEABED", "MSUNK",
        ], r"^Scenery checks 12 FAILS=0$")
        check("defences", [
            args.godot, "--headless", "--path", "project", "--script", "../tests/base3d_defences.gd",
            "--", "installed",
        ], r"^FAILS=0$")
        scene("model_workshop_viewer", r"^MODEL WORKSHOP \d+ checks, models=\d+, FAILS=0$")
        for mode in ("stock", "detail"):
            check("fitted-" + mode, [
                args.godot, "--headless", "--path", "project", "--fixed-fps", "60",
                "--script", "../tests/workshop_triton.gd", "--", mode,
            ], r"^Triton checks FAILS=0$")
        hashes = []
        for mode in ("stock", "detail"):
            path = LOGS / f"fitted-{mode}.log"
            text = path.read_text(encoding="utf8", errors="replace") if path.exists() else ""
            hashes.extend(re.findall(r"^Triton \w+ terrain=(-?\d+) ", text, re.MULTILINE))
        if len(hashes) != 2 or hashes[0] != hashes[1]:
            failures.append("fitted-placement")
            print("fitted-placement FAILED, compare the Triton placement hashes")
        else:
            print("fitted-placement passed")
    if args.air_lock:
        scene("air_lock_variants", r"^Air Lock comparison PASS$")
    if args.seats:
        models = ROOT / "cache/triton-seat-review"
        check("triton-stations", [
            args.godot, "--headless", "--path", "project", "--script", "../tests/triton_stations.gd",
            "--", str(models / "stock/models"), str(models / "detailed/models"),
        ], r"^TRITON_STATIONS=PASS$")
        check("triton-geometry", [
            sys.executable, "tools/blender/audit_meshes.py", str(models / "detailed/models"), "--strict",
        ], r'^\s*"files": \{')
    if args.reef:
        scene("seabed_materials", r"^Seabed materials FAILS=0$")
        check("reef-relief", [
            args.godot, "--headless", "--path", "project", "--script", "../tests/reef_relief.gd",
            "--", str(ROOT / "cache/reef-stock"), str(ROOT / "cache/reef-relief"),
        ], r"^REEF RELIEF 70 GLBs, FAILS=0$")
    scene("craft_preview", r"^Craft preview FAILS=0$")
    if args.benthic:
        check("benthic", [
            args.godot, "--headless", "--path", "project", "--script", "../tests/benthic.gd",
            "--", str(ROOT / "cache/stock"), str(ROOT / "cache/benthic"),
        ], r"^Benthic comparison 70 tiles, FAILS=0$")
    if args.characters:
        check("native-model-selection", [
            sys.executable, "tests/creature_preview.py", "--godot", args.godot,
        ], r"^CREATURE PREVIEW PASS$")
        for bank, count in (("aquanaut", 24), ("aquatoid", 2)):
            check(bank, [
                sys.executable, "tools/blender/check_creature_detail.py", bank, "--godot", args.godot,
            ], rf"^Verified {count} {bank} meshes$")
    if args.weapons:
        check("weapon-details", [
            args.godot, "--headless", "--path", "project", "--script", "../tests/weapon_details.gd",
            "--", str(ROOT / "cache/weapons-stock/models"), str(ROOT / "cache/weapons-detail/models"),
        ], r"^Weapon detail checks FAILS=0$")
    if args.vents:
        check("volcanic-fissures", [
            args.godot, "--headless", "--path", "project", "--script", "../tests/volcanic_fissures.gd",
            "--", str(ROOT / "cache/volcanic-stock"), str(ROOT / "cache/volcanic-fissured"),
        ], r"^VOLCANIC BANK 78 models, 9 changed, FAILS=0$")
        check("volcanic-geometry", [
            sys.executable, "tools/blender/audit_meshes.py", "cache/volcanic-fissured", "--strict",
        ], r'^\s*"errors": 0$')
    if args.triton:
        check("triton-detail", [
            args.godot, "--headless", "--path", "project", "--script", "../tests/triton_detail.gd",
            "--", str(ROOT / "cache/triton-stock/models"), str(ROOT / "cache/triton-detailed/models"),
        ], r"^PASS Triton detail regression$")
        check("triton-detail-geometry", [
            sys.executable, "tools/blender/audit_meshes.py", "cache/triton-detailed/models", "--strict",
        ], r'^\s*"errors": 0$')
    if args.laboratory:
        check("laboratory", [
            sys.executable, "tools/blender/base/test_laboratory_detail.py",
            "cache/laboratory-stock/models/Laboratory.glb", "cache/laboratory-detailed/models/Laboratory.glb",
            "--godot", shutil.which(args.godot) or args.godot,
        ], r"^Verified default Laboratory detail and stock regression$")
    if args.fauna:
        check("alien-surfaces", [
            sys.executable, "tools/blender/test_fauna_detail.py", args.godot,
        ], r"^FAUNA GODOT 3 species, 6 native meshes, bounds and rig passed$")
        check("alien-surfaces-installed", [
            args.godot, "--headless", "--path", "project", "--script", "../tests/fauna_detail.gd", "--", "detail",
        ], r"^FAUNA DETAIL FAILS=0$")
    if args.workshop:
        catalog = subprocess.check_output([sys.executable, "-B", "tools/blender/workshop/build.py", "list"],
                                          cwd=ROOT, text=True).splitlines()
        groups = {row.split()[0]: row.split()[1:] for row in catalog if row.strip()}
        required = {k for family in groups.values() for k in family}
        installed = set(json.loads((ROOT / "cache/fidelity/aaa/manifest.json").read_text(encoding="utf8")))
        if required != installed:
            raise SystemExit(f"Missing workshop models {sorted(required - installed)}, "
                             f"unexpected keys {sorted(installed - required)}")
        print(f"Workshop scope: {len(installed)} local bakes, {len(required)} recipes")
        check("workshop", [
            args.godot, "--headless", "--path", "project",
            "--script", "../tools/blender/workshop/verify.gd", "--", "all",
        ], rf"^Workshop GLB checks {len(installed)}/{len(installed)}$")
        for mode in ("stock", "detail"):
            check("posts-" + mode, [
                args.godot, "--headless", "--path", "project", "--script", "../tests/workshop_posts.gd", "--", mode,
            ], rf"^Workshop posts {mode} instances=8 unique=2 .* FAILS=0$")
        scene("interception_models", r"^FAILS=0$")
        check("alternate-hulls", [
            args.godot, "--headless", "--path", "project", "--script", "../tests/interception_models.gd",
        ], r"^FAILS=0$")
    if args.earth:
        check("earth-pages", [sys.executable, "tests/earth_pages.py"], r"^OK$")
        scene("earth", r"^Earth \d+ checks FAILS=0$", True, True)
        scene("earth", r"^Earth \d+ checks FAILS=0$", True)
        scene("earth_mouse", r"^Mouse \d+ checks FAILS=0$", True)
        scene("geoscape_pointer", r"^Geoscape pointer: \d+ checks, 0 failures$", True)
        scene("earth_cities", r"^earth_cities: .* checks passed$", True)
        scene("earth_planet", r"^PLANET .* FAILS=0$", True)
        scene("geoscape", r"^FAILS=0$", True)
        scene("sonar_controls", r"^FIVE SECOND PASS$", True)
        scene("base_raid", r"^CINEMATIC AND AUDIO PASS$", True)
    return int(bool(failures))


if __name__ == "__main__":
    raise SystemExit(main())
