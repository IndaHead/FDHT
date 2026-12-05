# FDHT AUTH-POS-01 — Positive Authority Witness Extraction

## Classification
A — BOUNDED R0001 POSITIVE AUTHORITY EXTRACTED;
    REWRITE SEMANTICS REMAIN OPEN

## Historical positive witness
R0001:
- operation = ADD_EXPLICIT_BINDER
- target = Store_Location_PAIR
- r0001_execution_authorised = true
- downstream_repairs_authorised = false

## Smallest justified relation
AuthorisedR0001(e, op, tgt) holds exactly when:
- e.operationAuthorised = true
- op = addExplicitBinder
- tgt = storeLocationPair

## Delegation boundary
DelegatesDownstream(r0001Evidence, downstreamRepair) is false.
Operation authority and downstream authority are distinct for this witness.

## Non-transfer
The positive R0001 witness does not establish authority for any other operation.
In particular it does not establish representation-rewrite authority.

## AUTH-ERASE implication
R0001 authorises a different proposal from the E0001 A→B rewrite proposal.
It therefore does not supply the same-proposal authority contrast required to reopen AUTH-ERASE-01.

## Prior layers
Unchanged.
