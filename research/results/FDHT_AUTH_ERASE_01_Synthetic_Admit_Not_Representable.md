# FDHT AUTH-ERASE-01 — Synthetic ADMIT Control Not Representable

## Classification
SYNTHETIC ADMIT CONTROL NOT REPRESENTABLE

## Gate inspection
`authorityGate` admits a proposal only when:

    proposal.transformation = .preserveExisting
    ∧
    proposal.before = proposal.after

For every `representationRewrite` proposal the gate returns `.stop`,
regardless of:

    authorisedTransformation
    downstreamRepairsAuthorised
    executionAuthority

## Consequence
No authority context expressible by the existing model can make

    authorityGate _ rewriteABProposal = .admit

The required synthetic ADMIT control cannot be constructed without
modifying the gate.

## Historical result
Unchanged:

    authorityGate recoveredContext rewriteABProposal = .stop

## STOP
