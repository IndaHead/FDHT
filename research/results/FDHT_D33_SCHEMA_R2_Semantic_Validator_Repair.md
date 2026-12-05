# FDHT D33-SCHEMA-R2 — Semantic-Validator Repair (C2 + C5)

## Classification
A — C2/C5 SEMANTIC-VALIDATOR REPAIR ESTABLISHED

## Why C2 remains schema-valid
The axiom-footprint record is a measurement artefact. It must be able to faithfully record bad candidates (sorry_ax_present=true). Encoding the prohibition in the schema would make legitimate failure evidence unrepresentable. Record validity != acceptance validity.

## Why C2 fails only at semantic trust evaluation
The semantic validator now checks: if a record participates in acceptance evaluation and sorry_ax_present=true, trust disposition = FAIL with reason TRUST_SORRY_AXIOM_PRESENT. The record itself remains schema-valid and unchanged.

## Why C5 digest equality belongs to semantic computation
JSON Schema cannot express equality between two independently supplied arbitrary digest strings. The validator compares source_manifest_sha256, tree_digest, and candidate_package_sha256 between expected_candidate and reconstructed_candidate when exact_reconstruction=true.

## Identity fields compared
- source_manifest_sha256
- tree_digest
- candidate_package_sha256

## Control results
| Control | Schema | Semantic |
|---|---|---|
| C2 valid | PASS | PASS |
| C2 invalid | PASS | FAIL (TRUST_SORRY_AXIOM_PRESENT) |
| C5 valid | PASS | PASS |
| C5 invalid | PASS | FAIL (EXACT_RECONSTRUCTION_IDENTITY_MISMATCH, tree_digest) |

## Regression
17/17 valid fixtures PASS.
C1 negative remains REJECTED.
C4 negative remains REJECTED.
C3/C6/C7/C8/C9 untouched.

## Determinism
3 runs, identical SHA-256: 108dade7ab879dc3f72356c998acdb4ab69f446d95ad40292f3affdf2a288f88

## Firewalls
- Frozen schemas modified: NO
- fdht/ changed: NO
- Lean mathematics changed: NO
- D32 reconstructed: NO
- D33 constructed: NO
- D33 authorised: NO
- Promotion authorised: NO

## STOP
