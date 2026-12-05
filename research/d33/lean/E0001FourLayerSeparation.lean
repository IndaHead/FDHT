/-
  SRC-EXTRACT-01 — Conjunctive packaging of the verified E0001
  four-layer separation.

  No new mathematics. Reuses existing theorems.
  Does not establish canonicality or general source determinism.
-/

namespace FDHTResearch.E0001FourLayerSeparation

open FDHTResearch.SourceLayer
open FDHTResearch.SourceProvenanceLayer
open FDHTResearch.SourceAuthorityLayer

/-- Bounded four-layer separation for the frozen E0001 domain.

    DISTINCT SOURCE
    + SAME ELABORATION
    + DISTINCT PROVENANCE
    + PRESERVATION ADMITTED
    + UNAUTHORISED REWRITE STOPPED.

    STOP means absence of authority for the A→B rewrite.
    It does not mean semantic refutation.
    ADMIT is a disposition, not execution.
-/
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

end FDHTResearch.E0001FourLayerSeparation
