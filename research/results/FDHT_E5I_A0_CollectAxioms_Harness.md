# FDHT E5I-A0 Minimal collectAxioms Harness

## 1. Start State

Commit: 8738dd7a9f81690d0d643e6e2bd979a579ec839a

## 2. Active API

- Module: Lean.Util.CollectAxioms
- Function: Lean.collectAxioms
- Signature: {m : Type → Type} [Monad m] [MonadEnv m] (constName : Name) : m (Array Name)
- Return type: Array Name
- MonadEnv requirement: YES

## 3. Harness Design

The harness:
1. Imports FDHT_Audit_ArbitraryCollision
2. Checks declaration exists
3. Invokes collectAxioms via CoreM
4. Returns Array Name

## 4. Target Declaration

KernelExprContext.TrajectoryBoundary

## 5. Run 1

- Exit: SUCCESS
- Classification: SUCCESS_NONEMPTY
- Raw axioms: [Quot.sound]
- Canonical axioms: [Quot.sound]
- Count: 1

## 6. Infrastructure Decision

COLLECT_AXIOMS_HARNESS_WORKS

## 7. Boundary

A0 validates only direct real-environment collectAxioms execution.
It does not validate footprint equality/expansion/reduction semantics.
No FDHT mathematics changed.
