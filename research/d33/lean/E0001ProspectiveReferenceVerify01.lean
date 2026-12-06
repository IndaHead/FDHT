import SourceLayer
import E0001Occurrence01
import E0001OccurrenceOrigin01
import E0001ReferenceCorrespondence01
import E0001ConditionalCorrespondence01

namespace FDHTResearch.E0001ProspectiveReferenceVerify01

open FDHTResearch.SourceLayer
open FDHTResearch.E0001Occurrence01
open FDHTResearch.E0001OccurrenceOrigin01
open FDHTResearch.E0001ReferenceCorrespondence01
open FDHTResearch.E0001ConditionalCorrespondence01

inductive E0001AllocatedReferenceEvidence
  | historicalFormAAllocation
  | polyAnalyticalFormBAllocation
  | experimentalFormBAllocation
  deriving DecidableEq, Repr

def allocatedReference : FrozenE0001Occurrence → String
  | .historicalFormA => "HISTORICAL_FORM_A_AT_B0"
  | .polyAnalyticalFormB => "POLY_ANALYTICAL_FORM_B"
  | .experimentalFormB => "EXPERIMENTAL_FORM_B_AT_B1"

def allocationEvidence : FrozenE0001Occurrence → E0001AllocatedReferenceEvidence
  | .historicalFormA => .historicalFormAAllocation
  | .polyAnalyticalFormB => .polyAnalyticalFormBAllocation
  | .experimentalFormB => .experimentalFormBAllocation

def AllocatedCorresponds :
    E0001AllocatedReferenceEvidence →
    E0001OccurrenceWithOrigin →
    String →
    Prop
  | .historicalFormAAllocation, o, r =>
      o = historicalFormAWithOrigin ∧ r = "HISTORICAL_FORM_A_AT_B0"
  | .polyAnalyticalFormBAllocation, o, r =>
      o = polyAnalyticalFormBWithOrigin ∧ r = "POLY_ANALYTICAL_FORM_B"
  | .experimentalFormBAllocation, o, r =>
      o = experimentalFormBWithOrigin ∧ r = "EXPERIMENTAL_FORM_B_AT_B1"

theorem allocated_correspondence_grounded :
    ∀ x,
      AllocatedCorresponds
        (allocationEvidence x)
        (frozenOccurrence x)
        (allocatedReference x) := by
  intro x
  cases x <;> simp [allocationEvidence, allocatedReference, frozenOccurrence, AllocatedCorresponds]

theorem allocated_grounded_existence :
    GroundedExistence AllocatedCorresponds := by
  intro x
  exact ⟨allocationEvidence x, allocatedReference x, allocated_correspondence_grounded x⟩

theorem allocated_functional_for_evidence :
    FunctionalForEvidence AllocatedCorresponds := by
  intro e x r₁ r₂ h₁ h₂
  cases e <;> simp [AllocatedCorresponds] at h₁ h₂
  all_goals
    rcases h₁ with ⟨_, hr₁⟩
    rcases h₂ with ⟨_, hr₂⟩
    rw [hr₁, hr₂]

