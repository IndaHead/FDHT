# E5I-BVD-R3 FIVE-READING BINDER DETERMINISM REPORT

## 1. VERDICT
A — FIVE-READING BINDER DETERMINISM ESTABLISHED

## 2. START STATE
- HEAD: 054c39121d9fe40f99957a0e8833c5c8315f530d
- parent: d32233f228ac02b2b35a46133083269a09f5b54f
- status: clean

## 3. B0 IDENTITY
- commit: 0211411fa1df5a798daa576136918372bed709f9
- subject: Archive legacy probes and report probe status in CI

## 4. MODULE IDENTITY
- module: FDHT_Audit_ArbitraryCollision
- import: import FDHT_Audit_ArbitraryCollision
- target: KernelExprContext.TrajectoryBoundary

## 5. PRIMARY WORKTREE
- path: /tmp/FDHT_B0_R3_PRIMARY
- HEAD: 0211411fa1df5a798daa576136918372bed709f9
- status: clean

## 6. PRIMARY BUILD
- command: lake build
- exit: 0
- jobs: 51
- result: SUCCESS

## 7. FROZEN HARNESS
- path: /tmp/binder_det_r3_clean.lean
- hash: 1cf224c8aee17470ddb878372043dfeb33245f48b21143d73d8909fed24ef2fc
- import: FDHT_Audit_ArbitraryCollision
- target: KernelExprContext.TrajectoryBoundary

## 8. CANONICAL BYTE CONTRACT
Output format:
```
DECL:KernelExprContext.TrajectoryBoundary
BINDER_COUNT:<N>
BINDER:<pos>:<BinderInfo>
...
END
```
Fields: declaration identity, binder count, ordered positions, BinderInfo sequence.

## 9. R1
- exit: 0
- bytes:
```
DECL:KernelExprContext.TrajectoryBoundary
BINDER_COUNT:3
BINDER:0:implicit
BINDER:1:implicit
BINDER:2:default
END
```
- SHA-256: 55dcd81d49b5e2b232211bcb5583cca68a955eeabdf673ca00eb7623d85556c3

## 10. R2
- exit: 0
- SHA-256: 55dcd81d49b5e2b232211bcb5583cca68a955eeabdf673ca00eb7623d85556c3
- R1=R2: BYTE_IDENTICAL

## 11. R3
- exit: 0
- SHA-256: 55dcd81d49b5e2b232211bcb5583cca68a955eeabdf673ca00eb7623d85556c3
- R1=R3: BYTE_IDENTICAL

## 12. THREE-PROCESS GATE
THREE_PROCESS_PASS

## 13. CLEAN REBUILD
- command: lake clean && lake build
- exit: 0
- jobs: 51

## 14. R4
- exit: 0
- SHA-256: 55dcd81d49b5e2b232211bcb5583cca68a955eeabdf673ca00eb7623d85556c3
- R1=R4: BYTE_IDENTICAL

## 15. SECOND WORKTREE
- path: /tmp/FDHT_B0_R3_SECOND
- HEAD: 0211411fa1df5a798daa576136918372bed709f9
- status: clean

## 16. SECOND BUILD
- command: lake build
- exit: 0
- jobs: 51
- result: SUCCESS

## 17. R5
- exit: 0
- SHA-256: 55dcd81d49b5e2b232211bcb5583cca68a955eeabdf673ca00eb7623d85556c3
- R1=R5: BYTE_IDENTICAL

## 18. FIVE-READING MATRIX

| Reading | Environment | SHA-256 | Equal R1 |
|---------|-------------|---------|----------|
| R1 | Primary process 1 | 55dcd81d... | — |
| R2 | Primary process 2 | 55dcd81d... | YES |
| R3 | Primary process 3 | 55dcd81d... | YES |
| R4 | Clean rebuild | 55dcd81d... | YES |
| R5 | Independent worktree | 55dcd81d... | YES |

## 19. ENVIRONMENT LEAKAGE
NONE

## 20. FROZEN BINDER DIGEST
CANONICAL_BINDER_DIGEST = 55dcd81d49b5e2b232211bcb5583cca68a955eeabdf673ca00eb7623d85556c3

## 21. DIFFERENCE ANALYSIS
Not required. All readings identical.

## 22. DETERMINISM DECISION
BINDER_RECORD_DETERMINISM_ESTABLISHED

## 23. BINDER STATUS
BINDER_SURFACE_PARTIAL

## 24. REMAINING BINDER GATES
1. malformed-input fail-closed
2. valid-empty regression

## 25. AXIOM STATUS
AXIOM_FOOTPRINT_SUBSYSTEM_VALIDATED

## 26. SOURCE IMMUTABILITY
FDHT SOURCE IMMUTABLE
- no fdht/*.lean modified
- lakefile.toml unchanged
- lean-toolchain unchanged

## 27. REPORTS
This file.

## 28. FINAL DIFF
- changed paths: research/results/FDHT_E5I_BVD_R3_Five_Reading_Binder_Determinism.md
- unauthorised paths: none

## 29. COMMIT
Pending.

## 30. POST-COMMIT
Pending.

## 31. PUSH
- authority: NO
- pushed: NO

## 32. BOUNDARY
This task establishes five-reading binder determinism only.
Malformed-input controls remain unperformed.
Valid-empty regression remains unperformed.
No seven-module measurement occurred.
No FDHT mathematics changed.

## 33. STOP
E5I-BVD-R3 COMPLETE — CANONICAL B0 TRAJECTORYBOUNDARY BINDER RECORD IS BYTE-DETERMINISTIC ACROSS THREE INDEPENDENT PROCESSES, CLEAN REBUILD AND INDEPENDENT B0 WORKTREE; FROZEN BINDER DIGEST RECORDED; NO ENVIRONMENT LEAKAGE DETECTED; FDHT SOURCE UNCHANGED; MALFORMED/EMPTY GATES REMAIN OPEN; STOP.
