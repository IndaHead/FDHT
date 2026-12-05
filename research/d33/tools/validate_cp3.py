#!/usr/bin/env python3
"""CP3 mapping validation path. Isolated from main validator."""
import json
import hashlib
from pathlib import Path

FRONTIER_SHA = "c9953984b3e44c8cda0f20ef1b4e7d1f08239c74f46af505bbd4f120b912e0df"

def validate_cp3(mapping_path, repair_path, manifest_path):
    failures = []
    mapping = [json.loads(l) for l in Path(mapping_path).read_text().strip().split("\n") if l]
    repairs = [json.loads(l) for l in Path(repair_path).read_text().strip().split("\n") if l]
    manifest = json.loads(Path(manifest_path).read_text())

    # M1: exact population
    if len(mapping) != 670:
        failures.append("CP3_MAPPING_COUNT_MISMATCH")

    # M2: frontier-ID bijection
    ids = [r["frontier_record_id"] for r in mapping]
    if set(ids) != set(range(1, 671)):
        failures.append("CP3_FRONTIER_IDENTITY_NOT_BIJECTIVE")
    if len(ids) != len(set(ids)):
        failures.append("CP3_FRONTIER_IDENTITY_NOT_BIJECTIVE")

    # M3: frozen frontier identity
    for r in mapping:
        if r["frontier_sha256"] != FRONTIER_SHA:
            failures.append("CP3_FRONTIER_IDENTITY_MISMATCH")
            break

    # M5: Store/Location population
    store = sum(1 for r in mapping if r["diagnostic"]["identifier"] == "Store")
    loc = sum(1 for r in mapping if r["diagnostic"]["identifier"] == "Location")
    if store != 335 or loc != 335:
        failures.append("CP3_DIAGNOSTIC_POPULATION_DRIFT")

    # M6: mapping dispositions
    mapped = sum(1 for r in mapping if r["mapping"]["status"] == "MAPPED_UNIQUE")
    ambiguous = sum(1 for r in mapping if r["mapping"]["status"] == "AMBIGUOUS")
    oos = sum(1 for r in mapping if r["mapping"]["status"] == "OUT_OF_SCOPE")
    ne = sum(1 for r in mapping if r["mapping"]["status"] == "NOT_ESTABLISHED")
    if mapped != 670 or ambiguous != 0 or oos != 0 or ne != 0:
        failures.append("CP3_MAPPING_AMBIGUOUS" if ambiguous else "CP3_MAPPING_NOT_ESTABLISHED")

    # M7: mapped records have repair refs
    for r in mapping:
        if r["mapping"]["status"] == "MAPPED_UNIQUE" and not r["mapping"]["prospective_repair_unit_ids"]:
            failures.append("CP3_MAPPED_RECORD_WITHOUT_REPAIR")
            break

    # M9: repair reference resolution
    repair_ids = {r["repair_id"] for r in repairs}
    for r in mapping:
        for rid in r["mapping"]["prospective_repair_unit_ids"]:
            if rid not in repair_ids:
                failures.append("CP3_REPAIR_REFERENCE_NOT_UNIQUE")
                break

    # M10: orphan repair units
    referenced = set()
    for r in mapping:
        referenced.update(r["mapping"]["prospective_repair_unit_ids"])
    for r in repairs:
        if r["repair_id"] not in referenced:
            failures.append("CP3_ORPHAN_REPAIR_UNIT")

    # M12: exact frontier coverage
    discharged = set()
    for r in repairs:
        discharged.update(r["discharges_frontier_records"])
    if discharged != set(range(1, 671)):
        failures.append("CP3_FRONTIER_COVERAGE_INCOMPLETE")

    # M14: repair-ID uniqueness
    if len(repair_ids) != len(repairs):
        failures.append("CP3_DUPLICATE_REPAIR_ID")

    # M15: transformation purity
    for r in repairs:
        if r["transformation_class"] != "STRICT_EXPLICITISATION":
            failures.append("CP3_TRANSFORMATION_SCOPE_ESCAPE")

    # M27: no repair authority
    for r in mapping:
        if r["repair_authority"]:
            failures.append("CP3_UNAUTHORISED_REPAIR_AUTHORITY")
            break
    for r in repairs:
        if r["repair_authority"]:
            failures.append("CP3_UNAUTHORISED_REPAIR_AUTHORITY")
            break

    # M28: no executed repair
    for r in repairs:
        if r["status"] != "AUTHORISED_NOT_EXECUTED":
            failures.append("CP3_REPAIR_EXECUTED_DURING_MAPPING")

    # M29: no D33
    if manifest["authority"]["d33_constructed"]:
        failures.append("CP3_PREMATURE_CANDIDATE_STATE")

    return failures

if __name__ == "__main__":
    import sys
    f = validate_cp3(sys.argv[1], sys.argv[2], sys.argv[3])
    if f:
        print("FAIL")
        for x in sorted(set(f)):
            print(x)
    else:
        print("PASS")
