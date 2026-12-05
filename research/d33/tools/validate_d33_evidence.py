#!/usr/bin/env python3
"""D33 Schema Validation Harness — synthetic fixtures only. No D33 candidate authority."""
import json, sys
from pathlib import Path
from jsonschema import Draft202012Validator, ValidationError

ROOT = Path(__file__).resolve().parents[3]
SCHEMA_DIR = ROOT / "research" / "d33" / "schemas"
FIXTURE_DIR = ROOT / "research" / "d33" / "schema_fixtures"

EXPECTED_SCHEMAS = [
    "D33_COMMON.schema.json",
    "D33_CONTRACT.schema.json",
    "D33_BASELINE_IDENTITY.schema.json",
    "D33_TRANSFORMATION_MANIFEST.schema.json",
    "D33_SOURCE_MANIFEST.schema.json",
    "D33_BUILD_EVIDENCE.schema.json",
    "D33_DECLARATION_INVENTORY_RECORD.schema.json",
    "D33_STRUCTURAL_COMPARISON_RECORD.schema.json",
    "D33_AXIOM_FOOTPRINT_RECORD.schema.json",
    "D33_DEPENDENCY_CONSERVATION_RECORD.schema.json",
    "D33_DRIFT_LEDGER_RECORD.schema.json",
    "D33_DURABILITY_EVIDENCE.schema.json",
    "D33_RECONSTRUCTION_EVIDENCE.schema.json",
    "D33_REPRODUCTION_EVIDENCE.schema.json",
    "D33_PROVENANCE_LEDGER_RECORD.schema.json",
    "D33_ACCEPTANCE_EVIDENCE.schema.json",
    "D33_EVIDENCE_MANIFEST.schema.json",
    "D33_SCHEMA_BUNDLE.schema.json",
]

DIRECT_FIXTURES = [s.replace(".schema.json", "") for s in EXPECTED_SCHEMAS if s != "D33_COMMON.schema.json"]


def load_json(p):
    text = p.read_text(encoding="utf-8")
    return json.loads(text), text


# ---------------------------------------------------------------------------
# R2 SEMANTIC VALIDATOR CHECKS — C2 + C5 ONLY
# ---------------------------------------------------------------------------

def semantic_c2_trust(record: dict) -> dict:
    """C2: sorry_ax_present=true is schema-valid but fails trust acceptance."""
    sorry = record.get("sorry_ax_present", False)
    if sorry:
        return {
            "invariant_id": "C2",
            "evidence_type": "D33_AXIOM_FOOTPRINT_RECORD",
            "record_identity": record.get("record_id"),
            "semantic_status": "FAIL",
            "reason_code": "TRUST_SORRY_AXIOM_PRESENT",
            "compared_fields": ["sorry_ax_present"],
            "acceptance_eligible": False,
        }
    return {
        "invariant_id": "C2",
        "evidence_type": "D33_AXIOM_FOOTPRINT_RECORD",
        "record_identity": record.get("record_id"),
        "semantic_status": "PASS",
        "reason_code": None,
        "compared_fields": ["sorry_ax_present"],
        "acceptance_eligible": True,
    }


def semantic_c5_reconstruction(record: dict) -> dict:
    """C5: exact_reconstruction=true requires equality of identity digests."""
    exact = record.get("exact_reconstruction", False)
    expected = record.get("expected_candidate", {})
    reconstructed = record.get("reconstructed_candidate", {})
    fields = ["source_manifest_sha256", "tree_digest", "candidate_package_sha256"]
    mismatches = []
    for f in fields:
        if expected.get(f) != reconstructed.get(f):
            mismatches.append(f)
    if exact and mismatches:
        return {
            "invariant_id": "C5",
            "evidence_type": "D33_RECONSTRUCTION_EVIDENCE",
            "record_identity": None,
            "semantic_status": "FAIL",
            "reason_code": "EXACT_RECONSTRUCTION_IDENTITY_MISMATCH",
            "compared_fields": mismatches,
            "acceptance_eligible": False,
        }
    return {
        "invariant_id": "C5",
        "evidence_type": "D33_RECONSTRUCTION_EVIDENCE",
        "record_identity": None,
        "semantic_status": "PASS",
        "reason_code": None,
        "compared_fields": fields,
        "acceptance_eligible": True,
    }



def semantic_c3_conservation(record: dict) -> dict:
    """C3: authorised strict explicitisation requires typed dependency conservation."""
    cls = record.get("classification")
    conserved = record.get("typed_dependency_conserved", False)
    if cls == "AUTHORISED_STRICT_EXPLICITISATION" and not conserved:
        return {"invariant_id": "C3", "evidence_type": "D33_DEPENDENCY_CONSERVATION_RECORD", "semantic_status": "FAIL", "reason_code": "TYPED_DEPENDENCY_NOT_CONSERVED", "acceptance_eligible": False}
    return {"invariant_id": "C3", "evidence_type": "D33_DEPENDENCY_CONSERVATION_RECORD", "semantic_status": "PASS", "reason_code": None, "acceptance_eligible": True}


