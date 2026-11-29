# FDHT E5I-TN TrajectoryBoundary Structural Type Control

## 1. Start State

Commit: ca949e8e750bf6143c943417e086d9da197212ac

## 2. Frozen Control States

| State | Commit | LevelParams | Type |
|-------|--------|-------------|------|
| B₀ | 0211411f | [u_1, u_2] | forall(sort(param(u_1)),forall(sort(param(u_2)),... |
| F₀ | f803b8db | [w, x] | forall(sort(succ(param(w))),forall(sort(succ(param(x))),... |
| F₀R | 22de4896 | [u, v] | forall(sort(param(u)),forall(sort(param(v)),... |

## 3. Target Declaration

KernelExprContext.TrajectoryBoundary

## 4. Lookup Mechanism

Exact-name lookup via env.constants.find?

## 5. B₀ Extraction

- LevelParams: [u_1, u_2]
- Positional: u_1 → p0, u_2 → p1
- Canonical: sort(param(p0)), sort(param(p1))

## 6. F₀ Extraction

- LevelParams: [w, x]
- Positional: w → p0, x → p1
- Canonical: sort(succ(param(p0))), sort(succ(param(p1)))

## 7. F₀R Extraction

- LevelParams: [u, v]
- Positional: u → p0, v → p1
- Canonical: sort(param(p0)), sort(param(p1))

## 8. B₀ vs F₀

Result: DIFFERENT

Structural divergence:
- B₀: sort(param(p0))
- F₀: sort(succ(param(p0)))

Classification: F0_NARROWING_DETECTED

## 9. B₀ vs F₀R

Result: EQUIVALENT

Alpha-normalisation evidence:
- B₀ raw: [u_1, u_2]
- F₀R raw: [u, v]
- B₀ positional: p0, p1
- F₀R positional: p0, p1
- B₀ canonical: sort(param(p0)), sort(param(p1))
- F₀R canonical: sort(param(p0)), sort(param(p1))

Classification: F0R_SURFACE_ACCEPTED

## 10. Capability Decision

TYPE_CONTROL_PASSES

## 11. Boundary

Exactly one declaration tested.
Exactly two comparisons authoritative.
No FDHT mathematics changed.

## 12. Correction Note

CORRECTION:
The decisive type-control result remains valid. A prior response incorrectly
stated that deterministic compiled-type extraction had been established.
This report correctly records that determinism was not tested.

STRUCTURAL TYPE DETERMINISM NOT YET ESTABLISHED.

## 13. Determinism Status

DETERMINISM: NOT PERFORMED

The primary verdict remains:
A — DECISIVE STRUCTURAL TYPE CONTROL PASSED

The capability decision remains:
TYPE_CONTROL_PASSES