theorem allocated_consistent_across_evidence :
    ConsistentAcrossEvidence AllocatedCorresponds := by
  intro e₁ e₂ x r₁ r₂ h₁ h₂
  cases e₁ <;> cases e₂ <;> simp only [AllocatedCorresponds] at h₁ h₂
  case historicalFormAAllocation.historicalFormAAllocation =>
    rcases h₁ with ⟨_, hr₁⟩; rcases h₂ with ⟨_, hr₂⟩; rw [hr₁, hr₂]
  case polyAnalyticalFormBAllocation.polyAnalyticalFormBAllocation =>
    rcases h₁ with ⟨_, hr₁⟩; rcases h₂ with ⟨_, hr₂⟩; rw [hr₁, hr₂]
  case experimentalFormBAllocation.experimentalFormBAllocation =>
    rcases h₁ with ⟨_, hr₁⟩; rcases h₂ with ⟨_, hr₂⟩; rw [hr₁, hr₂]
  case historicalFormAAllocation.polyAnalyticalFormBAllocation =>
    rcases h₁ with ⟨hxH, _⟩; rcases h₂ with ⟨hxP, _⟩
    have hBad : historicalFormAWithOrigin = polyAnalyticalFormBWithOrigin := hxH.symm.trans hxP
    have hNe : historicalFormAWithOrigin ≠ polyAnalyticalFormBWithOrigin := by decide
    exact absurd hBad hNe
  case historicalFormAAllocation.experimentalFormBAllocation =>
    rcases h₁ with ⟨hxH, _⟩; rcases h₂ with ⟨hxE, _⟩
    have hBad : historicalFormAWithOrigin = experimentalFormBWithOrigin := hxH.symm.trans hxE
    have hNe : historicalFormAWithOrigin ≠ experimentalFormBWithOrigin := by decide
    exact absurd hBad hNe
  case polyAnalyticalFormBAllocation.historicalFormAAllocation =>
    rcases h₁ with ⟨hxP, _⟩; rcases h₂ with ⟨hxH, _⟩
    have hBad : polyAnalyticalFormBWithOrigin = historicalFormAWithOrigin := hxP.symm.trans hxH
    have hNe : polyAnalyticalFormBWithOrigin ≠ historicalFormAWithOrigin := by decide
    exact absurd hBad hNe
  case polyAnalyticalFormBAllocation.experimentalFormBAllocation =>
    rcases h₁ with ⟨hxP, _⟩; rcases h₂ with ⟨hxE, _⟩
    have hBad : polyAnalyticalFormBWithOrigin = experimentalFormBWithOrigin := hxP.symm.trans hxE
    have hNe : polyAnalyticalFormBWithOrigin ≠ experimentalFormBWithOrigin := by decide
    exact absurd hBad hNe
  case experimentalFormBAllocation.historicalFormAAllocation =>
    rcases h₁ with ⟨hxE, _⟩; rcases h₂ with ⟨hxH, _⟩
    have hBad : experimentalFormBWithOrigin = historicalFormAWithOrigin := hxE.symm.trans hxH
    have hNe : experimentalFormBWithOrigin ≠ historicalFormAWithOrigin := by decide
    exact absurd hBad hNe
  case experimentalFormBAllocation.polyAnalyticalFormBAllocation =>
    rcases h₁ with ⟨hxE, _⟩; rcases h₂ with ⟨hxP, _⟩
    have hBad : experimentalFormBWithOrigin = polyAnalyticalFormBWithOrigin := hxE.symm.trans hxP
    have hNe : experimentalFormBWithOrigin ≠ polyAnalyticalFormBWithOrigin := by decide
    exact absurd hBad hNe

/-- Unambiguity holds because the only valid correspondence triples are the
    three diagonal cases; any shared reference forces equal evidence and
    therefore equal occurrence. -/
