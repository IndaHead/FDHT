#!/usr/bin/env python3
"""
FDHT full-declaration axiom audit.

Enumerates every project .thmInfo and .defnInfo declaration exposed through
every lakefile root, plus detection of project .axiomInfo declarations.

Coverage: project .thmInfo and .defnInfo declarations plus project .axiomInfo
detection, as exposed through every lakefile root.

Allowed axioms: propext, Quot.sound, Classical.choice.
Classical.choice is forbidden for FROZEN declarations.
Any other axiom is a failure.
Any project USERAXIOM is a failure.
"""

import argparse
import csv
import os
import re
import subprocess
import sys
import tempfile
from collections import defaultdict
from pathlib import Path

try:
    import tomllib
except ImportError:
    try:
        import tomli as tomllib
    except ImportError:
        print("ERROR: tomllib/tomli required", file=sys.stderr)
        sys.exit(2)

ALLOWED_AXIOMS = {"propext", "Quot.sound", "Classical.choice"}

FROZEN = [
    "ThreadPermutation.projectedAction",
    "ThreadPermutation.projectedAction_id",
    "ThreadPermutation.projectedAction_eq_id_of_toFun_eq",
    "ThreadPermutation.projectedAction_comp",
    "ThreadPermutation.projectedAction_inverse",
    "ThreadPermutation.projectedAction_left_inverse",
    "ThreadPermutation.projectedAction_right_inverse",
    "ThreadPermutation.projectedAction_repeat_apply",
    "ThreadPermutation.projectedAction_hasFinitePeriod",
]

LEAN_SNIPPET = '''
import Lean
import {root}

open Lean Elab Command in
#eval show CommandElabM Unit from do
  let env ← getEnv
  for (n, ci) in env.constants.toList do
    if n.isInternal then continue
    match env.getModuleIdxFor? n with
    | none => continue
    | some idx =>
      let m := env.header.moduleNames[idx.toNat]!
      if (`Init).isPrefixOf m ||
         (`Lean).isPrefixOf m ||
         (`Std).isPrefixOf m ||
         (`Lake).isPrefixOf m then
        continue
      match ci with
      | .thmInfo _ | .defnInfo _ =>
        let axs ← liftCoreM (Lean.collectAxioms n)
        IO.println s!"AX\\t{{m}}\\t{{n}}\\t{{axs}}"
      | .axiomInfo _ =>
        IO.println s!"USERAXIOM\\t{{m}}\\t{{n}}"
      | _ =>
        pure ()
'''


def load_roots(repo_root: Path) -> list[str]:
    lakefile = repo_root / "lakefile.toml"
    if not lakefile.exists():
        print(f"ERROR: {lakefile} not found", file=sys.stderr)
        sys.exit(2)
    with open(lakefile, "rb") as f:
        data = tomllib.load(f)
    for lib in data.get("lean_lib", []):
        if lib.get("name") == "fdht":
            roots = lib.get("roots")
            if not isinstance(roots, list) or not roots:
                print("ERROR: fdht roots missing or empty", file=sys.stderr)
                sys.exit(2)
            for r in roots:
                if not isinstance(r, str) or not r.strip():
                    print(f"ERROR: invalid root: {r!r}", file=sys.stderr)
                    sys.exit(2)
            if len(set(roots)) != len(roots):
                print("ERROR: duplicate roots", file=sys.stderr)
                sys.exit(2)
            return roots
    print("ERROR: no fdht lean_lib found", file=sys.stderr)
    sys.exit(2)


def normalise_axioms(raw: str) -> tuple[str, ...]:
    raw = raw.strip()
    if raw.startswith("#["):
        raw = raw[2:]
    if raw.endswith("]"):
        raw = raw[:-1]
    raw = raw.strip("[]{}")
    if not raw:
        return ()
    parts = [p.strip().strip('"').strip("'") for p in raw.split(",")]
    parts = [p for p in parts if p]
    return tuple(sorted(set(parts)))


def is_unexpected(axiom: str) -> bool:
    if axiom in ALLOWED_AXIOMS:
        return False
    if axiom == "sorryAx":
        return True
    if axiom == "Lean.ofReduceBool":
        return True
    if axiom == "Lean.trustCompiler":
        return True
    if "_native.native_decide.ax_" in axiom:
        return True
    return True


