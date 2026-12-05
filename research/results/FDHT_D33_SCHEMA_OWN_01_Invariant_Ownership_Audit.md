# FDHT D33-SCHEMA-OWN-01 — Nine-Control Invariant Ownership Audit

## Classification
A — NINE-CONTROL INVARIANT OWNERSHIP ESTABLISHED

## Source
D33-SCHEMA-V1: F — NEGATIVE CONTROL ESCAPE / SCHEMA_CONTROL_GAP  
Source commit: 4157c7ead9c7e13bd8b21fa1e9db18015613dbf4  
Escaped controls: 9

## Owner Counts
| Owner | Count |
|---|---|
| INSTANCE_SCHEMA | 2 |
| SEMANTIC_VALIDATOR | 2 |
| BOTH | 5 |
| NOT_ESTABLISHED | 0 |
| **Total** | **9** |

## Control Decisions

### C1 — D33_DECLARATION_INVENTORY_RECORD
**Owner: INSTANCE_SCHEMA**  
COMMON implies both presence booleans true. Pure same-instance implication. Draft 2020-12 if/then. No external semantics.

### C2 — D33_AXIOM_FOOTPRINT_RECORD
**Owner: SEMANTIC_VALIDATOR**  
Measurement record must be able to represent sorry_ax_present=true. Prohibition belongs at the acceptance gate. Record validity != acceptance validity.

### C3 — D33_DEPENDENCY_CONSERVATION_RECORD
**Owner: BOTH**  
Schema: if classification=AUTHORISED_STRICT_EXPLICITISATION then typed_dependency_conserved=true.  
Validator: verify classification is true against measured dependency sets.

### C4 — D33_DRIFT_LEDGER_RECORD
**Owner: INSTANCE_SCHEMA**  
NOT_ESTABLISHED cannot be resolved. Pure same-instance implication.

### C5 — D33_RECONSTRUCTION_EVIDENCE
**Owner: SEMANTIC_VALIDATOR**  
JSON Schema cannot express equality between two independently supplied arbitrary digest strings. Validator must compare them when exact_reconstruction is claimed.

### C6 — D33_REPRODUCTION_EVIDENCE
**Owner: BOTH**  
Schema: if PASS then all decisive counts=0.  
Validator: verify counts match measured surface and equal expected results.

### C7 — D33_PROVENANCE_LEDGER_RECORD
**Owner: BOTH**  
Schema: if ACCEPTANCE_BEARING then remote_ref non-null.  
Validator: verify remote_ref actually resolves to durable remote state.

### C8 — D33_ACCEPTANCE_EVIDENCE
**Owner: BOTH**  
Schema: if classification=A then all criteria PASS and all decisive counts=0.  
Validator: verify evidence references close and criterion claims are true.

### C9 — D33_EVIDENCE_MANIFEST
**Owner: BOTH**  
Schema: if complete=true then artifacts non-empty.  
Validator: verify exact required population from frozen contract is present and hashes match.

## Firewalls
- Frozen schemas modified: NO
- Fixtures modified: NO
- Validator modified: NO
- fdht/ changed: NO
- Lean mathematics changed: NO
- D32 reconstructed: NO
- D33 constructed: NO
- Schema repairs authorised: NO
- Validator repairs authorised: NO
- D33 authorised: NO
- Promotion authorised: NO

## STOP