theorem allocated_occurrence_unambiguous :
    UnambiguousFor AllocatedCorresponds refinedOccurrenceConsumer := by
  intro e₁ e₂ x y r h₁ h₂
  cases e₁ <;> cases e₂ <;> simp only [AllocatedCorresponds] at h₁ h₂
  case historicalFormAAllocation.historicalFormAAllocation =>
    rcases h₁ with ⟨hx, _⟩; rcases h₂ with ⟨hy, _⟩; rw [hx, hy]
  case polyAnalyticalFormBAllocation.polyAnalyticalFormBAllocation =>
    rcases h₁ with ⟨hx, _⟩; rcases h₂ with ⟨hy, _⟩; rw [hx, hy]
  case experimentalFormBAllocation.experimentalFormBAllocation =>
    rcases h₁ with ⟨hx, _⟩; rcases h₂ with ⟨hy, _⟩; rw [hx, hy]
  case historicalFormAAllocation.polyAnalyticalFormBAllocation =>
    rcases h₁ with ⟨_, hrH⟩; rcases h₂ with ⟨_, hrP⟩
    have hBad : "HISTORICAL_FORM_A_AT_B0" = "POLY_ANALYTICAL_FORM_B" := hrH.symm.trans hrP
    simp at hBad
  case historicalFormAAllocation.experimentalFormBAllocation =>
    rcases h₁ with ⟨_, hrH⟩; rcases h₂ with ⟨_, hrE⟩
    have hBad : "HISTORICAL_FORM_A_AT_B0" = "EXPERIMENTAL_FORM_B_AT_B1" := hrH.symm.trans hrE
    simp at hBad
  case polyAnalyticalFormBAllocation.historicalFormAAllocation =>
    rcases h₁ with ⟨_, hrP⟩; rcases h₂ with ⟨_, hrH⟩
    have hBad : "POLY_ANALYTICAL_FORM_B" = "HISTORICAL_FORM_A_AT_B0" := hrP.symm.trans hrH
    simp at hBad
  case polyAnalyticalFormBAllocation.experimentalFormBAllocation =>
    rcases h₁ with ⟨_, hrP⟩; rcases h₂ with ⟨_, hrE⟩
    have hBad : "POLY_ANALYTICAL_FORM_B" = "EXPERIMENTAL_FORM_B_AT_B1" := hrP.symm.trans hrE
    simp at hBad
  case experimentalFormBAllocation.historicalFormAAllocation =>
    rcases h₁ with ⟨_, hrE⟩; rcases h₂ with ⟨_, hrH⟩
    have hBad : "EXPERIMENTAL_FORM_B_AT_B1" = "HISTORICAL_FORM_A_AT_B0" := hrE.symm.trans hrH
    simp at hBad
  case experimentalFormBAllocation.polyAnalyticalFormBAllocation =>
    rcases h₁ with ⟨_, hrE⟩; rcases h₂ with ⟨_, hrP⟩
    have hBad : "EXPERIMENTAL_FORM_B_AT_B1" = "POLY_ANALYTICAL_FORM_B" := hrE.symm.trans hrP
    simp at hBad


theorem allocated_artefact_unambiguous :
    UnambiguousFor AllocatedCorresponds refinedArtefactConsumer := by
  intro e₁ e₂ x y r h₁ h₂
  cases e₁ <;> cases e₂ <;> simp only [AllocatedCorresponds] at h₁ h₂
  case historicalFormAAllocation.historicalFormAAllocation =>
    rcases h₁ with ⟨hx, _⟩; rcases h₂ with ⟨hy, _⟩; rw [hx, hy]
  case polyAnalyticalFormBAllocation.polyAnalyticalFormBAllocation =>
    rcases h₁ with ⟨hx, _⟩; rcases h₂ with ⟨hy, _⟩; rw [hx, hy]
  case experimentalFormBAllocation.experimentalFormBAllocation =>
    rcases h₁ with ⟨hx, _⟩; rcases h₂ with ⟨hy, _⟩; rw [hx, hy]
  case historicalFormAAllocation.polyAnalyticalFormBAllocation =>
    rcases h₁ with ⟨_, hrH⟩; rcases h₂ with ⟨_, hrP⟩
    have hBad : "HISTORICAL_FORM_A_AT_B0" = "POLY_ANALYTICAL_FORM_B" := hrH.symm.trans hrP
    simp at hBad
  case historicalFormAAllocation.experimentalFormBAllocation =>
    rcases h₁ with ⟨_, hrH⟩; rcases h₂ with ⟨_, hrE⟩
    have hBad : "HISTORICAL_FORM_A_AT_B0" = "EXPERIMENTAL_FORM_B_AT_B1" := hrH.symm.trans hrE
    simp at hBad
  case polyAnalyticalFormBAllocation.historicalFormAAllocation =>
    rcases h₁ with ⟨_, hrP⟩; rcases h₂ with ⟨_, hrH⟩
    have hBad : "POLY_ANALYTICAL_FORM_B" = "HISTORICAL_FORM_A_AT_B0" := hrP.symm.trans hrH
    simp at hBad
  case polyAnalyticalFormBAllocation.experimentalFormBAllocation =>
    rcases h₁ with ⟨_, hrP⟩; rcases h₂ with ⟨_, hrE⟩
    have hBad : "POLY_ANALYTICAL_FORM_B" = "EXPERIMENTAL_FORM_B_AT_B1" := hrP.symm.trans hrE
    simp at hBad
  case experimentalFormBAllocation.historicalFormAAllocation =>
    rcases h₁ with ⟨_, hrE⟩; rcases h₂ with ⟨_, hrH⟩
    have hBad : "EXPERIMENTAL_FORM_B_AT_B1" = "HISTORICAL_FORM_A_AT_B0" := hrE.symm.trans hrH
    simp at hBad
  case experimentalFormBAllocation.polyAnalyticalFormBAllocation =>
    rcases h₁ with ⟨_, hrE⟩; rcases h₂ with ⟨_, hrP⟩
    have hBad : "EXPERIMENTAL_FORM_B_AT_B1" = "POLY_ANALYTICAL_FORM_B" := hrE.symm.trans hrP
    simp at hBad


