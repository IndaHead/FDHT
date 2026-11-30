# E5I-M7N PROSPECTIVE SEVEN-MODULE CANDIDATE REPORT

## 1. VERDICT
A — PROSPECTIVE SEVEN-MODULE CANDIDATE ESTABLISHED

## 2. START STATE
- HEAD: 82cb0965316b57d6ba209051329ace151697245f
- status: clean
- lineage contains: 82cb096

## 3. HISTORICAL-CANDIDATE SEPARATION
Historical E5A temporary candidate remains:
  UNRECOVERABLE / AMBIGUOUS
  (E5I-M7C classification D)

This candidate is a NEW prospective design from exact B0.
It is NOT claimed to reproduce the historical E5A candidate.

## 4. B0 STATE
- commit: 0211411fa1df5a798daa576136918372bed709f9
- worktree: /tmp/FDHT_M7N_B0
- status: clean detached
- unmodified B0 build: SUCCESS (51 jobs)

## 5. FROZEN RIG
- scripts/FDHTSurfaceExtractor.lean: 680ec7ffcf925ec1bad61e9c2ae404e765945cd8a67bbd58a62a4557d91fd688
- scripts/fdht_surface_compare.py: 8cab7c48018f759d87b401b51663bb1103724a056ed57e1861a5b078a51abcd6
- SURFACE_COMPARATOR_MEASUREMENT_RIG_READY

## 6. SEVEN-MODULE INVENTORY
1. fdht/FamilyRotation.lean / FamilyRotation
2. fdht/FamilyRotationObs.lean / FamilyRotationObs
3. fdht/ThreadFamilyWitness.lean / ThreadFamilyWitness
4. fdht/ThreadPair.lean / ThreadPair
5. fdht/ThreadPairR.lean / ThreadPairR
6. fdht/ThreadPairTests.lean / ThreadPairTests
7. fdht/ThreadPairWitness.lean / ThreadPairWitness

## 7. INVENTORY DIGEST
M7N_INVENTORY_SHA256: 14e94f86fe0d54bc8af45ff301e566a4cab8c97210144d2f6cd973d4929a3f37

## 8. B0 BUILD
- exit: 0
- jobs: 51
- result: SUCCESS

## 9–15. MODULE UNIVERSE AUDITS

All seven modules use unconstrained universe identifiers `u` and `v` in:
  variable {Store : Sort u} {Location : Sort v}
  (or equivalent multiline form)

No module currently has an explicit `universe` declaration.
No other unconstrained universe names are used.

Minimum explicit declaration for each: `universe u v`

### Module 1 — FamilyRotation
- uses u: YES
- uses v: YES
- current explicit: NONE
- decision: EXPLICIT_UNIVERSE_u_v
- anchor: immediately before line `variable {Store : Sort u} {Location : Sort v}`
- inserted: `universe u v`

### Module 2 — FamilyRotationObs
- uses u: YES
- uses v: YES
- current explicit: NONE
- decision: EXPLICIT_UNIVERSE_u_v
- anchor: immediately before line `variable {Store : Sort u} {Location : Sort v}`
- inserted: `universe u v`

### Module 3 — ThreadFamilyWitness
- uses u: YES
- uses v: YES
- current explicit: NONE
- decision: EXPLICIT_UNIVERSE_u_v
- anchor: immediately before line `variable {Store : Sort u} {Location : Sort v}`
- inserted: `universe u v`

### Module 4 — ThreadPair
- uses u: YES
- uses v: YES
- current explicit: NONE
- decision: EXPLICIT_UNIVERSE_u_v
- anchor: immediately before line `variable`
- inserted: `universe u v`

### Module 5 — ThreadPairR
- uses u: YES
- uses v: YES
- current explicit: NONE
- decision: EXPLICIT_UNIVERSE_u_v
- anchor: immediately before line `variable`
- inserted: `universe u v`

### Module 6 — ThreadPairTests
- uses u: YES
- uses v: YES
- current explicit: NONE
- decision: EXPLICIT_UNIVERSE_u_v
- anchor: immediately before line `variable`
- inserted: `universe u v`

### Module 7 — ThreadPairWitness
- uses u: YES
- uses v: YES
- current explicit: NONE
- decision: EXPLICIT_UNIVERSE_u_v
- anchor: immediately before line `variable {Store : Sort u} {Location : Sort v}`
- inserted: `universe u v`

## 16. DESIGN TABLE

