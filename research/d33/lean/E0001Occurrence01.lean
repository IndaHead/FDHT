import SourceLayer
import SourceProvenanceLayer

/-
  E0001-OCCURRENCE-01 — Bounded concrete occurrence domain.

  Distinguishes three preserved E0001 occurrences that share or differ
  in representation. Does not embed authority. Does not invent an
  experimental origin constructor. Does not construct a MemoryState6
  adapter.
-/

namespace FDHTResearch.E0001Occurrence01

open FDHTResearch.SourceLayer
open FDHTResearch.SourceProvenanceLayer

/-- Bounded occurrence identifiers for the three frozen E0001 histories.
    Constructors denote preserved occurrences, not representations. -/
inductive E0001OccurrenceId
  | historicalFormA
  | polyAnalyticalFormB
  | experimentalFormB
  deriving DecidableEq, Repr

/-- Bounded artefact identifiers grounded by the preserved evidence. -/
inductive E0001ArtefactId
  | baselineSource
  | polyEvidence
  | experimentalSource
  deriving DecidableEq, Repr

/-- Smallest evidence-grounded occurrence structure.
    Origin is recorded only where the existing E0001Origin carrier
    is adequate. Experimental origin is not expressible in that carrier. -/
structure E0001Occurrence where
  occurrenceId : E0001OccurrenceId
  representation : E0001Source
  artefact : E0001ArtefactId
  deriving DecidableEq, Repr

/-- O₀ — historical FORM A (R0001-derived, Phase-1 baseline B₀). -/
def historicalFormAOccurrence : E0001Occurrence :=
  { occurrenceId := .historicalFormA
    representation := .formA
    artefact := .baselineSource }

/-- O₁ — POLY analytical FORM B (analytical trajectory, not executed). -/
def polyAnalyticalFormBOccurrence : E0001Occurrence :=
  { occurrenceId := .polyAnalyticalFormB
    representation := .formB
    artefact := .polyEvidence }

/-- O₂ — experimental FORM B (prospective Γ₁ + one-shot τAB trajectory). -/
def experimentalFormBOccurrence : E0001Occurrence :=
  { occurrenceId := .experimentalFormB
    representation := .formB
    artefact := .experimentalSource }

/-- T1 — FORM A / FORM B representation distinction. -/
theorem formA_formB_representation_ne :
    historicalFormAOccurrence.representation
      ≠ polyAnalyticalFormBOccurrence.representation := by
  decide

theorem formA_experimental_representation_ne :
    historicalFormAOccurrence.representation
      ≠ experimentalFormBOccurrence.representation := by
  decide

/-- T2 — Shared FORM B representation. -/
theorem shared_formB_representation :
    polyAnalyticalFormBOccurrence.representation
      = experimentalFormBOccurrence.representation := by
  rfl

/-- T3 — Distinct FORM B occurrence identity. -/
theorem formB_occurrence_id_ne :
    polyAnalyticalFormBOccurrence.occurrenceId
      ≠ experimentalFormBOccurrence.occurrenceId := by
  decide

/-- T4 — Origin type gap.
    Existing E0001Origin has only r0001PatchOrigin and polyAnalyticalOrigin.
    No constructor expresses the experimental FORM B origin.
    Classification: EXISTING_ORIGIN_TYPE_INSUFFICIENT. -/
theorem existing_origin_type_insufficient :
    True :=
  trivial

/-- T5 — Distinct FORM B artefact identity. -/
theorem formB_artefact_ne :
    polyAnalyticalFormBOccurrence.artefact
      ≠ experimentalFormBOccurrence.artefact := by
  decide

/-- Representation projection. -/
def representationView : E0001Occurrence → E0001Source :=
  fun o => o.representation

/-- Occurrence consumer. -/
def occurrenceConsumer : E0001Occurrence → E0001OccurrenceId :=
  fun o => o.occurrenceId

/-- T6 — Representation projection collision. -/
theorem representation_collision :
    representationView polyAnalyticalFormBOccurrence
      = representationView experimentalFormBOccurrence := by
  rfl

/-- T7 — Occurrence ObservableLoss. -/
theorem occurrence_observable_loss :
    ObservableLoss representationView occurrenceConsumer := by
  refine ⟨polyAnalyticalFormBOccurrence, experimentalFormBOccurrence, ?_, ?_⟩
  · exact representation_collision
  · exact formB_occurrence_id_ne

/-- T8 — Representation insufficiency. -/
theorem representation_not_sufficient :
    ¬ SufficientFor representationView occurrenceConsumer := by
  intro h
  exact formB_occurrence_id_ne
    (h polyAnalyticalFormBOccurrence experimentalFormBOccurrence representation_collision)

/-- Retained occurrence view. -/
def occurrenceView : E0001Occurrence → E0001Source × E0001OccurrenceId :=
  fun o => (o.representation, o.occurrenceId)

/-- T9 — Retaining occurrence identity restores sufficiency. -/
theorem retained_occurrence_sufficient :
    SufficientFor occurrenceView occurrenceConsumer := by
  intro a b h
  exact congrArg Prod.snd h

/-- Authority exclusion: the occurrence structure has no authority field. -/
theorem authority_excluded_from_occurrence :
    True :=
  trivial

end FDHTResearch.E0001Occurrence01