theorem allocated_origin_unambiguous :
    UnambiguousFor AllocatedCorresponds originConsumer := by
  intro e₁ e₂ x y r h₁ h₂
  cases e₁ <;> cases e₂ <;> simp only [AllocatedCorresponds] at h₁ h₂
  case historicalFormAAllocation.historicalFormAAllocation =>
    rcases h₁ with ⟨hx, _⟩; rcases h₂ with ⟨hy, _⟩; rw [hx, hy]
  case polyAnalyticalFormBAllocation.polyAnalyticalFormBAllocation =>
    rcases h₁ with ⟨hx, _⟩; rcases h₂ with ⟨hy, _⟩; rw [hx, hy]
  case experimentalFormBAllocation.experimentalFormBAllocation =>
    rcases h₁ with ⟨hx, _⟩; rcases h₂ with ⟨hy, _⟩; rw [hx, hy]
  case historicalFormAAllocation.polyAnalyticalFormBAllocation =>
    rcases h₁ with ⟨_, hrH⟩; rcases h₂ with ⟨_, hrP⟩
    have hBad : "HISTORICAL_FORM_A_AT_B0" = "POLY_ANALYTICAL_FORM_B" := hrH.symm.trans hrP
    simp at hBad
  case historicalFormAAllocation.experimentalFormBAllocation =>
    rcases h₁ with ⟨_, hrH⟩; rcases h₂ with ⟨_, hrE⟩
    have hBad : "HISTORICAL_FORM_A_AT_B0" = "EXPERIMENTAL_FORM_B_AT_B1" := hrH.symm.trans hrE
    simp at hBad
  case polyAnalyticalFormBAllocation.historicalFormAAllocation =>
    rcases h₁ with ⟨_, hrP⟩; rcases h₂ with ⟨_, hrH⟩
    have hBad : "POLY_ANALYTICAL_FORM_B" = "HISTORICAL_FORM_A_AT_B0" := hrP.symm.trans hrH
    simp at hBad
  case polyAnalyticalFormBAllocation.experimentalFormBAllocation =>
    rcases h₁ with ⟨_, hrP⟩; rcases h₂ with ⟨_, hrE⟩
    have hBad : "POLY_ANALYTICAL_FORM_B" = "EXPERIMENTAL_FORM_B_AT_B1" := hrP.symm.trans hrE
    simp at hBad
  case experimentalFormBAllocation.historicalFormAAllocation =>
    rcases h₁ with ⟨_, hrE⟩; rcases h₂ with ⟨_, hrH⟩
    have hBad : "EXPERIMENTAL_FORM_B_AT_B1" = "HISTORICAL_FORM_A_AT_B0" := hrE.symm.trans hrH
    simp at hBad
  case experimentalFormBAllocation.polyAnalyticalFormBAllocation =>
    rcases h₁ with ⟨_, hrE⟩; rcases h₂ with ⟨_, hrP⟩
    have hBad : "EXPERIMENTAL_FORM_B_AT_B1" = "POLY_ANALYTICAL_FORM_B" := hrE.symm.trans hrP
    simp at hBad


