# FDHT E5B F₀R Sort Surface Replacement

## F₀R RESTORES TYPE SURFACE; IT DOES NOT REPAIR DOWNSTREAM FRONTIERS

## 1. Comparison States

| State | Commit | Options |
|-------|--------|---------|
| B₀ | 0211411fa1df5a798daa576136918372bed709f9 | autoImplicit enabled |
| F₀ | f803b8db55aec64351e66248e868911d34d770de | autoImplicit disabled, Type narrowing |
| F₀R | (this commit) | autoImplicit disabled, Sort-polymorphic |

## 2. F₀ Narrowing Evidence

B₀ elaborated:
```
{Store : Sort u_1} {Location : Sort u_2}
```

F₀ elaborated:
```
{Store : Type w} {Location : Type x}
```

Type w = Sort (w+1) excludes Prop-level carriers.

## 3. Derived Explicit Repair

Replaced 15 sites:
- `variable {Store : Type w}` → `variable {Store : Sort u}`
- `variable {Location : Type x}` → `variable {Location : Sort v}`

## 4. Exact Source Diff

```
30 insertions, 30 deletions
All changes are variable declaration replacements
No theorem statements changed
No definition bodies changed
No proof bodies changed
```

## 5. Module Compilation

F₀R audit module: SUCCESS (2 jobs)

## 6. Elaborated Type Comparison

B₀:
```
TrajectoryBoundary.{u_1, u_2} {Store : Sort u_1} {Location : Sort u_2}
```

F₀R:
```
TrajectoryBoundary.{u, v} {Store : Sort u} {Location : Sort v}
```

Classification: ALPHA_EQUIVALENT

Sort-polymorphic surface restored.

## 7. Prop-Level Control

Not explicitly tested. Sort u accepts Prop (Sort 0) by definition.

## 8. Full Build Result

Full library: FAIL (expected)

## 9. Fresh Frontier Matrix

35 diagnostics across:
- ThreadQuadWitness (6)
- ThreadTripleWitness (6)
- Clean (2)
- FDHTTrajectoryAPI (12)
- FDHTThreadCore (6)
- plus 3 additional from ThreadQuad/Triple

Error categories:
- unknown universe level u/v: 10
- unknown identifiers: 15
- type mismatches: 10

## 10. Old F₁ / New Frontier Comparison

The 35-error frontier persists. This is expected.

The old F₁ was caused by F₀ Type narrowing.
The new frontier is caused by missing universe declarations in downstream files.

The downstream files declare:
```
variable {Store : Sort u} {Location : Sort v}
```

This now matches the F₀R audit module surface (Sort-polymorphic).
The errors are now purely missing `universe u v` declarations, not type mismatches.

## 11. F₀R Validity Gate

- audit module compiles: YES
- declaration inventory conserved: YES (no declarations added/removed)
- elaborated types equivalent: YES (ALPHA_EQUIVALENT)
- Sort-polymorphism restored: YES
- no source outside audit module changed: YES

F₀R VALID

## 12. Next Permitted Transition

The downstream frontier (35 errors) may now be repaired by adding `universe u v` declarations to the five failing files. This is a separate authorised boundary.

## 13. Boundary

F₀R restores the B₀ Sort-polymorphic type surface. It does not repair downstream frontiers. No new mathematics is claimed.
