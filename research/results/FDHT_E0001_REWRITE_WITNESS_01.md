# FDHT E0001-REWRITE-WITNESS-01

## Classification
A — MISSING E0001 REWRITE-WITNESS TYPE FORMALISED;
    CURRENT WITNESS NOT INHABITED

## What was formalised
The type of a same-proposal authority contrast for the A→B rewrite:

- unauthorisedEvidence
- authorisedEvidence
- proof of non-authority for the first
- proof of authority for the second
- fixed proposal τAB = rewriteAB

## What was not formalised
- No inhabitant of the witness.
- No positive representation-rewrite authority.
- No use of the existing gate as the authority relation.
- No transfer of R0001 authority.

## Generic consequences
- authorityEvidence_ne: the two evidence values cannot be equal.
- same_proposal_contrast: the witness supplies a same-proposal authority contrast.

## Current status
Witness type compiles.
Generic consequences compile.
Current E0001 witness is not inhabited.

## AUTH-ERASE-01
Remains blocked. Reopening requires an inhabitant of the witness for a contract-grounded relation over the rewrite proposal.

## Prior layers
Unchanged.
