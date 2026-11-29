#!/usr/bin/env python3
"""Generate and compile an all-roots import file."""
import os
import re
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent

def discover_roots():
    text = (ROOT / "lakefile.toml").read_text()
    m = re.search(r"roots\s*=\s*\[(.*?)\]", text, re.DOTALL)
    if not m:
        raise ValueError("no roots found")
    return [s.strip().strip('"') for s in m.group(1).split(",") if s.strip()]

def main():
    roots = discover_roots()
    print(f"Roots: {len(roots)}")
    with tempfile.NamedTemporaryFile(mode="w", suffix=".lean", delete=False) as tf:
        tf.write("\n".join(f"import {r}" for r in roots) + "\n")
        tmp = tf.name
    try:
        env = os.environ.copy()
        env["LEAN_PATH"] = str(ROOT / ".lake/build/lib/lean")
        proc = subprocess.run(
            ["lean", tmp],
            capture_output=True,
            text=True,
            cwd=str(ROOT),
            env=env,
            timeout=300,
        )
        if proc.returncode == 0:
            print("ALL-ROOTS IMPORT PASS")
            return 0
        else:
            print("ALL-ROOTS IMPORT FAIL")
            print(proc.stdout)
            print(proc.stderr)
            return 1
    finally:
        os.unlink(tmp)

if __name__ == "__main__":
    sys.exit(main())