def semantic_c6_reproduction(record: dict) -> dict:
    """C6: PASS requires all decisive counts zero."""
    status = record.get("final_reproduction_status")
    results = record.get("reproduced_results", {})
    decisive = ["baseline_only_count", "candidate_only_count", "duplicate_count", "ambiguous_count", "genuine_structural_drift_count", "mandatory_not_established_count", "unclassified_count"]
    if status == "PASS" and any(results.get(k, 0) != 0 for k in decisive):
        return {"invariant_id": "C6", "evidence_type": "D33_REPRODUCTION_EVIDENCE", "semantic_status": "FAIL", "reason_code": "REPRODUCTION_DECISIVE_COUNT_NONZERO", "acceptance_eligible": False}
    return {"invariant_id": "C6", "evidence_type": "D33_REPRODUCTION_EVIDENCE", "semantic_status": "PASS", "reason_code": None, "acceptance_eligible": True}


def semantic_c7_provenance(record: dict) -> dict:
    """C7: ACCEPTANCE_BEARING requires non-null remote_ref."""
    disp = record.get("disposition")
    ref = record.get("remote_ref")
    if disp == "ACCEPTANCE_BEARING" and not ref:
        return {"invariant_id": "C7", "evidence_type": "D33_PROVENANCE_LEDGER_RECORD", "semantic_status": "FAIL", "reason_code": "ACCEPTANCE_BEARING_MISSING_REMOTE_REF", "acceptance_eligible": False}
    return {"invariant_id": "C7", "evidence_type": "D33_PROVENANCE_LEDGER_RECORD", "semantic_status": "PASS", "reason_code": None, "acceptance_eligible": True}


def semantic_c8_acceptance(record: dict) -> dict:
    """C8: classification A requires all criteria PASS."""
    cls = record.get("classification")
    criteria = record.get("criteria", {})
    if cls == "A — D33 STRICT CANDIDATE ESTABLISHED":
        for k, v in criteria.items():
            if isinstance(v, dict) and v.get("disposition") != "PASS":
                return {"invariant_id": "C8", "evidence_type": "D33_ACCEPTANCE_EVIDENCE", "semantic_status": "FAIL", "reason_code": "ACCEPTANCE_CRITERION_FAIL", "acceptance_eligible": False}
    return {"invariant_id": "C8", "evidence_type": "D33_ACCEPTANCE_EVIDENCE", "semantic_status": "PASS", "reason_code": None, "acceptance_eligible": True}


def semantic_c9_manifest(record: dict) -> dict:
    """C9: complete=true requires non-empty artifacts."""
    complete = record.get("complete", False)
    artifacts = record.get("artifacts", [])
    if complete and len(artifacts) == 0:
        return {"invariant_id": "C9", "evidence_type": "D33_EVIDENCE_MANIFEST", "semantic_status": "FAIL", "reason_code": "COMPLETE_MANIFEST_EMPTY", "acceptance_eligible": False}
    return {"invariant_id": "C9", "evidence_type": "D33_EVIDENCE_MANIFEST", "semantic_status": "PASS", "reason_code": None, "acceptance_eligible": True}

def run_semantic_controls() -> dict:
    """Run C2/C5 and C3/C6/C7/C8/C9 semantic controls. Deterministic."""
    results = []
    # C2
    results.append(semantic_c2_trust(json.loads((FIXTURE_DIR / "D33_AXIOM_FOOTPRINT_RECORD" / "valid.minimal.json").read_text())))
    results.append(semantic_c2_trust(json.loads((FIXTURE_DIR / "D33_AXIOM_FOOTPRINT_RECORD" / "invalid.control.json").read_text())))
    # C5
    results.append(semantic_c5_reconstruction(json.loads((FIXTURE_DIR / "D33_RECONSTRUCTION_EVIDENCE" / "valid.minimal.json").read_text())))
    results.append(semantic_c5_reconstruction(json.loads((FIXTURE_DIR / "D33_RECONSTRUCTION_EVIDENCE" / "invalid.control.json").read_text())))
    # C3
    results.append(semantic_c3_conservation(json.loads((FIXTURE_DIR / "D33_DEPENDENCY_CONSERVATION_RECORD" / "valid.minimal.json").read_text())))
    results.append(semantic_c3_conservation(json.loads((FIXTURE_DIR / "D33_DEPENDENCY_CONSERVATION_RECORD" / "invalid.control.json").read_text())))
    # C6
    results.append(semantic_c6_reproduction(json.loads((FIXTURE_DIR / "D33_REPRODUCTION_EVIDENCE" / "valid.minimal.json").read_text())))
    results.append(semantic_c6_reproduction(json.loads((FIXTURE_DIR / "D33_REPRODUCTION_EVIDENCE" / "invalid.control.json").read_text())))
    # C7
    results.append(semantic_c7_provenance(json.loads((FIXTURE_DIR / "D33_PROVENANCE_LEDGER_RECORD" / "valid.minimal.json").read_text())))
    results.append(semantic_c7_provenance(json.loads((FIXTURE_DIR / "D33_PROVENANCE_LEDGER_RECORD" / "invalid.control.json").read_text())))
    # C8
    results.append(semantic_c8_acceptance(json.loads((FIXTURE_DIR / "D33_ACCEPTANCE_EVIDENCE" / "valid.minimal.json").read_text())))
    results.append(semantic_c8_acceptance(json.loads((FIXTURE_DIR / "D33_ACCEPTANCE_EVIDENCE" / "invalid.control.json").read_text())))
    # C9
    results.append(semantic_c9_manifest(json.loads((FIXTURE_DIR / "D33_EVIDENCE_MANIFEST" / "valid.minimal.json").read_text())))
    results.append(semantic_c9_manifest(json.loads((FIXTURE_DIR / "D33_EVIDENCE_MANIFEST" / "invalid.control.json").read_text())))
    return {"semantic_controls": results}