def run_root_audit(repo_root: Path, root: str, lean_path: str) -> dict:
    snippet = LEAN_SNIPPET.format(root=root)
    with tempfile.NamedTemporaryFile(
        mode="w", suffix=".lean", delete=False, dir=repo_root
    ) as f:
        f.write(snippet)
        tmp_path = f.name
    try:
        env = os.environ.copy()
        env["LEAN_PATH"] = lean_path
        result = subprocess.run(
            ["lean", tmp_path],
            cwd=repo_root,
            capture_output=True,
            text=True,
            env=env,
            timeout=300,
        )
        return {
            "root": root,
            "exit": result.returncode,
            "stdout": result.stdout,
            "stderr": result.stderr,
        }
    except subprocess.TimeoutExpired:
        return {
            "root": root,
            "exit": -1,
            "stdout": "",
            "stderr": "TIMEOUT",
        }
    finally:
        try:
            os.unlink(tmp_path)
        except OSError:
            pass


def parse_records(stdout: str) -> tuple[list[dict], list[dict]]:
    ax_records = []
    useraxiom_records = []
    for line in stdout.splitlines():
        if line.startswith("AX\t"):
            parts = line.split("\t")
            if len(parts) >= 4:
                module = parts[1]
                decl = parts[2]
                axioms = normalise_axioms(parts[3])
                ax_records.append({
                    "module": module,
                    "declaration": decl,
                    "axioms": axioms,
                })
        elif line.startswith("USERAXIOM\t"):
            parts = line.split("\t")
            if len(parts) >= 3:
                useraxiom_records.append({
                    "module": parts[1],
                    "declaration": parts[2],
                })
    return ax_records, useraxiom_records


def classify_status(axioms: tuple[str, ...], declaration: str) -> str:
    unexpected = [a for a in axioms if is_unexpected(a)]
    if unexpected:
        return "FAIL_UNEXPECTED_AXIOM"
    if declaration in FROZEN and "Classical.choice" in axioms:
        return "FAIL_FROZEN_CLASSICAL_CHOICE"
    return "PASS"


