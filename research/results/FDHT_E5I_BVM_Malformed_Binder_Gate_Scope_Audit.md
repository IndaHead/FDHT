# E5I-BVM MALFORMED BINDER GATE SCOPE AUDIT

## 1. VERDICT
A — MALFORMED BINDER GATE RETIRED AS NOT APPLICABLE

## 2. START STATE
- Measured HEAD at audit: 495a900910f9a8a03d62e026aa2b3fed5a6f567f
- Parent of that commit: 7a2987f0532289a2d46ce64affa7850711d9d4da
- The 495a900 commit is a prior documentation-only record that the validator was not implemented.
- status at audit start: clean (after that documentation commit)
- scripts/FDHTSurfaceExtractor.lean SHA-256: 680ec7ffcf925ec1bad61e9c2ae404e765945cd8a67bbd58a62a4557d91fd688
- scripts/fdht_surface_compare.py SHA-256: 8cab7c48018f759d87b401b51663bb1103724a056ed57e1861a5b078a51abcd6
- R3 report SHA-256: 591e242a3720dbd3e9c365b63f864693537b98ba9850507daf7fab67c368232e

## 3. PRESERVED EVIDENCE
- BINDER_RECORD_DETERMINISM_ESTABLISHED
- BINDER_SURFACE_PARTIAL
- AXIOM_FOOTPRINT_SUBSYSTEM_VALIDATED
- Frozen B0 binder digest: 55dcd81d49b5e2b232211bcb5583cca68a955eeabdf673ca00eb7623d85556c3
- Reference declaration: KernelExprContext.TrajectoryBoundary
- Reference module: FDHT_Audit_ArbitraryCollision
- Reference B0: 0211411fa1df5a798daa576136918372bed709f9

## 4. EXTRACTOR INSPECTION
scripts/FDHTSurfaceExtractor.lean:

- serialiseLevel: structural Level serialisation
- binderInfoToString: maps BinderInfo constructors to strings (default/implicit/strictImplicit/instImplicit)
- serialiseExpr: embeds BinderInfo inside lam/forallE structural strings
- main: emits declaration inventory as name|levelParams|typeStr

It does NOT emit BINDER_COUNT or BINDER rows.
It does NOT expose a binder-record parser.
It does NOT consume binder records.
BinderInfo appears only as a component of the structural Expr type serialisation.

## 5. COMPARATOR INSPECTION
scripts/fdht_surface_compare.py:

- load_jsonl: loads JSONL declaration inventories
- compare_surfaces: compares by declaration name, category, typeExpr string equality, axiom set equality
- No binder-specific parsing
- No BINDER_COUNT handling
- No BINDER row parsing
- No BinderInfo validation
- Does not accept R3-format records
- Binder distinctions are compared only insofar as they affect the structural typeExpr string

## 6. TRACKED SEARCH
git grep for BINDER_COUNT, BINDER:, BinderInfo, binder record, canonical binder:

Production instrumentation matches:
- scripts/FDHTSurfaceExtractor.lean: binderInfoToString and serialiseExpr embedding of BinderInfo