| # | Module | Required | B0 Explicit? | Change | Anchor | Decision |
|---|--------|----------|--------------|--------|--------|----------|
| 1 | FamilyRotation | u v | NONE | universe u v | before variable | MODULE_CANDIDATE_SPECIFIED |
| 2 | FamilyRotationObs | u v | NONE | universe u v | before variable | MODULE_CANDIDATE_SPECIFIED |
| 3 | ThreadFamilyWitness | u v | NONE | universe u v | before variable | MODULE_CANDIDATE_SPECIFIED |
| 4 | ThreadPair | u v | NONE | universe u v | before variable | MODULE_CANDIDATE_SPECIFIED |
| 5 | ThreadPairR | u v | NONE | universe u v | before variable | MODULE_CANDIDATE_SPECIFIED |
| 6 | ThreadPairTests | u v | NONE | universe u v | before variable | MODULE_CANDIDATE_SPECIFIED |
| 7 | ThreadPairWitness | u v | NONE | universe u v | before variable | MODULE_CANDIDATE_SPECIFIED |

## 17. MINIMALITY
M7N_PATCH_MINIMAL
- every declared universe is used
- no required universe omitted
- no declaration modified
- one insertion hunk per file
- no external formatting change

## 18. FROZEN PATCH
7 files changed, 7 insertions(+)
Exactly one line `universe u v` inserted immediately before the first `variable` line in each file.

## 19. PATCH MANIFEST
B0 hashes and candidate hashes recorded in manifest file.
Manifest SHA-256: 67b0f900d9c89b1920ee5b9d63347d2610dd0f2a81181e447bbbd74d99a014bd

## 20. PATCH-MANIFEST SHA-256
67b0f900d9c89b1920ee5b9d63347d2610dd0f2a81181e447bbbd74d99a014bd

## 21. SOURCE-DIFF SHA-256
8d3c88a2f4848fd574129c004df03f919fb56c74e4e8070c12e299961e303f8d

## 22. CANDIDATE FILE HASHES
- FamilyRotation: e1ee4cea1e0e9116d8f45c56101b12d2feb6b30c522c0128dbf85ee3971cf869
- FamilyRotationObs: a6af2c8275fdf36a0dff0bc336d8e00b9217d09320d0d9723232140751f808f2
- ThreadFamilyWitness: 8c01c9baaaddae12316585cad0e9349d0c39f2c4c7f7dae1e89fb0027190a3b5
- ThreadPair: 39d42a1a8528e52e564b19e7c4a61e50f8431dc92ca7bf75fa1b8f7e0b0f02ee
- ThreadPairR: 95f655264579de8ebf0d4dfef56fde3b9aed2f9b3bf29846879e45e062742fe9
- ThreadPairTests: 6d03b042f7fe21c3a7e047dae2f376669f194a73fa4964000c03e0d8bdb5d58b
- ThreadPairWitness: 65740482ce5caf79f9db71812dfb794e8b17e3cdb186baed20225dec69fbb160

## 23. E5I_M7N_CANDIDATE_ID
0e5c2b94aa45a48ac7006f0f95b5ae5e8bc67d4db7c28bc056aea717bf95f9d0

## 24. CANDIDATE BUILD
- command: lake build
- exit: 0
- jobs: 51
- result: SUCCESS

## 25. BUILD DECISION
M7N_CANDIDATE_BUILD_SUCCESS

## 26. SECOND RECONSTRUCTION
- worktree: /tmp/FDHT_M7N_B0_2
- B0: 0211411fa1df5a798daa576136918372bed709f9
- patch applied: git apply /tmp/m7n_diff.patch
- result: IDENTICAL file hashes

## 27. REPRODUCIBILITY
IDENTICAL
- seven file hashes match
- source diff matches
- candidate ID matches

## 28. FINAL CANDIDATE DECISION
PROSPECTIVE_CANDIDATE_ESTABLISHED

## 29. RESEARCH SOURCE IMMUTABILITY
RESEARCH FDHT SOURCE IMMUTABLE
- no fdht/*.lean modified in current research worktree
- lakefile.toml unchanged
- lean-toolchain unchanged
- calibrated scripts unchanged
- CI unchanged

## 30. REPORTS
This file.

## 31. FINAL DIFF
Documentation only.

## 32. COMMIT
Pending.

## 33. PUSH
- authority: NO
- pushed: NO

## 34. BOUNDARY
A new prospective seven-module explicit-universe candidate was defined from exact B0. Each module was independently audited and requires `universe u v`. The patch was frozen before build. Build succeeded. Independent reconstruction produced identical bytes. Historical E5A candidate remains unrecoverable and distinct. No tracked FDHT mathematics changed. Surface conservation was not measured.

## 35. STOP
E5I-M7N COMPLETE — NEW PROSPECTIVE SEVEN-MODULE EXPLICIT-UNIVERSE CANDIDATE DEFINED FROM EXACT B0, PATCH FROZEN BEFORE BUILD, BUILT SUCCESSFULLY, RECONSTRUCTED IDENTICALLY IN AN INDEPENDENT B0 WORKTREE, AND FROZEN UNDER E5I_M7N_CANDIDATE_ID; HISTORICAL CANDIDATE REMAINS UNRECOVERABLE AND DISTINCT; CURRENT TRACKED FDHT SOURCE UNCHANGED; SURFACE CONSERVATION NOT YET MEASURED; STOP.
