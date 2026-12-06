import SourceLayer
import E0001Occurrence01
import E0001OccurrenceOrigin01
import E0001ReferenceCorrespondence01
import E0001AdapterPreservation01

/-
  E0001-CONDITIONAL-CORRESPONDENCE-01 — Conditional obligations for
  grounded reference correspondence over the frozen three-occurrence domain.

  All carriers and the Corresponds relation remain abstract.
  No concrete references or evidence are invented.
  The grounded package is uninhabited in this probe.
  Authority excluded.
-/

namespace FDHTResearch.E0001ConditionalCorrespondence01

open FDHTResearch.SourceLayer
open FDHTResearch.E0001Occurrence01
open FDHTResearch.E0001OccurrenceOrigin01
open FDHTResearch.E0001ReferenceCorrespondence01

/-- Finite carrier containing exactly the three evidenced refined occurrences. -/
inductive FrozenE0001Occurrence
  | historicalFormA
  | polyAnalyticalFormB
  | experimentalFormB
  deriving DecidableEq, Repr

/-- Mapping from the frozen carrier to the refined occurrence domain. -/
def frozenOccurrence : FrozenE0001Occurrence → E0001OccurrenceWithOrigin
  | .historicalFormA => historicalFormAWithOrigin
  | .polyAnalyticalFormB => polyAnalyticalFormBWithOrigin
  | .experimentalFormB => experimentalFormBWithOrigin

/-- Bounded totality: every frozen occurrence has at least one
    evidence-grounded reference. Not global totality. -/
def GroundedExistence
    {Ref ReferenceEvidence : Type}
    (Corresponds :
      ReferenceEvidence
      → E0001OccurrenceWithOrigin
      → Ref
      → Prop) : Prop :=
  ∀ x : FrozenE0001Occurrence,
    ∃ e r,
      Corresponds e (frozenOccurrence x) r

/-- Evidence-scoped functionality: fixed evidence for a fixed occurrence
    yields one reference. -/
def FunctionalForEvidence
    {Ref ReferenceEvidence : Type}
    (Corresponds :
      ReferenceEvidence
      → E0001OccurrenceWithOrigin
      → Ref
      → Prop) : Prop :=
  ∀ e x r₁ r₂,
    Corresponds e x r₁ →
    Corresponds e x r₂ →
    r₁ = r₂

/-- Cross-evidence consistency: any valid evidence for the same occurrence
    yields the same reference. Stronger than FunctionalForEvidence. -/
def ConsistentAcrossEvidence
    {Ref ReferenceEvidence : Type}
    (Corresponds :
      ReferenceEvidence
      → E0001OccurrenceWithOrigin
      → Ref
      → Prop) : Prop :=
  ∀ e₁ e₂ x r₁ r₂,
    Corresponds e₁ x r₁ →
    Corresponds e₂ x r₂ →
    r₁ = r₂

/-- Full frozen correspondence obligations.
    Representation-relative unambiguity is not a substitute for the three
    stronger consumers. -/
def FrozenCorrespondenceObligations
    {Ref ReferenceEvidence : Type}
    (Corresponds :
      ReferenceEvidence
      → E0001OccurrenceWithOrigin
      → Ref
      → Prop) : Prop :=
  GroundedExistence Corresponds
  ∧ ConsistentAcrossEvidence Corresponds
  ∧ UnambiguousFor Corresponds refinedOccurrenceConsumer
  ∧ UnambiguousFor Corresponds refinedArtefactConsumer
  ∧ UnambiguousFor Corresponds originConsumer

/-- Constructive grounded package. Conditional. Uninhabited in this probe. -/
structure FrozenGroundedCorrespondence
    (Ref ReferenceEvidence : Type)
    (Corresponds :
      ReferenceEvidence
      → E0001OccurrenceWithOrigin
      → Ref
      → Prop) where
  referenceOf : FrozenE0001Occurrence → Ref
  evidenceOf : FrozenE0001Occurrence → ReferenceEvidence
  grounded :
    ∀ x,
      Corresponds
        (evidenceOf x)
        (frozenOccurrence x)
        (referenceOf x)
  occurrenceUnambiguous :
    UnambiguousFor Corresponds refinedOccurrenceConsumer
  artefactUnambiguous :
    UnambiguousFor Corresponds refinedArtefactConsumer
  originUnambiguous :
    UnambiguousFor Corresponds originConsumer

/-- Occurrence sufficiency from a grounded package. -/
theorem grounded_reference_sufficient_for_occurrence
    {Ref ReferenceEvidence : Type}
    {Corresponds :
      ReferenceEvidence
      → E0001OccurrenceWithOrigin
      → Ref
      → Prop}
    (g : FrozenGroundedCorrespondence Ref ReferenceEvidence Corresponds) :
    SufficientFor
      g.referenceOf
      (fun x => refinedOccurrenceConsumer (frozenOccurrence x)) := by
  intro x y h
  exact g.occurrenceUnambiguous
    (g.evidenceOf x) (g.evidenceOf y)
    (frozenOccurrence x) (frozenOccurrence y)
    (g.referenceOf x)
    (g.grounded x)
    (by rw [h]; exact g.grounded y)

