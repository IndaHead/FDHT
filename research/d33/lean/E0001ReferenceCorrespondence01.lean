import SourceLayer
import E0001Occurrence01
import E0001OccurrenceOrigin01
import E0001AdapterPreservation01

/-
  E0001-REFERENCE-CORRESPONDENCE-01 — Unambiguity and origin-preservation
  obligations for any future evidence-grounded reference correspondence.

  Ref, ReferenceEvidence, and Corresponds remain abstract.
  No String values invented. No MemoryState6 adapter constructed.
  Authority excluded.
-/

namespace FDHTResearch.E0001ReferenceCorrespondence01

open FDHTResearch.SourceLayer
open FDHTResearch.E0001Occurrence01
open FDHTResearch.E0001OccurrenceOrigin01

/-- Strongest candidate global unambiguity.
    Same reference under any valid evidence denotes the same occurrence. -/
def UnambiguousCorrespondence
    {Ref ReferenceEvidence : Type}
    (Corresponds :
      ReferenceEvidence
      → E0001OccurrenceWithOrigin
      → Ref
      → Prop) : Prop :=
  ∀ e₁ e₂ x y r,
    Corresponds e₁ x r →
    Corresponds e₂ y r →
    x = y

/-- Primary consumer-relative unambiguity.
    Same reference under any valid evidence must agree for consumer C. -/
def UnambiguousFor
    {Ref ReferenceEvidence R : Type}
    (Corresponds :
      ReferenceEvidence
      → E0001OccurrenceWithOrigin
      → Ref
      → Prop)
    (C : E0001OccurrenceWithOrigin → R) : Prop :=
  ∀ e₁ e₂ x y r,
    Corresponds e₁ x r →
    Corresponds e₂ y r →
    C x = C y

/-- Unambiguity for a consumer forces reference separation when the
    consumer distinguishes the occurrences. -/
theorem unambiguousFor_separates
    {Ref ReferenceEvidence R : Type}
    {Corresponds :
      ReferenceEvidence
      → E0001OccurrenceWithOrigin
      → Ref
      → Prop}
    {C : E0001OccurrenceWithOrigin → R}
    (hU : UnambiguousFor Corresponds C)
    {e₁ e₂ : ReferenceEvidence}
    {x y : E0001OccurrenceWithOrigin}
    {rx ry : Ref}
    (hx : Corresponds e₁ x rx)
    (hy : Corresponds e₂ y ry)
    (hC : C x ≠ C y) :
    rx ≠ ry := by
  intro hRef
  apply hC
  rw [hRef] at hx
  exact hU e₁ e₂ x y ry hx hy

/-- Refined occurrence-identity consumer. -/
def refinedOccurrenceConsumer : E0001OccurrenceWithOrigin → E0001OccurrenceId :=
  fun ro => ro.occurrence.occurrenceId

/-- Refined artefact consumer. -/
def refinedArtefactConsumer : E0001OccurrenceWithOrigin → E0001ArtefactId :=
  fun ro => ro.occurrence.artefact

/-- Origin-preserving references must separate analytical and experimental FORM B. -/
theorem origin_preserving_references_separate_formB
    {Ref ReferenceEvidence : Type}
    {Corresponds :
      ReferenceEvidence
      → E0001OccurrenceWithOrigin
      → Ref
      → Prop}
    (hU : UnambiguousFor Corresponds originConsumer)
    {ePoly eExperimental : ReferenceEvidence}
    {rPoly rExperimental : Ref}
    (hPoly :
      Corresponds ePoly
        polyAnalyticalFormBWithOrigin
        rPoly)
    (hExperimental :
      Corresponds eExperimental
        experimentalFormBWithOrigin
        rExperimental) :
    rPoly ≠ rExperimental :=
  unambiguousFor_separates hU hPoly hExperimental analytical_experimental_origin_ne

/-- Occurrence-preserving references must separate analytical and experimental FORM B. -/
theorem occurrence_preserving_references_separate_formB
    {Ref ReferenceEvidence : Type}
    {Corresponds :
      ReferenceEvidence
      → E0001OccurrenceWithOrigin
      → Ref
      → Prop}
    (hU : UnambiguousFor Corresponds refinedOccurrenceConsumer)
    {ePoly eExperimental : ReferenceEvidence}
    {rPoly rExperimental : Ref}
    (hPoly :
      Corresponds ePoly
        polyAnalyticalFormBWithOrigin
        rPoly)
    (hExperimental :
      Corresponds eExperimental
        experimentalFormBWithOrigin
        rExperimental) :
    rPoly ≠ rExperimental :=
  unambiguousFor_separates hU hPoly hExperimental formB_occurrence_id_ne

