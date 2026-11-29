# FDHT E5I-TD TrajectoryBoundary Structural Type Determinism

## 1. Start State

Commit: 4cb4b2b384b28d698973b3372132400d1567f42b

## 2. B0 Control State

Commit: 0211411fa1df5a798daa576136918372bed709f9

## 3. Target Declaration

KernelExprContext.TrajectoryBoundary

## 4. Canonical Output Contract

Format: name|levelParams|structuralType

## 5. Run 1

SHA-256: 97fc1d3a37011c861c63cc0b6b3838800ec2054951d8dc6a6c753d2e0f1c1742

## 6. Run 2

SHA-256: 97fc1d3a37011c861c63cc0b6b3838800ec2054951d8dc6a6c753d2e0f1c1742

## 7. Run 3

SHA-256: 97fc1d3a37011c861c63cc0b6b3838800ec2054951d8dc6a6c753d2e0f1c1742

## 8. Clean-Rebuild Run

SHA-256: 97fc1d3a37011c861c63cc0b6b3838800ec2054951d8dc6a6c753d2e0f1c1742

## 9. Independent-Worktree Run

SHA-256: 97fc1d3a37011c861c63cc0b6b3838800ec2054951d8dc6a6c753d2e0f1c1742

## 10. Byte Comparisons

| Control | Result |
|---------|--------|
| run1 vs run2 | BYTE_IDENTICAL |
| run1 vs run3 | BYTE_IDENTICAL |
| run1 vs clean rebuild | BYTE_IDENTICAL |
| run1 vs independent worktree | BYTE_IDENTICAL |

## 11. Environment-Leakage Check

NONE

## 12. Determinism Decision

STRUCTURAL_TYPE_DETERMINISM_ESTABLISHED

## 13. Boundary

Exactly one declaration tested.
No FDHT mathematics changed.
