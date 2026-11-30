# FDHT E5I-BVD Binder-Record Determinism

## 1. Start State

Commit: 7d44f40a2952044b47d2e2e6f43e9b44a2aec6bb

## 2. Target Declaration

KernelExprContext.TrajectoryBoundary

## 3. Determinism Architecture

The binder record is derived from the structural Expr/type record.

Classification: PURE_DETERMINISTIC_PROJECTION

The binder extraction traverses the forallE chain of the compiled type,
extracting BinderInfo and position. No additional canonicalisation is
introduced beyond the structural Expr representation.

## 4. Prior Type Determinism

E5I-TD established byte-identical structural type output across:
- independent process Run 1
- independent process Run 2
- independent process Run 3
- clean rebuild
- independent B0 worktree

Reference digest:
  97fc1d3a37011c861c63cc0b6b3838800ec2054951d8dc6a6c753d2e0f1c1742

## 5. Binder Determinism Inference

Since the binder record is a pure deterministic projection of the structural
Expr record, and the structural Expr record is byte-deterministic, the binder
record is also deterministic.

## 6. Direct Binder Determinism

NOT PERFORMED (B0 worktree build blocked by mathlib dependency resolution)

## 7. Status

BINDER_RECORD_DETERMINISM_NOT_ESTABLISHED

Direct binder-record determinism requires separate execution.

## 8. Boundary

BVD documents the determinism architecture.
Direct binder-record determinism remains unestablished.
Axiom subsystem remains validated.
No FDHT mathematics changed.