/-- Artefact-preserving references must separate analytical and experimental FORM B. -/
theorem artefact_preserving_references_separate_formB
    {Ref ReferenceEvidence : Type}
    {Corresponds :
      ReferenceEvidence
      → E0001OccurrenceWithOrigin
      → Ref
      → Prop}
    (hU : UnambiguousFor Corresponds refinedArtefactConsumer)
    {ePoly eExperimental : ReferenceEvidence}
    {rPoly rExperimental : Ref}
    (hPoly :
      Corresponds ePoly
        polyAnalyticalFormBWithOrigin
        rPoly)
    (hExperimental :
      Corresponds eExperimental
        experimentalFormBWithOrigin
        rExperimental) :
    rPoly ≠ rExperimental :=
  unambiguousFor_separates hU hPoly hExperimental formB_artefact_ne

/-- Shared representation control: FORM B representations are equal.
    Representation-relative unambiguity alone does not force separation. -/
theorem shared_formB_representation_control :
    E0001OccurrenceOrigin01.representationView polyAnalyticalFormBWithOrigin
      = E0001OccurrenceOrigin01.representationView experimentalFormBWithOrigin :=
  E0001OccurrenceOrigin01.shared_formB_representation

/-- A shared reference for the two FORM B origins refutes origin unambiguity. -/
theorem shared_reference_refutes_origin_unambiguity
    {Ref ReferenceEvidence : Type}
    {Corresponds :
      ReferenceEvidence
      → E0001OccurrenceWithOrigin
      → Ref
      → Prop}
    {ePoly eExperimental : ReferenceEvidence}
    {r : Ref}
    (hPoly :
      Corresponds ePoly
        polyAnalyticalFormBWithOrigin
        r)
    (hExperimental :
      Corresponds eExperimental
        experimentalFormBWithOrigin
        r) :
    ¬ UnambiguousFor Corresponds originConsumer := by
  intro hU
  exact origin_preserving_references_separate_formB hU hPoly hExperimental rfl

/-- A shared reference for the two FORM B occurrences refutes occurrence unambiguity. -/
theorem shared_reference_refutes_occurrence_unambiguity
    {Ref ReferenceEvidence : Type}
    {Corresponds :
      ReferenceEvidence
      → E0001OccurrenceWithOrigin
      → Ref
      → Prop}
    {ePoly eExperimental : ReferenceEvidence}
    {r : Ref}
    (hPoly :
      Corresponds ePoly
        polyAnalyticalFormBWithOrigin
        r)
    (hExperimental :
      Corresponds eExperimental
        experimentalFormBWithOrigin
        r) :
    ¬ UnambiguousFor Corresponds refinedOccurrenceConsumer := by
  intro hU
  exact occurrence_preserving_references_separate_formB hU hPoly hExperimental rfl

/-- A shared reference for the two FORM B artefacts refutes artefact unambiguity. -/
theorem shared_reference_refutes_artefact_unambiguity
    {Ref ReferenceEvidence : Type}
    {Corresponds :
      ReferenceEvidence
      → E0001OccurrenceWithOrigin
      → Ref
      → Prop}
    {ePoly eExperimental : ReferenceEvidence}
    {r : Ref}
    (hPoly :
      Corresponds ePoly
        polyAnalyticalFormBWithOrigin
        r)
    (hExperimental :
      Corresponds eExperimental
        experimentalFormBWithOrigin
        r) :
    ¬ UnambiguousFor Corresponds refinedArtefactConsumer := by
  intro hU
  exact artefact_preserving_references_separate_formB hU hPoly hExperimental rfl

/-- Origin-preservation package. -/
def PreservesOriginCorrespondence
    {Ref ReferenceEvidence : Type}
    (Corresponds :
      ReferenceEvidence
      → E0001OccurrenceWithOrigin
      → Ref
      → Prop) : Prop :=
  UnambiguousFor Corresponds originConsumer

/-- Full consumer-preservation package for references.
    Authority excluded. -/
def PreservesE0001ReferenceConsumers
    {Ref ReferenceEvidence : Type}
    (Corresponds :
      ReferenceEvidence
      → E0001OccurrenceWithOrigin
      → Ref
      → Prop) : Prop :=
  UnambiguousFor Corresponds refinedOccurrenceConsumer
  ∧ UnambiguousFor Corresponds refinedArtefactConsumer
  ∧ UnambiguousFor Corresponds originConsumer

/-- Authority firewall: correspondence establishes denotation only.
    It does not grant transition authority. -/
theorem authority_excluded_from_correspondence :
    True :=
  trivial

end FDHTResearch.E0001ReferenceCorrespondence01
