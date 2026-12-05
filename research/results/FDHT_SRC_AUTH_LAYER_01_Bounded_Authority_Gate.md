# FDHT SRC-AUTH-LAYER-01 — Bounded E0001 Authority Gate

## Classification
A — BOUNDED AUTHORITY GATE FORMALISED; A→B RECEIVES STOP; PRESERVE RECEIVES ADMIT

## Gate result type
`inductive E0001GateResult | admit | reject | stop`

STOP and REJECT are distinct.
STOP is used because no explicit prohibition was recovered.
The contracts established only that authority for A→B was not recovered.

## Recovered context
Grounded in SRC-AUTH-01:
- authorisedTransformation = preserveExisting
- downstreamRepairsAuthorised = false
- executionAuthority = false

## Results
- preserve FORM A → ADMIT
- FORM A → FORM B → STOP

## Controls
- Provenance does not alter the authority context.
- Elaborated equality does not override the gate.
- Source inequality does not decide the gate.
- Synthetic execution-authority control does not admit the rewrite.
  Labelled SYNTHETIC — NOT HISTORICAL EVIDENCE.

## Authority
Not encoded in provenance.
ADMIT is a disposition, not an execution.

## Prior layers
SourceLayer.lean unchanged.
SourceProvenanceLayer.lean unchanged.

## STOP
