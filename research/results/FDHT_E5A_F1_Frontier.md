# FDHT E5A F₁ Frontier Freeze

## Context

F₀ repair applied to FDHT_Audit_ArbitraryCollision.lean:
- Added `universe u v w x` to top-level KernelExprContext namespaces
- Added `variable {Store : Type w}` and `variable {Location : Type x}` to those namespaces

## F₀ Status

FDHT_Audit_ArbitraryCollision no longer appears in the failing targets list.

## F₁ Exposed Frontier

Failing targets:
- ThreadQuadWitness
- ThreadTripleWitness
- Clean
- FDHTTrajectoryAPI
- FDHTThreadCore

Error categories:

### Unknown universe levels
- ThreadQuadWitness.lean:4: unknown universe level `u`, `v`
- ThreadTripleWitness.lean:4: unknown universe level `u`, `v`
- Clean.lean:6-7: unknown universe level `u`, `v`
- FDHTTrajectoryAPI.lean:13: unknown universe level `u`, `v`

### Unknown identifiers
- projectThreadQuad (3 sites)
- projectThreadTriple (3 sites)
- projectThreadPair (2 sites)
- projectThreadFamily (2 sites)
- trajectoryQuotientHom (4 sites)
- trajectoryQuotientHom_surjective (1 site)

## Error Count

35 errors total.

## Classification

F₁ is a mixed surface:
- universe-level declarations needed in multiple files
- identifier resolution issues (possibly cascade from universe failures)

## Boundary

This is the newly exposed frontier after F₀ repair.
No further repair is authorised in this step.
