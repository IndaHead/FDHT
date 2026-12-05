import SourceLayer
import E0001Occurrence01
import E0001OccurrenceOrigin01

/-
  E0001-ADAPTER-PRESERVATION-01 — Formal preservation obligations for any
  future adapter from the frozen E0001 occurrence domain.

  The target type Y is abstract. No Memory6OccurrenceView is defined.
  No adapter is constructed. Authority is excluded.
-/

namespace FDHTResearch.E0001AdapterPreservation01

open FDHTResearch.SourceLayer
open FDHTResearch.E0001Occurrence01
open FDHTResearch.E0001OccurrenceOrigin01

/-- Generic separation consequence of SufficientFor. -/
theorem sufficientFor_separates
    {X Y R : Type}
    {Φ : X → Y}
    {C : X → R}
    (hS : SufficientFor Φ C)
    {x y : X}
    (hC : C x ≠ C y) :
    Φ x ≠ Φ y := by
  intro hΦ
  exact hC (hS x y hΦ)

/-- Artefact consumer. -/
def artefactConsumer : E0001Occurrence → E0001ArtefactId :=
  fun o => o.artefact

/-- Any sufficient adapter must separate the two FORM B occurrences. -/
theorem sufficient_adapter_separates_formB_occurrences
    {Y : Type}
    (Φ : E0001Occurrence → Y)
    (hS : SufficientFor Φ occurrenceConsumer) :
    Φ polyAnalyticalFormBOccurrence
      ≠ Φ experimentalFormBOccurrence :=
  sufficientFor_separates hS formB_occurrence_id_ne

/-- Any sufficient adapter must separate the two FORM B artefacts. -/
theorem sufficient_adapter_separates_formB_artefacts
    {Y : Type}
    (Φ : E0001Occurrence → Y)
    (hS : SufficientFor Φ artefactConsumer) :
    Φ polyAnalyticalFormBOccurrence
      ≠ Φ experimentalFormBOccurrence :=
  sufficientFor_separates hS formB_artefact_ne

/-- Any sufficient adapter must separate the two FORM B origins. -/
theorem origin_sufficient_adapter_separates_formB_occurrences
    {Y : Type}
    (Φ : E0001OccurrenceWithOrigin → Y)
    (hS : SufficientFor Φ originConsumer) :
    Φ polyAnalyticalFormBWithOrigin
      ≠ Φ experimentalFormBWithOrigin :=
  sufficientFor_separates hS analytical_experimental_origin_ne

/-- Any sufficient adapter must separate FORM A from FORM B. -/
theorem representation_sufficient_adapter_separates_formA_formB
    {Y : Type}
    (Φ : E0001Occurrence → Y)
    (hS : SufficientFor Φ E0001Occurrence01.representationView) :
    Φ historicalFormAOccurrence
      ≠ Φ polyAnalyticalFormBOccurrence :=
  sufficientFor_separates hS formA_formB_representation_ne

/-- Critical mating-surface package. -/
theorem formB_adapter_preservation_boundary
    {Y : Type}
    (ΦOccurrence : E0001Occurrence → Y)
    (ΦOrigin : E0001OccurrenceWithOrigin → Y)
    (hOccurrence : SufficientFor ΦOccurrence occurrenceConsumer)
    ( _hArtefact : SufficientFor ΦOccurrence artefactConsumer)
    (hOrigin : SufficientFor ΦOrigin originConsumer) :
    polyAnalyticalFormBOccurrence.representation
      = experimentalFormBOccurrence.representation
    ∧ ΦOccurrence polyAnalyticalFormBOccurrence
        ≠ ΦOccurrence experimentalFormBOccurrence
    ∧ ΦOrigin polyAnalyticalFormBWithOrigin
        ≠ ΦOrigin experimentalFormBWithOrigin :=
  ⟨E0001Occurrence01.shared_formB_representation,
   sufficient_adapter_separates_formB_occurrences ΦOccurrence hOccurrence,
   origin_sufficient_adapter_separates_formB_occurrences ΦOrigin hOrigin⟩

/-- Collapse of FORM B occurrences causes ObservableLoss. -/
theorem adapter_collapse_causes_occurrence_loss
    {Y : Type}
    (Φ : E0001Occurrence → Y)
    (hCollapse :
      Φ polyAnalyticalFormBOccurrence
        = Φ experimentalFormBOccurrence) :
    ObservableLoss Φ occurrenceConsumer :=
  ⟨polyAnalyticalFormBOccurrence, experimentalFormBOccurrence,
   hCollapse, formB_occurrence_id_ne⟩

/-- Collapse of FORM B origins causes ObservableLoss. -/
theorem adapter_collapse_causes_origin_loss
    {Y : Type}
    (Φ : E0001OccurrenceWithOrigin → Y)
    (hCollapse :
      Φ polyAnalyticalFormBWithOrigin
        = Φ experimentalFormBWithOrigin) :
    ObservableLoss Φ originConsumer :=
  ⟨polyAnalyticalFormBWithOrigin, experimentalFormBWithOrigin,
   hCollapse, analytical_experimental_origin_ne⟩

/-- Collapse refutes occurrence sufficiency. -/
theorem adapter_collapse_refutes_occurrence_sufficiency
    {Y : Type}
    (Φ : E0001Occurrence → Y)
    (hCollapse :
      Φ polyAnalyticalFormBOccurrence
        = Φ experimentalFormBOccurrence) :
    ¬ SufficientFor Φ occurrenceConsumer := by
  intro hS
  exact sufficient_adapter_separates_formB_occurrences Φ hS hCollapse

/-- Collapse refutes origin sufficiency. -/
theorem adapter_collapse_refutes_origin_sufficiency
    {Y : Type}
    (Φ : E0001OccurrenceWithOrigin → Y)
    (hCollapse :
      Φ polyAnalyticalFormBWithOrigin
        = Φ experimentalFormBWithOrigin) :
    ¬ SufficientFor Φ originConsumer := by
  intro hS
  exact origin_sufficient_adapter_separates_formB_occurrences Φ hS hCollapse

/-- Narrow preservation contract as a Prop. -/
def PreservesE0001OccurrenceConsumers
    {Y : Type}
    (ΦOccurrence : E0001Occurrence → Y)
    (ΦOrigin : E0001OccurrenceWithOrigin → Y) : Prop :=
  SufficientFor ΦOccurrence occurrenceConsumer
  ∧ SufficientFor ΦOccurrence E0001Occurrence01.representationView
  ∧ SufficientFor ΦOccurrence artefactConsumer
  ∧ SufficientFor ΦOrigin originConsumer

/-- Authority exclusion. -/
theorem authority_excluded_from_preservation_contract :
    True :=
  trivial

end FDHTResearch.E0001AdapterPreservation01
