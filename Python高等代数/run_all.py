"""Run every chapter example and stop at the first failure."""

from __future__ import annotations

import subprocess
import sys
from pathlib import Path


ROOT = Path(__file__).resolve().parent


def main() -> None:
    scripts = sorted(ROOT.glob("*/code/[0-9][0-9]_*.py"))
    if not scripts:
        raise RuntimeError("no chapter scripts found")

    for script in scripts:
        print(f"\n=== {script.relative_to(ROOT)} ===")
        subprocess.run([sys.executable, str(script)], check=True)

    print(f"\nAll {len(scripts)} chapter examples passed.")


if __name__ == "__main__":
    main()
