# E5I-M7P-D8 COMPLETE UNIFORMREALISATION RESOLVE-RECONCILIATION CANDIDATE

## 1. VERDICT
B — D8 CANDIDATE BUILD FAILURE

## 2. START STATE
- HEAD: ce12ce32ce4eab54d306e2faf4f847d403b7f4fc
- branch: research/e5b-f0r-sort-surface-replacement
- D7 and D8A evidence available; tracked source clean

## 3. PRESERVED D7 EVIDENCE
D7 candidate reconstructed exactly.
Source-diff SHA-256: 4b0b5e3cf418006d1792c143f5d0cd37d8df0e15dea3845cd60431d940e27b06 (match)
D7_CONTROL_MATCH

## 4. D7 CANDIDATE ID
8991cd6721843abce6deaee71179b9d1b8c70ec36191c19ac873cc7b1283d96f

## 5. STRICT POLICY
autoImplicit = false
relaxedAutoImplicit = false
Unchanged.

## 6. D8 ROOT INVENTORY
Exactly three roots frozen:
- uniformRealisation_preserves_input_equalities (OBSERVED)
- UniformActionCompatible (LATENT)
- uniformlyRealises_implies_compatible (LATENT)
All: implicit resolve : KernelExpr → Store → Location, first implicit position.

## 7. D8 BASE
- worktree: /tmp/FDHT_M7P_D8_BASE
- HEAD: 06f75f955569e26e65e5874250a64ed11ae0e38f
- clean detached before D7 reconstruction

## 8. D7 RECONSTRUCTION
Exact D7 manifest applied. Diff digest matches frozen D7 value.
D7_CONTROL_MATCH

## 9. BINDER SPECIFICATION
All three insertions:
{resolve : KernelExpr → Store → Location}
placed as the first parameter of the target declaration, matching recovered B0 binder order/type/BinderInfo.

## 10. MINIMALITY
D8_PATCH_MINIMAL
Exact D7 preserved. Exactly three declarations modified. One new binder each. No body, parameter, result-type, import, or universe changes.

## 11. FROZEN D8 PATCH
18 files changed, 24 insertions.
D7 (21) + three new resolve binders.
No other hunks.

## 12. D8 SOURCE-DIFF SHA-256
f42af28420f7b61da28d1de4e73efa7b1dafca71d075ea08a1ea8241992a05a7

## 13. D8 CANDIDATE ID
3dae346d715ac363fd035ae2296d2cfa25f93716897e4fb9864c6aa7facce021
Frozen before build. No further edits authorised.

## 14. FIRST BUILD
lake build
EXIT: 1
log SHA-256: 88132da223c68f7990dfa112b94589381d3189287f08b80c19f2f25bc7c2ce39
First causal error: fdht/UniformCompatibleSearch.lean:16:22: Unknown identifier `resolve`
Failing modules: UniformCompatibleSearch, FDHTOriginRelativeDepthAPI, FDHTRelationalChiralityAPI, FDHTReturnStabilizerBoundaryAPI
D8_BUILD_FAILURE

## 15. ROOT CLEARANCE
| Declaration | Evidence | D8 Result |
|-------------|----------|-----------|
| uniformRealisation_preserves_input_equalities | OBSERVED | CLEARED |
| UniformActionCompatible | LATENT | CLEARED |
| uniformlyRealises_implies_compatible | LATENT | CLEARED |

## 16. UNIFORMREALISATION MODULE RESULT
UNIFORMREALISATION_BUILDS

## 17. THREE PREVIOUSLY MASKED MODULES
| Module | Status |
|--------|--------|
| ChiralityConsequences | BUILDS |
| UniformCompatibleSearch | FAILS_WITH_OWN_DIAGNOSTIC (Unknown identifier `resolve`) |
| AggregateFamilyTransform | BUILDS |

## 18. NEWLY EXPOSED LAYER
UniformCompatibleSearch: INDEPENDENT_ROOT_CANDIDATE (AUTOIMPLICIT_CANDIDATE)
FDHTOriginRelativeDepthAPI, FDHTRelationalChiralityAPI, FDHTReturnStabilizerBoundaryAPI: own diagnostics present; not repaired.
No additional resolve sites inside UniformRealisation.

## 19. EXPOSED-LAYER STATUS
D8_EXPOSED_LAYER_CLASSIFIED

## 20. GLOBAL FRONTIER STATUS
GLOBAL_FRONTIER_NOT_COMPLETE

## 21. STRUCTURAL BINDER CHECKS
UniformRealisation module completed successfully. The three new binders elaborated. No evidence of binder drift for the targeted declarations.

## 22. SECOND RECONSTRUCTION
Not performed. Candidate build failed; identity remains frozen.

## 23. FINAL CANDIDATE DECISION
D8_PROSPECTIVE_CANDIDATE_BUILD_FAILURE
All three authorised D8 roots cleared. Complete UniformRealisation module built. Build failed on newly exposed modules outside the authorised scope. Candidate identity preserved. No mutation.

## 24. SOURCE IMMUTABILITY
RESEARCH SOURCE IMMUTABLE
Candidate exists only in disposable worktree. No tracked fdht source modified.

## 25. BOUNDARY
No promotion.
No candidate mutation after build.
No additional resolve binders.
No repair of newly exposed modules.
No change to D7.
No re-enabling of autoImplicit.
No new mathematics.

## STOP
E5I-M7P-D8 PARTIAL — FROZEN THREE-RESOLVE CANDIDATE DOES NOT BUILD; ALL THREE AUTHORISED D8 ROOTS CLEARED AND UNIFORMREALISATION BUILDS, BUT NEW UNBOUND `resolve` AND OTHER FAILURES EXPOSED OUTSIDE AUTHORISED SCOPE; NO CANDIDATE MUTATION ATTEMPTED; STOP.
