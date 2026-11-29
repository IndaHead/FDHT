# FDHT E5I-A1 Exact Axiom-Footprint Calibration

## 1. Start State

Commit: 50aba12fae691eea3fb8bfea8247afcec871042e

## 2. Comparison Algorithm

Classification rules:
- FOOTPRINT_IDENTICAL: left = right
- FOOTPRINT_EXPANDED: right \ left non-empty, left \ right empty
- FOOTPRINT_REDUCED: left \ right non-empty, right \ left empty
- FOOTPRINT_CHANGED: both differences non-empty

## 3. Control Results

| Control | Expected | Observed | Result |
|---------|----------|----------|--------|
| empty positive | IDENTICAL | IDENTICAL | PASS |
| single-axiom identical | IDENTICAL | IDENTICAL | PASS |
| expansion | EXPANDED | EXPANDED | PASS |
| reduction | REDUCED | REDUCED | PASS |
| substitution | CHANGED | CHANGED | PASS |
| order invariance | IDENTICAL | IDENTICAL | PASS |
| axiom-type transitivity | A0, A1, A2 | A0, A1, A2 | PASS |

## 4. Axiom-Type Transitivity

AXIOM_TYPE_TRANSITIVITY_SUPPORTED

The active Lean toolchain's collectAxioms includes axiom dependencies
reachable through axiom types.

Test specimen:
- A0 : Type
- A1 : Type
- A2 (_ : A1) : C (where C.a0 : A0)

A2 footprint: [A0, A1, A2]

## 5. Status

AXIOM_FOOTPRINT_SEMANTICS_VALIDATED

## 6. Boundary

A1 validates exact footprint comparison semantics.
It does not measure seven pending modules.
It does not close BINDER_SURFACE_PARTIAL.
No FDHT mathematics changed.
