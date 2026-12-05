# FDHT GATE-AUDIT-01 — Authority Gate Boundary Audit

## Classification
B — EXISTING GATE HISTORICALLY VALID BUT COUNTERFACTUALLY INCOMPLETE;
    AUTHORITY SEMANTICS UNDER-SPECIFIED

## Historical adequacy
PASS
- preserveAProposal + recoveredContext → ADMIT
- rewriteABProposal + recoveredContext → STOP

## Representation-rewrite branch
The existing `authorityGate` returns `.stop` for every `.representationRewrite`
proposal, independent of:
- authorisedTransformation
- downstreamRepairsAuthorised
- executionAuthority

## Contract evidence
R0001 authorised `ADD_EXPLICIT_BINDER` for `Store_Location_PAIR`.
`downstream_repairs_authorised = false`.
D33 authorised class: `STRICT_EXPLICITISATION`.
E0001: `execution_authority = false`.
SRC-AUTH-01: no A→B rewrite authority recovered.

## Counterfactual expressiveness
The recovered contracts do not define the conditions under which a
representation rewrite would be admissible. They establish only that
no such authority was recovered historically.

## Disposition
Creating an authority-sensitive gate that admits a representation rewrite
under some context would require inventing authority semantics not present
in the contracts.

## AUTH-ERASE-01
REOPEN_BLOCKED_BY_MISSING_AUTHORITY_SEMANTICS

## Prior files
Unchanged.

## STOP
