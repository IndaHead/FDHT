import SourceLayer

/-
  SRC-PROV-LAYER-01 — Bounded E0001 provenance layer

  Research-local formalisation over the existing E0001Source carrier.
  Reuses SufficientFor and ObservableLoss from SourceLayer.lean.
  Records only the recovered origin distinction.
  Does not encode authority, admissibility, or canonicality.
-/

namespace FDHTResearch.SourceProvenanceLayer

open FDHTResearch.SourceLayer

/-- Bounded origin class.
    Neutral names. Does not encode current authority. -/
inductive E0001Origin
  | r0001PatchOrigin
  | polyAnalyticalOrigin
  deriving DecidableEq, Repr

/-- Provenance consumer: recovered bounded origin class.
    Finite model of repository evidence. Not a general extractor. -/
def sourceOrigin : E0001Source → E0001Origin
  | .formA => .r0001PatchOrigin
  | .formB => .polyAnalyticalOrigin

theorem origin_ne :
    sourceOrigin .formA ≠ sourceOrigin .formB := by
  decide

/-- Provenance ObservableLoss under the elaborated observation. -/
theorem provenance_observable_loss :
    ObservableLoss elaboratedObservation sourceOrigin := by
  refine ⟨.formA, .formB, ?_, ?_⟩
  · exact elaborated_eq
  · exact origin_ne

theorem not_sufficient_for_origin :
    ¬ SufficientFor elaboratedObservation sourceOrigin := by
  intro h
  exact origin_ne (h .formA .formB elaborated_eq)

/-- Refined observation: elaboration plus origin. -/
def elaboratedWithOrigin :
    E0001Source → E0001Elaborated × E0001Origin :=
  fun s => (elaboratedObservation s, sourceOrigin s)

theorem refined_origin_ne :
    elaboratedWithOrigin .formA ≠ elaboratedWithOrigin .formB := by
  intro h
  exact origin_ne (congrArg Prod.snd h)

theorem refined_origin_sufficient :
    SufficientFor elaboratedWithOrigin sourceOrigin := by
  intro a b h
  exact congrArg Prod.snd h

/-- Erasure of origin recovers the coarser elaborated observation. -/
def eraseOrigin :
    E0001Elaborated × E0001Origin → E0001Elaborated :=
  Prod.fst

theorem erasure_recovers_elaborated :
    eraseOrigin ∘ elaboratedWithOrigin = elaboratedObservation := by
  funext s
  rfl

/-- Control: adding origin does not make the elaborated observation
    sufficient for the spelling consumer.
    The refined observation distinguishes the forms, so the coarser
    elaborated observation remains the one that collapses spelling. -/
theorem elaborated_still_insufficient_for_spelling :
    ¬ SufficientFor elaboratedObservation sourceSpelling :=
  not_sufficient_for_spelling

theorem elaborated_still_insufficient_for_bytes :
    ¬ SufficientFor elaboratedObservation sourceBytes :=
  not_sufficient_for_bytes

end FDHTResearch.SourceProvenanceLayer
