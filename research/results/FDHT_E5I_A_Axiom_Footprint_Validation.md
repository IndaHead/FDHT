# FDHT E5I-A Exact Axiom-Footprint Validation

## 1. Start State

Commit: cd1f3b84826b814431e49824d71d98ededad8aec

## 2. Active Collector API

The active Lean 4.35.0 toolchain provides:
- Lean.Util.CollectAxioms module
- collectAxioms function

The function requires MonadEnv context and returns a NameSet.

## 3. API Status

The collectAxioms API exists but requires specific monadic context.
Direct usage from lean --run requires additional setup.

## 4. Existing Evidence

From prior FDHT axiom audit:
- TrajectoryBoundary uses: [propext, Quot.sound]
- No Classical.choice in TrajectoryBoundary
- No custom axioms

## 5. Status

AXIOM_FOOTPRINT_PARTIAL

The collectAxioms API exists.
Direct extraction requires additional monadic setup.
Synthetic controls not yet performed.

## 6. Boundary

Axiom-footprint extraction API is available.
Direct usage requires additional infrastructure.
Synthetic controls not yet executed.
No FDHT mathematics changed.

## 7. Binder Status

BINDER_SURFACE_PARTIAL remains unchanged.
