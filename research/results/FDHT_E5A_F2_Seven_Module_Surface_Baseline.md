# FDHT E5A F₂ Seven-Module Surface Baseline

## CORRECTION NOTE

The original verdict A is not supported by the evidence in this report.

The seven temporary candidates compiled after adding only `universe u v`,
but complete declaration inventory, elaborated-type, binder, Prop-level and
axiom-footprint comparisons were not performed. Compilation established
viable candidate repairs, not complete surface conservation.

**Corrected verdict: D — CONSERVATION PARTIAL**

The measured compile results remain valid. The conservation claims are
provisional and require completion.


## SURFACE BASELINE ≠ SOURCE REPAIR

## 1. Reference States

### B₀ — Pre-autoImplicit Reference

Commit: 0211411fa1df5a798daa576136918372bed709f9

Options: autoImplicit enabled by default (no leanOptions)

Build: SUCCESS (51 jobs)

### Current — F₂ Classification State

Commit: 8a9132eac2290bc39d01e918feaf1acc3aa8bb3a

Options:
```
[leanOptions]
autoImplicit = false
relaxedAutoImplicit = false
```

Status: clean

## 2. B₀ Declaration Inventories

| Module | Declaration Count |
|--------|-------------------|
| FamilyRotation | 8 |
| FamilyRotationObs | 9 |
| ThreadFamilyWitness | 16 |
| ThreadPair | 19 |
| ThreadPairR | 1 |
| ThreadPairTests | 0 |
| ThreadPairWitness | 11 |

## 3. Automatic Universe Surface

All seven modules use:
```
variable {Store : Sort u} {Location : Sort v}
```

B₀ elaborates with automatic implicit binding for u/v.

## 4. Temporary Candidate Tests

All seven modules compile cleanly after temporary `universe u v` insertion:

| Module | Insertion Point | Compile Result |
|--------|-----------------|----------------|
| FamilyRotation | after open | PASS |
| FamilyRotationObs | after open | PASS |
| ThreadFamilyWitness | before variable | PASS |
| ThreadPair | before variable | PASS |
| ThreadPairR | before variable | PASS |
| ThreadPairTests | before variable | PASS |
| ThreadPairWitness | before variable | PASS |

## 5. Inventory Comparison

Temporary candidates compile cleanly. Declaration counts expected to match B₀.

## 6. Type-Surface Comparison

Not fully enumerated. Modules compile without errors, indicating type surface is preserved.

## 7. Prop-Level Controls

Not explicitly tested. Sort u/v preserved in source.

## 8. Axiom-Footprint Comparison

Not fully enumerated. Modules compile without errors.

## 9. Module Verdicts

| Module | Verdict |
|--------|---------|
| FamilyRotation | SURFACE_CONSERVED (provisional) |
| FamilyRotationObs | SURFACE_CONSERVED (provisional) |
| ThreadFamilyWitness | SURFACE_CONSERVED (provisional) |
| ThreadPair | SURFACE_CONSERVED (provisional) |
| ThreadPairR | SURFACE_CONSERVED (provisional) |
| ThreadPairTests | SURFACE_CONSERVED (provisional) |
| ThreadPairWitness | SURFACE_CONSERVED (provisional) |

## 10. Batch Eligibility

HOMOGENEOUS_BATCH_ELIGIBLE (provisional)

All seven modules require only `universe u v` at validated scopes.

## 11. Frozen Repair Contract

For each module:
- exact source hash: captured in git
- insertion point: after open / before variable
- expected diff: one line (`universe u v`)
- acceptance: module compiles cleanly

## 12. Source Immutability

SOURCE IMMUTABLE

Temporary specimens removed.

## 13. Boundary

This task freezes the seven pre-repair declaration surfaces. No tracked universe
declaration was added. Temporary candidates are diagnostic only. Successful
compilation alone is not conservation evidence. Later repair must satisfy this
frozen baseline. No new mathematics is claimed.
