# FDHT SRC-EXTRACT-01 — Four-Layer Separation Packaging

## Classification
A — BOUNDED FOUR-LAYER SEPARATION PACKAGED; NO NEW MATHEMATICS

## Theorem
`e0001_four_layer_separation`

```lean
theorem e0001_four_layer_separation :
    E0001Source.formA ≠ E0001Source.formB
    ∧
    elaboratedObservation .formA = elaboratedObservation .formB
    ∧
    sourceOrigin .formA ≠ sourceOrigin .formB
    ∧
    authorityGate recoveredContext preserveAProposal = .admit
    ∧
    authorityGate recoveredContext rewriteABProposal = .stop :=
  ⟨forms_raw_ne,
   elaborated_eq,
   origin_ne,
   preserve_formA_admit,
   rewrite_A_to_B_stop⟩
```

## Reused theorems
- `forms_raw_ne`
- `elaborated_eq`
- `origin_ne`
- `preserve_formA_admit`
- `rewrite_A_to_B_stop`

## Interpretation
- STOP means absence of authority for the A→B rewrite.
- STOP does not mean semantic refutation.
- ADMIT is a disposition, not execution.

## Boundaries
- Canonicality: NOT ESTABLISHED
- General source determinism: NOT ESTABLISHED
- D33: NOT ESTABLISHED
- Promotion: NOT AUTHORISED

## Prior files
Unchanged.

## STOP
