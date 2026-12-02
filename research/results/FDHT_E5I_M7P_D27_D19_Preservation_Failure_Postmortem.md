# FDHT — E5I-M7P-D27 D19 Preservation Failure Postmortem

## 1. VERDICT

C — EXACT D19 NOT RECOVERED FROM GIT EVIDENCE

## 2. HISTORICAL D19 IDENTITY

CANDIDATE_ID:
668d1a00eac1d6a1d069139cfb563eaee00170331314a927ed5916cd7ae807c8

FROZEN_SOURCE_DIFF_SHA256:
fdf94d01650f339bcd5a8b0ed1e0da0064e73f71853276b94c3579385e88c5ed

## 3. OBSERVED CURRENT STATE

PATH: /tmp/FDHT_M7P_D19_BASE
HEAD: 06f75f955569e26e65e5874250a64ed11ae0e38f
CURRENT_SOURCE_DIFF_SHA256: 070ff5c13177b854041687efe7c4f8457fff22c604e560b251463f8bcb1fcbd0

The current worktree does not match the frozen D19 identity.

## 4. RECOVERY ATTEMPTS

D27-R1: Searched filesystem for preserved patches and reconstruction packages.
D27-R2: Searched Git refs, reflogs, reachable objects, unreachable/dangling objects, candidate commits, trees, and blobs.

## 5. SEARCH BOUNDARIES

- REFLOG_SEARCH_COMPLETE
- REACHABLE_OBJECT_SEARCH_COMPLETE
- UNREACHABLE_OBJECT_SEARCH_COMPLETE
- CANDIDATE_COMMIT_SEARCH_COMPLETE
- CANDIDATE_TREE_SEARCH_COMPLETE
- CANDIDATE_BLOB_SEARCH_COMPLETE

## 6. RECOVERY RESULT

EXACT D19 NOT RECOVERED

The candidate ID is not a valid Git object. The frozen source-diff SHA-256 is not present in any commit, tree, blob, or reflog.

## 7. PRESERVATION FAILURE CLASSIFICATION

PRESERVATION FAILURE — IDENTIFICATION SUFFICIENCY DID NOT IMPLY RECONSTRUCTION SUFFICIENCY

## 8. IDENTIFICATION CONSUMER

"Does this available candidate equal frozen D19?"

The retained source-diff hash can answer this.

## 9. RECONSTRUCTION CONSUMER

"Can frozen D19 be recreated exactly?"

The retained hash and candidate identifier cannot answer this.

## 10. LOST/COLLAPSED DISTINCTION

IDENTIFICATION SUFFICIENCY ≠ RECONSTRUCTION SUFFICIENCY

HASH-BASED IDENTITY EVIDENCE ≠ RECONSTRUCTION EVIDENCE

## 11. ROOT CAUSE

PRIMARY: The exact historical D19 candidate state was not frozen as an independently reconstructable preservation package.

SECONDARY: Candidate identity/hash provenance was treated as sufficient preservation for a future workload whose requirements had not yet been tested.

## 12. CONSEQUENCE

The retained evidence can reject mismatching candidate states but cannot reconstruct the missing exact candidate.

## 13. FDHT SELF-AUDIT FINDING

During development of FDHT, information relevant to a later declared consumer was collapsed or left unpreserved before that downstream consumer had been identified and tested.

This violated the working FDHT discipline:

PRESERVE DISTINCTIONS UNTIL SUFFICIENT EVIDENCE JUSTIFIES COLLAPSE.

The lost distinction became relevant to the later consumer: EXACT_D19_RECONSTRUCTION_FOR_STRUCTURAL_MEASUREMENT.

## 14. CORRECTIVE PRESERVATION RULE

NO EXPERIMENTAL CANDIDATE MAY BECOME A FROZEN MEASUREMENT OR PROMOTION CANDIDATE UNLESS ITS PRESERVATION PACKAGE IS INDEPENDENTLY SUFFICIENT FOR EXACT RECONSTRUCTION.

## 15. FUTURE CANDIDATE PRESERVATION REQUIREMENTS

A future candidate package must preserve:

1. exact Git base identity
2. exact complete source diff
3. complete candidate source/tree state where required
4. candidate identifier
5. source-diff SHA-256
6. per-file SHA-256 manifest
7. elaboration/build policy
8. toolchain identity
9. relevant measurement artefacts
10. independent reconstruction procedure
11. independent reconstruction result
12. reconstructed candidate digest
13. provenance manifest
14. manifest SHA-256

Before destructive cleanup:

ORIGINAL → PACKAGE → INDEPENDENT RECONSTRUCTION → EXACT MATCH → RETIREMENT AUTHORITY

## 16. HISTORICAL D19 DISPOSITION

HISTORICAL_CANDIDATE_IDENTITY_RECORDED
EXACT_CANDIDATE_STATE_UNRECOVERABLE_FROM_AVAILABLE_EVIDENCE
NOT_AVAILABLE_FOR_D27_STRUCTURAL_MEASUREMENT
NOT_AVAILABLE_FOR_PROMOTION

## 17. EXPLICIT NON-CLAIMS

- D19 mathematics is not refuted.
- Structural conservation is not established.
- Structural drift is not established.
- Historical D19 was not recovered.
- Historical D19 was not reconstructed.
- No replacement candidate has been created.
- No promotion is authorised.
- No permanent FDHT mathematics is added by this post-mortem.
- The preservation failure is a concrete development-process observation, not a universal theorem.

## 18. SOURCE IMMUTABILITY

No fdht/*.lean files modified.
No extractor modified.
No toolchain modified.
No D19 source modified.

## 19. EVIDENCE REFERENCES

- D27-R1: Identity reconstruction attempt
- D27-R2: Git object and reflog forensics
- Frozen D19 candidate ID: 668d1a00eac1d6a1d069139cfb563eaee00170331314a927ed5916cd7ae807c8
- Frozen source-diff: fdf94d01650f339bcd5a8b0ed1e0da0064e73f71853276b94c3579385e88c5ed

## 20. STOP

E5I-M7P-D27-R3 COMPLETE — D19 PRESERVATION FAILURE POST-MORTEM ARCHIVED; IDENTIFICATION SUFFICIENCY DISTINGUISHED FROM RECONSTRUCTION SUFFICIENCY; CONSUMER-RELATIVE INFORMATION LOSS RECORDED; CORRECTIVE RECONSTRUCTION-PRESERVATION RULE FROZEN; HISTORICAL D19 RETAINED AS UNRECOVERABLE EVIDENCE; DOCUMENTATION/EVIDENCE-ONLY COMMIT CREATED AND AUDITED; NO MATHEMATICAL SOURCE MODIFIED; NO D19 MUTATION; NO PROMOTION; STOP.
