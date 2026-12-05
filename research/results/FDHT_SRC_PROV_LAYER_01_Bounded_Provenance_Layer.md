# FDHT SRC-PROV-LAYER-01 — Bounded E0001 Provenance Layer

## Classification
B — PROVENANCE COLLISION FORMALISED; REFINED OBSERVATION RESTORES BOUNDED SUFFICIENCY

## Carrier
`inductive E0001Origin | r0001PatchOrigin | polyAnalyticalOrigin`

Neutral names. Does not encode current authority.

## Consumer
`sourceOrigin : E0001Source → E0001Origin`

Finite model of the SRC-PROV-01 repository evidence:
- formA → r0001PatchOrigin (R0001 patch, commit 8e03f128…)
- formB → polyAnalyticalOrigin (POLY probe, commit 91ff994…)

## Theorems
- `origin_ne`
- `provenance_observable_loss`
- `not_sufficient_for_origin`
- `refined_origin_ne`
- `refined_origin_sufficient`
- `erasure_recovers_elaborated`

## Controls
Elaborated observation remains insufficient for spelling and bytes
after the origin mapping is added. Origin does not collapse with
source identity.

## Authority
Not encoded.
SRC-AUTH-01 remains external evidence only.

## SourceLayer.lean
Unchanged.

## STOP