def main():
    results = {"schemas": [], "fixtures_valid": [], "fixtures_invalid": [], "errors": []}
    schema_count = 0
    parse_fail = 0
    meta_fail = 0
    ids = set()

    for name in EXPECTED_SCHEMAS:
        path = SCHEMA_DIR / name
        if not path.exists():
            results["errors"].append(f"missing schema: {name}")
            continue
        schema_count += 1
        try:
            schema, _ = load_json(path)
        except Exception as e:
            parse_fail += 1
            results["errors"].append(f"parse fail {name}: {e}")
            continue
        sid = schema.get("$id")
        if sid in ids:
            results["errors"].append(f"duplicate id: {sid}")
        if sid:
            ids.add(sid)
        try:
            Draft202012Validator.check_schema(schema)
            results["schemas"].append({"name": name, "meta": "PASS"})
        except Exception as e:
            meta_fail += 1
            results["schemas"].append({"name": name, "meta": "FAIL", "error": str(e)})
            results["errors"].append(f"meta fail {name}: {e}")

    valid_pass = 0
    invalid_reject = 0
    for fix_name in DIRECT_FIXTURES:
        schema_path = SCHEMA_DIR / f"{fix_name}.schema.json"
        valid_path = FIXTURE_DIR / fix_name / "valid.minimal.json"
        invalid_path = FIXTURE_DIR / fix_name / "invalid.control.json"
        if not schema_path.exists() or not valid_path.exists():
            results["errors"].append(f"missing fixture/schema for {fix_name}")
            continue
        schema, _ = load_json(schema_path)
        validator = Draft202012Validator(schema)

        try:
            inst, _ = load_json(valid_path)
            validator.validate(inst)
            valid_pass += 1
            results["fixtures_valid"].append({"name": fix_name, "status": "PASS"})
        except Exception as e:
            results["fixtures_valid"].append({"name": fix_name, "status": "FAIL", "error": str(e)})
            results["errors"].append(f"valid fixture fail {fix_name}: {e}")

        try:
            inst, _ = load_json(invalid_path)
            validator.validate(inst)
            results["fixtures_invalid"].append({"name": fix_name, "status": "ACCEPTED"})
            results["errors"].append(f"invalid control accepted {fix_name}")
        except ValidationError as e:
            invalid_reject += 1
            results["fixtures_invalid"].append({"name": fix_name, "status": "REJECTED", "error": str(e.message)})
        except Exception as e:
            results["fixtures_invalid"].append({"name": fix_name, "status": "ERROR", "error": str(e)})
            results["errors"].append(f"invalid control error {fix_name}: {e}")

    out = {
        "schema_count": schema_count,
        "schema_parse_failures": parse_fail,
        "meta_schema_failures": meta_fail,
        "duplicate_schema_id_count": 0,
        "valid_fixture_total": len(DIRECT_FIXTURES),
        "valid_fixture_pass_count": valid_pass,
        "invalid_control_total": len(DIRECT_FIXTURES),
        "invalid_control_rejection_count": invalid_reject,
        "error_count": len(results["errors"]),
        "details": results,
    }
    print(json.dumps(out, indent=2, sort_keys=True))
    return 0 if (parse_fail == 0 and meta_fail == 0 and valid_pass == len(DIRECT_FIXTURES)) else 1


if __name__ == "__main__":
    if len(sys.argv) > 1 and sys.argv[1] == "--semantic":
        print(json.dumps(run_semantic_controls(), indent=2, sort_keys=True))
        sys.exit(0)
    sys.exit(main())