Research report text matches only (research/results/*.md):
- E5I-B, BV, BVC, BVC-R, BVD, BVD-R3, BVM documentation

No production instrumentation consumes serialised binder records.

## 7. R3 FORMAT PROVENANCE
TEMPORARY_UNTRACKED_MEASUREMENT_FORMAT

Evidence:
- The DECL / BINDER_COUNT / BINDER / END format appears in research/results/FDHT_E5I_BVD_R3_Five_Reading_Binder_Determinism.md as the output of temporary untracked harnesses under /tmp.
- Those harnesses are not tracked.
- No tracked script reads or writes that format.

## 8. ARCHITECTURE CLASSIFICATION
TEMPORARY_HARNESS_ONLY

Supporting classifications:
- INTERNAL_STRUCTURAL_BINDER_COMPARISON_ONLY (binder distinctions live inside structural Expr type serialisation)
- PRODUCER_ONLY_NO_BINDER_CONSUMER (temporary harness emitted records; no tracked consumer accepts them)

## 9. MALFORMED-GATE APPLICABILITY
MALFORMED_BINDER_GATE_NOT_APPLICABLE

Reason:
- No tracked arbitrary binder-record input boundary exists.
- Malformed serialised R3 records cannot reach the comparator as such.

## 10. MALFORMED CONTROLS
NOT EXECUTED

Reason: gate not applicable. No consumer to attack. Fabricating fixtures against a nonexistent interface is prohibited.

## 11. NON-REACHABILITY
SERIALISED_BINDER_RECORD_NOT_AN_ARCHITECTURAL_INPUT

Evidence:
- No parser consumes R3-format records.
- No persistent channel stores them for later ingestion.
- No comparator entry point accepts them.
- Tracked comparison path is JSONL declaration inventories with structural typeExpr strings.

## 12. CONSUMER PRESSURE
NO_CONSUMER_FOUND

Search of tracked instrumentation and reports found no concrete downstream requirement that needs arbitrary persisted binder-record ingestion. Existing surface comparison uses structural Expr serialisation directly.

## 13. GATE RETIREMENT
MALFORMED_BINDER_RECORD_GATE_RETIRED_AS_ARTIFICIAL

This is NOT PASS.
This is NOT FAIL.
This is NOT APPLICABLE TO CURRENT ARCHITECTURE.

Probe requirement was not treated as system requirement. No new validator was implemented.

## 14. VALID-EMPTY APPLICABILITY
VALID_EMPTY_GATE_NOT_SEPARATE

Reasoning:
- Binder-free declarations produce structural type serialisations with no forallE/lam binder chain.
- Those are compared through the normal typeExpr path of the declaration surface comparator.
- There is no separate binder-record channel that would require a distinct empty-record regression.
- Full empty-regression applicability decision is deferred; this task does not execute or close that gate.

## 15. MALFORMED DECISION
MALFORMED_BINDER_GATE_NOT_APPLICABLE

## 16. BINDER STATUS
BINDER_SURFACE_PARTIAL_PENDING_EMPTY_SCOPE_DECISION

Preserved:
- BINDER_RECORD_DETERMINISM_ESTABLISHED
- Existing structural binder discrimination evidence

Not promoted to full validation. Malformed serialised-record gate retired as artificial. Empty-scope decision remains open.

## 17. AXIOM STATUS
AXIOM_FOOTPRINT_SUBSYSTEM_VALIDATED

## 18. SOURCE IMMUTABILITY
FDHT SOURCE IMMUTABLE
- no fdht/*.lean modified
- lakefile.toml unchanged
- lean-toolchain unchanged
- workflows unchanged
- probes unchanged
- axiom artefacts unchanged

## 19. REPORTS
- This file: research/results/FDHT_E5I_BVM_Malformed_Binder_Gate_Scope_Audit.md
- Prior BVM report preserved and updated additively

## 20. FINAL DIFF
Authorised documentation only.

## 21. COMMIT
Pending.

## 22. PUSH
- authority: NO
- pushed: NO

## 23. BOUNDARY
This audit established that malformed serialised binder records are not an architectural input of the tracked instrumentation.
No validator was built.
No FDHT mathematics changed.
Five-reading determinism and axiom subsystem validation remain preserved.
Valid-empty scope remains unresolved.

## 24. STOP
E5I-BVM COMPLETE — MALFORMED SERIALISED BINDER-RECORD GATE RETIRED AS NOT APPLICABLE: NO TRACKED BINDER-RECORD CONSUMER OR CONCRETE DOWNSTREAM CONSUMER PRESSURE EXISTS; EXISTING STRUCTURAL BINDER EVIDENCE PRESERVED; FDHT SOURCE UNCHANGED; VALID-EMPTY SCOPE REMAINS TO BE RESOLVED; STOP.

---

## ADDITIVE NOTE — VALID-EMPTY SCOPE CLOSED (E5I-BVE)

Subsequent scope audit established:

- VALID_EMPTY_GATE_NOT_SEPARATE
- NO_SEPARATE_EMPTY_BINDER_CONSUMER
- VALID_EMPTY_BINDER_GATE_RETIRED_AS_ARTIFICIAL
- Natural specimen: KernelExprContext.thirdFold_conversion_status
- typeExpr: const(String,[])
- Carrying mechanism: TYPEEXPR_CARRIED_BINDER_FREE_EQUIVALENCE
- Binder subsystem: BINDER_SURFACE_VALIDATED_WITH_SCOPE_CLOSURE
- Measurement rig: SURFACE_COMPARATOR_MEASUREMENT_RIG_READY
- No FDHT mathematics changed.
