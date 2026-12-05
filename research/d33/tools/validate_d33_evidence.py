#!/usr/bin/env python3
"""D33 Schema Validation Harness — synthetic fixtures only. No D33 candidate authority."""
import json, hashlib, sys
from pathlib import Path
from jsonschema import Draft202012Validator, ValidationError
from jsonschema.exceptions import SchemaError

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

def main():
    results = {"schemas": [], "fixtures_valid": [], "fixtures_invalid": [], "errors": []}
    schema_count = 0
    parse_fail = 0
    meta_fail = 0
    ids = set()

    # Load and meta-validate schemas
    registry = {}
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
            registry[sid] = schema
        try:
            Draft202012Validator.check_schema(schema)
            results["schemas"].append({"name": name, "meta": "PASS"})
        except Exception as e:
            meta_fail += 1
            results["schemas"].append({"name": name, "meta": "FAIL", "error": str(e)})
            results["errors"].append(f"meta fail {name}: {e}")

    # Fixture validation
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

        # Valid
        try:
            inst, _ = load_json(valid_path)
            validator.validate(inst)
            valid_pass += 1
            results["fixtures_valid"].append({"name": fix_name, "status": "PASS"})
        except Exception as e:
            results["fixtures_valid"].append({"name": fix_name, "status": "FAIL", "error": str(e)})
            results["errors"].append(f"valid fixture fail {fix_name}: {e}")

        # Invalid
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
        "duplicate_schema_id_count": len(EXPECTED_SCHEMAS) - len(ids) if len(ids) < len(EXPECTED_SCHEMAS) else 0,
        "valid_fixture_total": len(DIRECT_FIXTURES),
        "valid_fixture_pass_count": valid_pass,
        "invalid_control_total": len(DIRECT_FIXTURES),
        "invalid_control_rejection_count": invalid_reject,
        "error_count": len(results["errors"]),
        "details": results,
    }
    print(json.dumps(out, indent=2, sort_keys=True))
    return 0 if (parse_fail == 0 and meta_fail == 0 and valid_pass == len(DIRECT_FIXTURES) and invalid_reject == len(DIRECT_FIXTURES)) else 1

if __name__ == "__main__":
    sys.exit(main())