/-- Artefact sufficiency from a grounded package. -/
theorem grounded_reference_sufficient_for_artefact
    {Ref ReferenceEvidence : Type}
    {Corresponds :
      ReferenceEvidence
      → E0001OccurrenceWithOrigin
      → Ref
      → Prop}
    (g : FrozenGroundedCorrespondence Ref ReferenceEvidence Corresponds) :
    SufficientFor
      g.referenceOf
      (fun x => refinedArtefactConsumer (frozenOccurrence x)) := by
  intro x y h
  exact g.artefactUnambiguous
    (g.evidenceOf x) (g.evidenceOf y)
    (frozenOccurrence x) (frozenOccurrence y)
    (g.referenceOf x)
    (g.grounded x)
    (by rw [h]; exact g.grounded y)

/-- Origin sufficiency from a grounded package. -/
theorem grounded_reference_sufficient_for_origin
    {Ref ReferenceEvidence : Type}
    {Corresponds :
      ReferenceEvidence
      → E0001OccurrenceWithOrigin
      → Ref
      → Prop}
    (g : FrozenGroundedCorrespondence Ref ReferenceEvidence Corresponds) :
    SufficientFor
      g.referenceOf
      (fun x => originConsumer (frozenOccurrence x)) := by
  intro x y h
  exact g.originUnambiguous
    (g.evidenceOf x) (g.evidenceOf y)
    (frozenOccurrence x) (frozenOccurrence y)
    (g.referenceOf x)
    (g.grounded x)
    (by rw [h]; exact g.grounded y)

/-- FORM B reference separation by occurrence identity. -/
theorem grounded_formB_references_distinct_by_occurrence
    {Ref ReferenceEvidence : Type}
    {Corresponds :
      ReferenceEvidence
      → E0001OccurrenceWithOrigin
      → Ref
      → Prop}
    (g : FrozenGroundedCorrespondence Ref ReferenceEvidence Corresponds) :
    g.referenceOf .polyAnalyticalFormB
      ≠ g.referenceOf .experimentalFormB := by
  intro h
  have hCons := grounded_reference_sufficient_for_occurrence g
    .polyAnalyticalFormB .experimentalFormB h
  exact formB_occurrence_id_ne hCons

/-- FORM B reference separation by artefact identity. -/
theorem grounded_formB_references_distinct_by_artefact
    {Ref ReferenceEvidence : Type}
    {Corresponds :
      ReferenceEvidence
      → E0001OccurrenceWithOrigin
      → Ref
      → Prop}
    (g : FrozenGroundedCorrespondence Ref ReferenceEvidence Corresponds) :
    g.referenceOf .polyAnalyticalFormB
      ≠ g.referenceOf .experimentalFormB := by
  intro h
  have hCons := grounded_reference_sufficient_for_artefact g
    .polyAnalyticalFormB .experimentalFormB h
  exact formB_artefact_ne hCons

/-- FORM B reference separation by origin identity. -/
theorem grounded_formB_references_distinct_by_origin
    {Ref ReferenceEvidence : Type}
    {Corresponds :
      ReferenceEvidence
      → E0001OccurrenceWithOrigin
      → Ref
      → Prop}
    (g : FrozenGroundedCorrespondence Ref ReferenceEvidence Corresponds) :
    g.referenceOf .polyAnalyticalFormB
      ≠ g.referenceOf .experimentalFormB := by
  intro h
  have hCons := grounded_reference_sufficient_for_origin g
    .polyAnalyticalFormB .experimentalFormB h
  exact analytical_experimental_origin_ne hCons

/-- Shared FORM B representation control. -/
theorem shared_formB_representation_control :
    (frozenOccurrence .polyAnalyticalFormB).occurrence.representation
      = (frozenOccurrence .experimentalFormB).occurrence.representation :=
  rfl

/-- Shared grounded reference for the two FORM B occurrences is impossible. -/
theorem shared_grounded_formB_reference_impossible
    {Ref ReferenceEvidence : Type}
    {Corresponds :
      ReferenceEvidence
      → E0001OccurrenceWithOrigin
      → Ref
      → Prop}
    (g : FrozenGroundedCorrespondence Ref ReferenceEvidence Corresponds)
    (h :
      g.referenceOf .polyAnalyticalFormB
        = g.referenceOf .experimentalFormB) :
    False :=
  grounded_formB_references_distinct_by_origin g h

/-- Authority firewall. -/
theorem authority_excluded_from_conditional_correspondence :
    True :=
  trivial

end FDHTResearch.E0001ConditionalCorrespondence01
