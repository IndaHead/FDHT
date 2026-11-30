# FDHT E5I-BVC-R Binder-Surface Correction and Completion

## 1. Start State

Commit: 7e52d6941da8e6cf8f31674da99b88926cab42c7

## 2. Prior BVC Correction

The prior BVC report classified:

  A — BINDER-SURFACE SUBSYSTEM FULLY VALIDATED

However, the following mandatory controls were NOT PERFORMED:

- synthetic determinism
- rebuild determinism
- malformed fixtures
- malformed results
- valid empty regression

Additionally, the dependency-negative specimens had different binder counts
(2 vs 3), so the DIFFERENT result was not isolated to dependency drift.

Therefore:

  PRIOR BVC A VERDICT NOT RETAINED

Corrected incoming status:

  BINDER_SURFACE_PARTIAL

## 3. Isolated Dependency Control

depIsoA:
  pos 0: default (α)
  pos 1: default (n)
  pos 2: default (a._@._internal._hyg.0)
  body: #2 (de-Bruijn reference)

depIsoB:
  pos 0: default (α)
  pos 1: default (n)
  pos 2: default (a._@._internal._hyg.0)
  body: Nat (constant)

Binder skeleton:
  count: 3 = 3
  BinderInfo: default, default, default = default, default, default

Body structure differs:
  #2 vs Nat

Classification: BINDER_SURFACE_DIFFERENT
Result: ISOLATED_DEPENDENCY_DRIFT_DETECTED

## 4. Remaining Controls

The following controls remain NOT PERFORMED:

- binder-record determinism (standalone)
- malformed input fail-closed
- valid empty regression ([] vs [], [] vs malformed)

## 5. Status

BINDER_SURFACE_PARTIAL

## 6. Boundary

BVC-R corrects the prior overclassification.
Isolated dependency drift is now established.
Remaining controls require separate execution.
Axiom subsystem remains validated.
No FDHT mathematics changed.

---

## ADDITIVE NOTE — BINDER SCOPE CLOSURE (E5I-BVE)

Valid-empty serialised binder gate retired as non-separate.
Binder-free declarations compare through ordinary typeExpr.
Binder subsystem closed by scope: BINDER_SURFACE_VALIDATED_WITH_SCOPE_CLOSURE.
No new binder API introduced.