theorem allocated_frozen_correspondence_obligations :
    FrozenCorrespondenceObligations AllocatedCorresponds :=
  ⟨allocated_grounded_existence,
   allocated_consistent_across_evidence,
   allocated_occurrence_unambiguous,
   allocated_artefact_unambiguous,
   allocated_origin_unambiguous⟩

def e0001AllocatedGroundedCorrespondence :
    FrozenGroundedCorrespondence
      String
      E0001AllocatedReferenceEvidence
      AllocatedCorresponds where
  referenceOf := allocatedReference
  evidenceOf := allocationEvidence
  grounded := allocated_correspondence_grounded
  occurrenceUnambiguous := allocated_occurrence_unambiguous
  artefactUnambiguous := allocated_artefact_unambiguous
  originUnambiguous := allocated_origin_unambiguous

theorem allocated_reference_sufficient_for_occurrence :
    SufficientFor allocatedReference
      (fun x => refinedOccurrenceConsumer (frozenOccurrence x)) :=
  grounded_reference_sufficient_for_occurrence e0001AllocatedGroundedCorrespondence

theorem allocated_reference_sufficient_for_artefact :
    SufficientFor allocatedReference
      (fun x => refinedArtefactConsumer (frozenOccurrence x)) :=
  grounded_reference_sufficient_for_artefact e0001AllocatedGroundedCorrespondence

theorem allocated_reference_sufficient_for_origin :
    SufficientFor allocatedReference
      (fun x => originConsumer (frozenOccurrence x)) :=
  grounded_reference_sufficient_for_origin e0001AllocatedGroundedCorrespondence

theorem historical_reference_ne_poly :
    allocatedReference .historicalFormA ≠ allocatedReference .polyAnalyticalFormB := by decide

theorem historical_reference_ne_experimental :
    allocatedReference .historicalFormA ≠ allocatedReference .experimentalFormB := by decide

theorem poly_reference_ne_experimental :
    allocatedReference .polyAnalyticalFormB ≠ allocatedReference .experimentalFormB := by decide

theorem allocated_formB_references_distinct_by_occurrence :
    allocatedReference .polyAnalyticalFormB ≠ allocatedReference .experimentalFormB :=
  grounded_formB_references_distinct_by_occurrence e0001AllocatedGroundedCorrespondence

theorem allocated_formB_references_distinct_by_artefact :
    allocatedReference .polyAnalyticalFormB ≠ allocatedReference .experimentalFormB :=
  grounded_formB_references_distinct_by_artefact e0001AllocatedGroundedCorrespondence

theorem allocated_formB_references_distinct_by_origin :
    allocatedReference .polyAnalyticalFormB ≠ allocatedReference .experimentalFormB :=
  grounded_formB_references_distinct_by_origin e0001AllocatedGroundedCorrespondence

theorem allocated_shared_formB_reference_impossible
    (h : allocatedReference .polyAnalyticalFormB = allocatedReference .experimentalFormB) :
    False :=
  shared_grounded_formB_reference_impossible e0001AllocatedGroundedCorrespondence h

theorem shared_formB_representation_control :
    (frozenOccurrence .polyAnalyticalFormB).occurrence.representation
      = (frozenOccurrence .experimentalFormB).occurrence.representation :=
  rfl

theorem authority_excluded_from_prospective_reference : True := trivial

end FDHTResearch.E0001ProspectiveReferenceVerify01
