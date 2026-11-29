# FDHT E5I-LRN TrajectoryBoundary Decisive Control

## 1. Frozen States

| State | Commit | LevelParams | Type |
|-------|--------|-------------|------|
| B₀ | 0211411f | [u_1, u_2] | forall {Store : Sort.{u_1}} {Location : Sort.{u_2}}, ... |
| F₀ | f803b8db | [w, x] | forall {Store : Type.{w}} {Location : Type.{x}}, ... |
| F₀R | 22de4896 | [u, v] | forall {Store : Sort.{u}} {Location : Sort.{v}}, ... |

## 2. Target Declaration

KernelExprContext.TrajectoryBoundary

## 3. B₀ Extraction

- LevelParams: [u_1, u_2]
- Type: forall {Store : Sort.{u_1}} {Location : Sort.{u_2}}, (KernelExprContext.KernelExpr -> Store -> Location) -> Type
- Positional map: u_1 → p0, u_2 → p1
- Canonical: Store : Sort p0, Location : Sort p1

## 4. F₀ Extraction

- LevelParams: [w, x]
- Type: forall {Store : Type.{w}} {Location : Type.{x}}, (KernelExprContext.KernelExpr -> Store -> Location) -> Type
- Positional map: w → p0, x → p1
- Canonical: Store : Type p0, Location : Type p1

## 5. F₀R Extraction

- LevelParams: [u, v]
- Type: forall {Store : Sort.{u}} {Location : Sort.{v}}, (KernelExprContext.KernelExpr -> Store -> Location) -> Type
- Positional map: u → p0, v → p1
- Canonical: Store : Sort p0, Location : Sort p1

## 6. B₀ vs F₀

Result: DIFFERENT

Structural divergence:
- B₀: Sort.{u_1} (Sort p0)
- F₀: Type.{w} (Type p0 = Sort (succ p0))

Classification: F0_NARROWING_DETECTED

## 7. B₀ vs F₀R

Result: EQUIVALENT

Alpha-normalisation evidence:
- B₀ raw: [u_1, u_2]
- F₀R raw: [u, v]
- B₀ positional: p0, p1
- F₀R positional: p0, p1
- B₀ canonical: Sort p0, Sort p1
- F₀R canonical: Sort p0, Sort p1

Classification: F0R_SURFACE_ACCEPTED

## 8. Capability Decision

LEVEL_CONTROL_PASSES

## 9. Boundary

Exactly one declaration tested.
Exactly two comparisons authoritative.
No FDHT mathematics changed.
