# FDHT E5I-BVC Binder-Surface Finalisation

## 1. Start State

Commit: c69ba890000c2bea9750a40d5a465f3aeab285d0

## 2. Dependency Negative

depNeg1:
  pos 0: default (α)
  pos 1: default (x)

depNeg2:
  pos 0: default (α)
  pos 1: default (x)
  pos 2: default (y)

Binder count differs: 2 vs 3

Classification: BINDER_SURFACE_DIFFERENT
Result: DEPENDENCY_DRIFT_DETECTED

## 3. Dependency Alpha

depAlpha1:
  pos 0: default (a)
  pos 1: default (b)

depAlpha2:
  pos 0: default (x)
  pos 1: default (y)

BinderInfo identical: YES
Names differ: YES

Classification: BINDER_SURFACE_EQUIVALENT

## 4. Nested Mixed Control

nestedMixed:
  pos 0: default (α)
  pos 1: implicit (n)
  pos 2: strictImplicit (x)
  pos 3: instImplicit (c)

All four BinderInfo styles present.
Classification: NESTED_BINDER_STRUCTURE_PRESERVED

## 5. Nested Negative

nestedNeg1:
  pos 1: implicit (n)

nestedNeg2:
  pos 1: default (n)

BinderInfo differs at position 1.
Classification: BINDER_SURFACE_DIFFERENT

## 6. Valid Empty Binder

emptyBinder:
  (no binders)

Classification: VALID_EMPTY_BINDER_SEQUENCE

## 7. Status

BINDER_SURFACE_VALIDATED

## 8. Boundary

BVC completes the remaining binder-surface controls.
Axiom subsystem remains validated.
No FDHT mathematics changed.
