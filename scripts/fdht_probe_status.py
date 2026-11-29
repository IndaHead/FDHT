#!/usr/bin/env python3
"""
FDHT probe status scanner.

Compiles every research/probes/**/*.lean file against the built library.
Probe failures are non-blocking research evidence.
Exit 0 unless infrastructure failure.
"""

import argparse
import os
import subprocess
import sys
from pathlib import Path


def find_probes(repo_root: Path) -> list[Path]:
    probe_dir = repo_root / "research" / "probes"
    if not probe_dir.exists():
        return []
    return sorted(probe_dir.rglob("*.lean"))


def compile_probe(repo_root: Path, probe: Path, lean_path: str) -> dict:
    env = os.environ.copy()
    env["LEAN_PATH"] = lean_path
    try:
        result = subprocess.run(
            ["lean", str(probe)],
            cwd=repo_root,
            capture_output=True,
            text=True,
            env=env,
            timeout=120,
        )
        first_error = ""
        if result.returncode != 0:
            for line in result.stderr.splitlines() + result.stdout.splitlines():
                if "error:" in line:
                    first_error = line.strip()[:200]
                    break
        return {
            "path": str(probe.relative_to(repo_root)),
            "status": "PASS" if result.returncode == 0 else "FAILED",
            "exit": result.returncode,
            "first_error": first_error,
        }
    except subprocess.TimeoutExpired:
        return {
            "path": str(probe.relative_to(repo_root)),
            "status": "FAILED",
            "exit": -1,
            "first_error": "TIMEOUT",
        }
    except Exception as e:
        return {
            "path": str(probe.relative_to(repo_root)),
            "status": "FAILED",
            "exit": -2,
            "first_error": str(e)[:200],
        }


def main():
    parser = argparse.ArgumentParser(description="FDHT probe status scanner")
    parser.add_argument("--repo-root", default=".")
    parser.add_argument("--markdown", action="store_true")
    args = parser.parse_args()

    repo_root = Path(args.repo_root).resolve()
    lean_path = str(repo_root / ".lake" / "build" / "lib" / "lean")

    if not Path(lean_path).exists():
        print("ERROR: library not built", file=sys.stderr)
        sys.exit(2)

    probes = find_probes(repo_root)
    if not probes:
        print("ERROR: no probes found", file=sys.stderr)
        sys.exit(2)

    results = []
    for probe in probes:
        results.append(compile_probe(repo_root, probe, lean_path))

    pass_count = sum(1 for r in results if r["status"] == "PASS")
    fail_count = len(results) - pass_count

    if args.markdown:
        print("## Non-blocking research probe status\n")
        print("Probe failures do not fail the permanent-library trust gate.\n")
        print("| path | status | exit | first error |")
        print("|------|--------|------|-------------|")
        for r in results:
            err = r["first_error"].replace("|", "\\|") if r["first_error"] else ""
            print(f"| {r['path']} | {r['status']} | {r['exit']} | {err} |")
        print(f"\nTotal: {len(results)}, PASS: {pass_count}, FAILED: {fail_count}")
    else:
        for r in results:
            print(f"{r['status']}\t{r['exit']}\t{r['path']}")
            if r["first_error"]:
                print(f"  {r['first_error']}")
        print(f"\nTotal: {len(results)}, PASS: {pass_count}, FAILED: {fail_count}")

    print("\nprobe failure is non-blocking research evidence")
    sys.exit(0)


if __name__ == "__main__":
    main()
