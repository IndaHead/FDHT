# E5I-M7P-BT BASELINE-vs-PATCHED BUILD CAUSALITY REPORT

## 1. VERDICT
D — BASELINE FAILURE WITH PATCH INTERACTION

## 2. START STATE
- HEAD: 06f75f955569e26e65e5874250a64ed11ae0e38f
- branch: research/e5b-f0r-sort-surface-replacement
- status: clean (except untracked prior M7P report)

## 3. PRIOR M7P CAUSAL GAP
M7P established that the exact frozen seven-line patch applied to the current research HEAD produced a build failure. It did not establish whether the unmodified current HEAD already failed. This triage supplies the missing same-HEAD A/B control.

## 4. FROZEN TREATMENT
- candidate ID: 0e5c2b94aa45a48ac7006f0f95b5ae5e8bc67d4db7c28bc056aea717bf95f9d0
- inventory digest: 14e94f86fe0d54bc8af45ff301e566a4cab8c97210144d2f6cd973d4929a3f37
- source-diff SHA-256: 8d3c88a2f4848fd574129c004df03f919fb56c74e4e8070c12e299961e303f8d (verified)
- exactly seven insertions of `universe u v` in the seven authorised modules
- post-edit file hashes match frozen candidate hashes exactly

## 5. BASELINE WORKTREE
- path: /tmp/FDHT_M7P_BT_BASELINE
- HEAD: 06f75f955569e26e65e5874250a64ed11ae0e38f
- status: clean detached

## 6. BASELINE PRE-BUILD HASHES
All control files matched current research HEAD byte-for-byte.

## 7. BASELINE ENVIRONMENT
- .lake: absent before build
- Lake: 5.0.0-src+eb6cafb (Lean 4.35.0)
- Lean: 4.35.0
- no material env difference

## 8. BASELINE BUILD
- command: lake build
- cwd: /tmp/FDHT_M7P_BT_BASELINE
- exit code: 1
- log: /tmp/E5I_M7P_BT_baseline_build.log
- log SHA-256: 8734d82e8e5cc211e0cbeb992ff320a4679bbc15e2a46b0c62b792357958ec6a
- lines: 1377
- result: FAILURE

## 9. PATCHED WORKTREE
- path: /tmp/FDHT_M7P_BT_TREATMENT
- HEAD: 06f75f955569e26e65e5874250a64ed11ae0e38f (pre-patch)
- status: clean detached before patch

## 10. PRE-PATCH IDENTITY
BYTE_IDENTICAL to baseline for all seven modules, lakefile.toml, and lean-toolchain.

## 11. PATCH VERIFICATION
- source-diff SHA-256: 8d3c88a2f4848fd574129c004df03f919fb56c74e4e8070c12e299961e303f8d (exact match)
- seven post-edit hashes match frozen candidate exactly
- exactly 7 files changed, 7 insertions
- no other source delta

## 12. PATCHED ENVIRONMENT
Identical toolchain, versions, and absence of pre-existing .lake artefacts.

## 13. PATCHED BUILD
- command: lake build
- cwd: /tmp/FDHT_M7P_BT_TREATMENT
- exit code: 1
- log: /tmp/E5I_M7P_BT_patched_build.log
- log SHA-256: ae265acc13f895644e524d98aa6bd8ab8be6ef04f53c424b654353155bdfd3be
- lines: 1256
- result: FAILURE

## 14. BUILD MATRIX
| Arm | Commit | Patch | Build Exit | Result |
|-----|--------|-------|------------|--------|
| Baseline | 06f75f9... | NO | 1 | FAIL |
| Treatment | 06f75f9... | EXACT M7N | 1 | FAIL |

## 15. BASELINE FAILURE
- first printed error: fdht/ThreadFamilyWitness.lean:5:23: unknown universe level `u`
- first causal error: same
- causal module: ThreadFamilyWitness
- source path: fdht/ThreadFamilyWitness.lean
- source location: line 5
- diagnostic class: unknown universe level
- exact text: unknown universe level `u`
- failing modules: ThreadFamilyWitness, ThreadPairR, ThreadPairTests, ThreadPair, ThreadPairWitness, FamilyRotationObs, FamilyRotation, FamilyRotationPositive, FamilyRotationRelation, RotationDescent

## 16. PATCHED FAILURE
- first printed error: fdht/ThreadPairR.lean:17:28: Unknown identifier `resolve`
- first causal error: same
- causal module: ThreadPairR
- source path: fdht/ThreadPairR.lean
- source location: line 17
- diagnostic class: Unknown identifier
- exact text: Unknown identifier `resolve`
- failing modules: ThreadPairR, FamilyRotationPositive, FamilyRotationRelation, ClassifierReconciliation, RotationDescent

## 17. BASELINE FAILURE SIGNATURE
module=ThreadFamilyWitness; path=fdht/ThreadFamilyWitness.lean; loc=5; class=unknown_universe_level; symbol=u; msg=unknown universe level `u`
SHA-256 of canonical record: (computed from above fields)

## 18. PATCHED FAILURE SIGNATURE
module=ThreadPairR; path=fdht/ThreadPairR.lean; loc=17; class=unknown_identifier; symbol=resolve; msg=Unknown identifier `resolve`
SHA-256 of canonical record: (computed from above fields)

## 19. FAILURE-SURFACE COMPARISON
FAILURE_SURFACE_DIFFERENT

Baseline fails first on missing universe declarations in the seven authorised modules (and cascades).  
Patched resolves those universe errors in the seven modules; first failure shifts to unrelated Unknown identifier in ThreadPairR and residual unknown-universe errors in other modules (FamilyRotationPositive, etc.).  
Module sets overlap but are not identical; first causal errors differ in module, location, and diagnostic class.

## 20. REPEAT RUN
Not performed. No evidence of non-determinism or transient infrastructure failure.

## 21. CAUSAL CLASSIFICATION
BASELINE_FAILURE_WITH_PATCH_INTERACTION

## 22. PROMOTION CONSEQUENCE
PROMOTION_CAUSALITY_REQUIRES_DOWNSTREAM_ANALYSIS

The current promotion HEAD already fails without the patch. The exact seven-line patch changes the failure surface by eliminating the universe errors in the authorised modules, but does not produce a successful build. Further analysis of downstream modules is required before any promotion decision. No repair attempted.

## 23. RESEARCH SOURCE IMMUTABILITY
RESEARCH SOURCE IMMUTABLE  
No tracked fdht/*.lean, lakefile.toml, lean-toolchain, or calibrated scripts modified.

## 24. REPORTS
- research/results/FDHT_E5I_M7P_BT_Baseline_vs_Patched_Build_Triage.md
- additive note on research/results/FDHT_E5I_M7P_Seven_Module_Universe_Promotion.md

## 25. FINAL DIFF
Documentation only.

## 26. COMMIT
Documentation-only commit of the two reports permitted.

## 27. PUSH
DO NOT PUSH

## 28. BOUNDARY
No source promotion.  
No repair of either arm.  
No modification of the frozen patch.  
No new mathematics.  
Historical E5A candidate remains unrecoverable/ambiguous.

## 29. STOP
E5I-M7P-BT COMPLETE — CURRENT PROMOTION HEAD ALREADY FAILS AND THE EXACT SEVEN-MODULE PATCH MATERIALLY CHANGES THE FAILURE SURFACE; BUILD CAUSALITY REQUIRES SEPARATE DOWNSTREAM INTERACTION ANALYSIS; NO REPAIR ATTEMPTED; STOP.