def main():
    parser = argparse.ArgumentParser(description="FDHT full-declaration axiom audit")
    parser.add_argument("--verbose", action="store_true")
    parser.add_argument("--fail-on-unexpected", action="store_true")
    parser.add_argument("--report-duplicates", action="store_true")
    parser.add_argument("--repo-root", default=".")
    args = parser.parse_args()

    repo_root = Path(args.repo_root).resolve()
    roots = load_roots(repo_root)

    lean_path = str(repo_root / ".lake" / "build" / "lib" / "lean")

    all_ax = []
    all_useraxiom = []
    root_results = []
    root_failures = []
    zero_decl_roots = []

    raw_lines = []

    for root in roots:
        if args.verbose:
            print(f"Auditing root: {root}", flush=True)
        result = run_root_audit(repo_root, root, lean_path)
        root_results.append(result)

        raw_lines.append(f"=== ROOT BEGIN: {root} ===")
        raw_lines.append(f"exit: {result['exit']}")
        raw_lines.append("--- stdout ---")
        raw_lines.append(result["stdout"])
        raw_lines.append("--- stderr ---")
        raw_lines.append(result["stderr"])

        if result["exit"] != 0:
            root_failures.append(root)
            raw_lines.append(f"ROOT FAILURE: {root}")
            raw_lines.append(f"=== ROOT END: {root} ===")
            continue

        ax_records, ua_records = parse_records(result["stdout"])
        raw_lines.append(f"parsed AX: {len(ax_records)}")
        raw_lines.append(f"parsed USERAXIOM: {len(ua_records)}")
        raw_lines.append(f"=== ROOT END: {root} ===")

        if not ax_records and not ua_records:
            zero_decl_roots.append(root)
            continue

        all_ax.extend(ax_records)
        all_useraxiom.extend(ua_records)

    # Deduplicate AX by (module, declaration)
    ax_map = {}
    consistency_failures = []
    for rec in all_ax:
        key = (rec["module"], rec["declaration"])
        if key in ax_map:
            if ax_map[key]["axioms"] != rec["axioms"]:
                consistency_failures.append({
                    "module": rec["module"],
                    "declaration": rec["declaration"],
                    "axioms_a": ax_map[key]["axioms"],
                    "axioms_b": rec["axioms"],
                })
        else:
            ax_map[key] = rec

    # Deduplicate USERAXIOM
    ua_set = set()
    for rec in all_useraxiom:
        ua_set.add((rec["module"], rec["declaration"]))

    # Classify
    matrix_rows = []
    for key in sorted(ax_map.keys()):
        rec = ax_map[key]
        status = classify_status(rec["axioms"], rec["declaration"])
        if any(cf["declaration"] == rec["declaration"] and cf["module"] == rec["module"]
               for cf in consistency_failures):
            status = "FAIL_CONSISTENCY"
        matrix_rows.append({
            "module": rec["module"],
            "declaration": rec["declaration"],
            "axioms": ",".join(rec["axioms"]) if rec["axioms"] else "",
            "status": status,
        })

    for module, decl in sorted(ua_set):
        matrix_rows.append({
            "module": module,
            "declaration": decl,
            "axioms": "",
            "status": "FAIL_USER_AXIOM",
        })

    matrix_rows.sort(key=lambda r: (r["module"], r["declaration"]))

    # FROZEN check
    frozen_failures = []
    frozen_found = set()
    for row in matrix_rows:
        if row["declaration"] in FROZEN:
            frozen_found.add(row["declaration"])
            if row["status"] != "PASS":
                frozen_failures.append(row)
    for f in FROZEN:
        if f not in frozen_found:
            frozen_failures.append({
                "module": "MISSING",
                "declaration": f,
                "axioms": "",
                "status": "FAIL_FROZEN_MISSING",
            })

    # Counts
    pass_count = sum(1 for r in matrix_rows if r["status"] == "PASS")
    fail_count = len(matrix_rows) - pass_count
    axiom_counts = defaultdict(int)
    no_axiom_count = 0
    for row in matrix_rows:
        if row["status"] == "PASS":
            if not row["axioms"]:
                no_axiom_count += 1
            else:
                for a in row["axioms"].split(","):
                    if a:
                        axiom_counts[a] += 1

    # Duplicates
    name_to_modules = defaultdict(set)
    for row in matrix_rows:
        name_to_modules[row["declaration"]].add(row["module"])
    duplicates = {n: mods for n, mods in name_to_modules.items() if len(mods) > 1}

    # Overall verdict
    failures_exist = (
        bool(root_failures)
        or bool(zero_decl_roots)
        or bool(frozen_failures)
        or bool(consistency_failures)
        or fail_count > 0
        or bool(ua_set)
    )
    verdict = "AUDIT FAIL" if failures_exist else "AUDIT PASS"

    # Write CSV
    csv_path = repo_root / "FDHT_AXIOM_MATRIX.csv"
    with open(csv_path, "w", newline="") as f:
        writer = csv.DictWriter(f, fieldnames=["module", "declaration", "axioms", "status"])
        writer.writeheader()
        writer.writerows(matrix_rows)

    # Write RAW
    raw_path = repo_root / "FDHT_AXIOM_RAW.txt"
    with open(raw_path, "w") as f:
        f.write("\n".join(raw_lines))
        f.write("\n\n=== DEDUPLICATION ===\n")
        f.write(f"consistency failures: {len(consistency_failures)}\n")
        for cf in consistency_failures:
            f.write(f"  {cf['module']}.{cf['declaration']}: {cf['axioms_a']} vs {cf['axioms_b']}\n")
        f.write("\n=== FROZEN ===\n")
        for ff in frozen_failures:
            f.write(f"  {ff['declaration']}: {ff['status']}\n")
        f.write("\n=== USERAXIOM ===\n")
        for module, decl in sorted(ua_set):
            f.write(f"  {module}.{decl}\n")
        f.write(f"\n=== VERDICT: {verdict} ===\n")

    # Write MD matrix
    md_path = repo_root / "FDHT_AXIOM_MATRIX.md"
    with open(md_path, "w") as f:
        f.write("# FDHT Axiom Matrix\n\n")
        f.write(f"Audited roots: {len(roots)}\n\n")
        f.write(f"Deduplicated declarations: {len(matrix_rows)}\n\n")
        f.write(f"USERAXIOM records: {len(ua_set)}\n\n")
        f.write("## Axiom counts\n\n")
        for a in sorted(ALLOWED_AXIOMS):
            f.write(f"- {a}: {axiom_counts.get(a, 0)}\n")
        f.write(f"- (none): {no_axiom_count}\n\n")
        f.write("## Status counts\n\n")
        status_counts = defaultdict(int)
        for row in matrix_rows:
            status_counts[row["status"]] += 1
        for s in sorted(status_counts):
            f.write(f"- {s}: {status_counts[s]}\n")
        f.write("\n## Failures\n\n")
        failures = [r for r in matrix_rows if r["status"] != "PASS"]
        if failures:
            f.write("| module | declaration | axioms | status |\n")
            f.write("|--------|-------------|--------|--------|\n")
            for r in failures:
                f.write(f"| {r['module']} | {r['declaration']} | {r['axioms']} | {r['status']} |\n")
        else:
            f.write("None.\n")
        f.write("\n## Root failures\n\n")
        if root_failures:
            for rf in root_failures:
                f.write(f"- {rf}\n")
        else:
            f.write("None.\n")
        f.write("\n## Zero-declaration roots\n\n")
        if zero_decl_roots:
            for zr in zero_decl_roots:
                f.write(f"- {zr}\n")
        else:
            f.write("None.\n")
        f.write("\n## FROZEN failures\n\n")
        if frozen_failures:
            for ff in frozen_failures:
                f.write(f"- {ff['declaration']}: {ff['status']}\n")
        else:
            f.write("None.\n")
        f.write("\n## Consistency failures\n\n")
        if consistency_failures:
            for cf in consistency_failures:
                f.write(f"- {cf['module']}.{cf['declaration']}\n")
        else:
            f.write("None.\n")
        if args.report_duplicates:
            f.write("\n## Duplicates\n\n")
            f.write(f"Duplicate count: {len(duplicates)}\n\n")
            for name in sorted(duplicates):
                mods = sorted(duplicates[name])
                f.write(f"- {name}: {', '.join(mods)}\n")

    # Write summary
    summary_path = repo_root / "FDHT_AXIOM_SUMMARY.md"
    with open(summary_path, "w") as f:
        f.write("# FDHT Axiom Audit Summary\n\n")
        f.write(f"Verdict: {verdict}\n\n")
        f.write(f"Roots declared: {len(roots)}\n\n")
        f.write(f"Roots successfully audited: {len(roots) - len(root_failures)}\n\n")
        f.write(f"Root failures: {len(root_failures)}\n\n")
        f.write(f"Zero-declaration roots: {len(zero_decl_roots)}\n\n")
        f.write(f"Deduplicated theorem/definition records: {len(ax_map)}\n\n")
        f.write(f"USERAXIOM records: {len(ua_set)}\n\n")
        f.write("## Axiom counts\n\n")
        for a in sorted(ALLOWED_AXIOMS):
            f.write(f"- {a}: {axiom_counts.get(a, 0)}\n")
        f.write(f"- (none): {no_axiom_count}\n\n")
        f.write(f"Unexpected axiom declarations: {sum(1 for r in matrix_rows if r['status'] == 'FAIL_UNEXPECTED_AXIOM')}\n\n")
        f.write(f"FROZEN declaration count: {len(FROZEN)}\n\n")
        f.write(f"FROZEN failures: {len(frozen_failures)}\n\n")
        f.write(f"Consistency failures: {len(consistency_failures)}\n\n")
        f.write(f"Total failure count: {fail_count + len(frozen_failures)}\n\n")
        if args.report_duplicates:
            f.write(f"Duplicate count: {len(duplicates)}\n\n")
        f.write("## Coverage\n\n")
        f.write("Project .thmInfo and .defnInfo declarations plus project .axiomInfo detection, ")
        f.write("as exposed through every lakefile root.\n\n")
        f.write("Not all Lean ConstantInfo categories were audited.\n")

    # Print
    print(f"Roots: {len(roots)}")
    print(f"Declarations: {len(matrix_rows)}")
    print(f"USERAXIOM: {len(ua_set)}")
    print(f"Failures: {fail_count}")
    if args.report_duplicates:
        print(f"Duplicates: {len(duplicates)}")
    print(verdict)

    if args.fail_on_unexpected and failures_exist:
        sys.exit(1)
    sys.exit(0)


if __name__ == "__main__":
    main()
