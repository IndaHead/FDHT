# FDHT SRC-LAYER-01 — Bounded E0001 Source Layer

## Classification
B — BOUNDED SOURCE COLLISION FORMALISED; GENERIC SOURCE LAYER NOT JUSTIFIED

## Source carrier
`inductive E0001Source | formA | formB`

Research-local. Two-element domain.

## Consumers
- `sourceSpelling` : distinguishes `Type w` from `Sort (w + 1)`
- `sourceBytes` : UTF-8 of the spelling

## Elaborated observation
`elaboratedObservation` maps both forms to the same finite constructor.
This records the externally verified compiler fact that both elaborate
to the same relevant sort structure under Lean 4.35.0.
It is not a replacement elaborator.

## Theorems
- `forms_raw_ne`
- `spelling_ne`
- `bytes_ne`
- `elaborated_eq`
- `spelling_observable_loss`
- `bytes_observable_loss`
- `not_sufficient_for_spelling`
- `not_sufficient_for_bytes`
- `refined_spelling_sufficient`
- `refined_bytes_sufficient`

## Compiler-evidence boundary
`elaborated_eq := rfl` records the verified equality.
It does not prove the elaborator's internal behaviour.

## What is not formalised
- Provenance
- Authority
- Canonicality
- Probability

## Permanent source
Unchanged.

## STOP
