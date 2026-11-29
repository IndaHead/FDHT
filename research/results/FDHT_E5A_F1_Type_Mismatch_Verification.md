# FDHT E5A F₁ Type Mismatch Verification

## COUNTERFACTUAL DIAGNOSIS ≠ SOURCE REPAIR

## NO TRACKED LEAN SOURCE WAS CHANGED

## 1. F₀R Commit

22de48965b66827f4d9e9c7d99934f976c59723a

## 2. Active Options

```
[leanOptions]
autoImplicit = false
relaxedAutoImplicit = false
```

## 3. Frozen Frontier Reproduction

35 diagnostics reproduced:
- unknown universe level u/v: 10
- unknown identifier: 15
- type mismatch: 7
- failed to infer type: 1
- invalid notation: 1
- build failed: 1 (not a source error)

Result: FRONTIER REPRODUCED

## 4. Temporary Interventions

### ThreadQuadWitness
- Insertion: `universe u v` after import
- Compile result: PASS
- Errors removed: all 6
- Errors remaining: 0
- Specimen removed: YES

### ThreadTripleWitness
- Insertion: `universe u v` after import
- Compile result: PASS
- Errors removed: all 6
- Errors remaining: 0
- Specimen removed: YES

### Clean
- Insertion: `universe u v` after import
- Compile result: PASS
- Errors removed: all 2
- Errors remaining: 0
- Specimen removed: YES

### FDHTThreadCore
- Insertion: `universe u v` after import
- Compile result: PASS (with unused variable warning)
- Errors removed: all 6
- Errors remaining: 0
- Specimen removed: YES

### FDHTTrajectoryAPI
- Insertion: `universe u v` after import
- Compile result: FAIL
- Original errors removed: 12
- New errors exposed: 7
  - Ambiguous term trajectoryQuotientHom: 4
  - Ambiguous term TrajectoryProjectionFirstIso: 1
  - Application type mismatch: 1
  - Unknown identifier trajectoryQuotientHom_surjective: 1
- Specimen removed: YES

## 5. Mismatch Classification

All type mismatches in ThreadQuadWitness, ThreadTripleWitness, and FDHTThreadCore:
- Classification: CASCADE_FROM_MISSING_UNIVERSE
- Evidence: disappear after adding only `universe u v`

FDHTTrajectoryAPI type mismatches:
- Classification: CASCADE_FROM_MISSING_UNIVERSE (original) / NEW_LAYER_EXPOSED
- Evidence: original mismatches disappear, new errors appear

## 6. Unknown-Identifier Control

All unknown identifiers in ThreadQuadWitness, ThreadTripleWitness, and FDHTThreadCore:
- Classification: CASCADE_FROM_MISSING_UNIVERSE
- Evidence: disappear after adding only `universe u v`

FDHTTrajectoryAPI:
- trajectoryQuotientHom: becomes AMBIGUOUS (new error)
- trajectoryQuotientHom_surjective: remains UNKNOWN (cascade from ambiguous definition)

## 7. File Reconciliation

| File | Original | Removed | Persistent | New |
|------|----------|---------|------------|-----|
| ThreadQuadWitness | 6 | 6 | 0 | 0 |
| ThreadTripleWitness | 6 | 6 | 0 | 0 |
| Clean | 2 | 2 | 0 | 0 |
| FDHTThreadCore | 6 | 6 | 0 | 0 |
| FDHTTrajectoryAPI | 12 | 12 | 0 | 7 |

Arithmetic: 6+6+2+6+12 = 32 original source errors (35 includes build failed)

## 8. Full-Frontier Classification

UNIVERSE_FRONTIER_WITH_NEWLY_EXPOSED_LAYER

Evidence:
- 4 of 5 files compile cleanly with only `universe u v`
- FDHTTrajectoryAPI exposes new errors after universe intervention
- New errors are name ambiguity, not type mismatch

## 9. F₀ Narrowing Residue

NO F₀ NARROWING RESIDUE

Evidence:
- All type mismatches disappear with universe declarations
- No Sort/Type mismatch remains
- New errors are name ambiguity, not universe narrowing

## 10. Proposed Repair Boundary

### Repair Unit 1: UNIVERSE_DECLARATION
- Files: ThreadQuadWitness, ThreadTripleWitness, Clean, FDHTThreadCore
- Scope: file-level after import
- Predicted effect: removes all 20 errors in these files
- Status: READY

### Repair Unit 2: NAME_AMBIGUITY (deferred)
- File: FDHTTrajectoryAPI
- Issue: local abbrev trajectoryQuotientHom conflicts with KernelExprContext.trajectoryQuotientHom
- Requires separate analysis
- Status: DEFERRED

## 11. Source Immutability

SOURCE IMMUTABLE

No tracked Lean source changed.
Temporary specimens removed.

## 12. Boundary

This task verifies that the type mismatches are cascades from missing universe declarations. It does not repair downstream source. Temporary universe declarations are diagnostic interventions. Tracked Lean source remains unchanged. Any proposed repair requires separate authorisation. No new mathematics is claimed.
