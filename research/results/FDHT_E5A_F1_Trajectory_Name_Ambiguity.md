# FDHT E5A F₁ Trajectory Name Ambiguity Analysis

## NAME-RESOLUTION ANALYSIS ≠ SOURCE REPAIR

## NO TRACKED LEAN SOURCE WAS CHANGED

## 1. Start Commit

ef23b11f4d0c195508b46f9f3f19305e19fccf20

## 2. Active Options

```
[leanOptions]
autoImplicit = false
relaxedAutoImplicit = false
```

## 3. Key Finding

The previously reported seven-error layer in FDHTTrajectoryAPI was an artifact
of incorrect universe declaration insertion.

When `universe u v` is inserted at line 3 (inside the multi-line `open ... hiding`
statement), the hiding list is broken and name ambiguity appears.

When `universe u v` is inserted after the complete `open ... hiding` statement
(after line 11), the file compiles cleanly with no errors.

## 4. Hiding List Analysis

The hiding list is:
```
open KernelExprContext hiding
  trajectoryQuotientHom_surjective
  trajectoryQuotientHom_kernel_iff
  trajectoryProjection_first_isomorphism
  rawHistoryLocalMonoid
  trajectoryQuotientHom
  trajectoryProjectionFirstIso
  foldKernelMonoidEquiv_recovers_projection
  TrajectoryProjectionFirstIso
  LocalMonoidHom
```

Classification: SUFFICIENT

The hiding list correctly hides the KernelExprContext versions of these names,
allowing the root-level compatibility aliases to be defined without ambiguity.

## 5. Correct Insertion Point

The correct insertion point for `universe u v` is after the `open ... hiding`
statement and before the `variable` declaration:

```
open KernelExprContext hiding
  ...
universe u v

variable {Store : Sort u} {Location : Sort v}
```

## 6. Compilation Result

With correct insertion:
- FDHTTrajectoryAPI: PASS
- No errors
- No warnings (except unused variable, which is pre-existing)

## 7. Revised Frontier Classification

The five downstream files all compile cleanly with `universe u v` inserted
at the correct scope:

| File | Insertion Point | Result |
|------|-----------------|--------|
| ThreadQuadWitness | after import | PASS |
| ThreadTripleWitness | after import | PASS |
| Clean | after import | PASS |
| FDHTThreadCore | after import | PASS |
| FDHTTrajectoryAPI | after open...hiding | PASS |

Full-frontier classification: PURE_UNIVERSE_DECLARATION_FRONTIER

## 8. Proposed Repair Boundary

All five files require only:
```
universe u v
```

inserted at the appropriate scope (after imports, after any open...hiding).

No qualification, hiding changes, or other repairs are needed.

## 9. Source Immutability

SOURCE IMMUTABLE

No tracked Lean source changed.
Temporary specimens removed.

## 10. Boundary

This task analyses the trajectory compatibility ambiguity. It does not repair
FDHTTrajectoryAPI. It does not add universe declarations to tracked source.
The previously reported name ambiguity was an artifact of incorrect test
insertion. The hiding list is working correctly. Any repair requires separate
authorisation. No new mathematics is claimed.
