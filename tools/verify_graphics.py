"""Run the graphics preview checks from a prepared checkout. See docs/graphics-review.md."""

import argparse
import os
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
LOGS = ROOT / "cache" / "graphics-checks"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--godot", default="godot", help="Godot 4.6.3 executable")
    parser.add_argument("--air-lock", action="store_true", help="requires both room variants")
    parser.add_argument("--earth", action="store_true", help="requires the full offline Earth pack")
    args = parser.parse_args()
    LOGS.mkdir(parents=True, exist_ok=True)
    failures = []

    def check(label, command, success, orbit=False, overview=False):
        env = dict(os.environ, TFTD_ORBIT=str(int(orbit)), TFTD_EARTH_8K=str(int(overview)))
        log = LOGS / (label + ".log")
        try:
            with log.open("wb") as output:
                result = subprocess.run(command, cwd=ROOT, env=env, stdout=output,
                                        stderr=subprocess.STDOUT, timeout=240)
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
        check(label, command, success, orbit, overview)

    check("mesh-audit", [sys.executable, "tests/audit_meshes.py"], r"^OK$")
    scene("geoscape", r"^FAILS=0$")
    scene("campaign_start", r"^NEW GAME AND SERVICE PASS$")
    if args.air_lock:
        scene("air_lock_variants", r"^Air Lock comparison PASS$")
    if args.earth:
        scene("earth", r"^Earth \d+ checks FAILS=0$", True, True)
        scene("earth", r"^Earth \d+ checks FAILS=0$", True)
        scene("earth_mouse", r"^Mouse \d+ checks FAILS=0$", True)
        scene("earth_cities", r"^earth_cities: .* checks passed$", True)
        scene("earth_planet", r"^PLANET .* FAILS=0$", True)
        scene("geoscape", r"^FAILS=0$", True)
    return int(bool(failures))


if __name__ == "__main__":
    raise SystemExit(main())
