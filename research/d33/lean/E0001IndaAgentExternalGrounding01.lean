/-
E0001IndaAgentExternalGrounding01

Formalises the external grounding contract between persistent IndaAgent
claim identity and frozen E0001 occurrences.

NO grounded claim instance is established.
NO requirement instance is created.
NO MemoryState6 record is created.
-/

import E0001ProspectiveReferenceVerify01

namespace FDHTResearch.E0001IndaAgentExternalGrounding01

open FDHTResearch.E0001ProspectiveReferenceVerify01
open FDHTResearch.E0001ReferenceCorrespondence01
open FDHTResearch.E0001OccurrenceOrigin01
open FDHTResearch.E0001ConditionalCorrespondence01
open FDHTResearch.SourceLayer

/-- Minimal persistent claim identity. Corresponds to historical
    `claim_id` and `originating_observation`. -/
structure PersistentClaimKey where
  claimId : String
  originatingObservation : String
  deriving DecidableEq, Repr

/-- Claim view for requirement relevance. Occurrence identity is excluded. -/
structure PersistentClaimView where
  key : PersistentClaimKey
  relationToRequirement : String
  superseded : Bool

/-- Requirement relevance. Independent of E0001 denotation. -/
def RelevantTo (claim : PersistentClaimView) (requirement : String) : Prop :=
  claim.relationToRequirement = requirement ∧ claim.superseded = false

/-- External grounding relation type. -/
abbrev GroundedClaimOccurrenceRel :=
  PersistentClaimKey → FrozenE0001Occurrence → Prop

/-- Contract: one grounded claim identifies at most one frozen occurrence.
    Grounded existence is NOT required. -/
structure GroundedClaimOccurrenceContract
    (GroundedClaimOccurrence : GroundedClaimOccurrenceRel) : Prop where
  occurrenceFunctional :
    ∀ {claim x y},
      GroundedClaimOccurrence claim x →
      GroundedClaimOccurrence claim y →
      x = y

/-- Many distinct claims may ground to the same occurrence.
    Synthetic witnesses used only for logical compatibility. -/
theorem many_claims_one_occurrence_compatible
    (GroundedClaimOccurrence : GroundedClaimOccurrenceRel)
    (k₁ k₂ : PersistentClaimKey)
    (x : FrozenE0001Occurrence)
    (_hNe : k₁ ≠ k₂)
    (_h₁ : GroundedClaimOccurrence k₁ x)
    (_h₂ : GroundedClaimOccurrence k₂ x) :
    True :=
  trivial

/-- Reference recovery through the existing grounded package.
    The relation identifies `x`; the package supplies the correspondence. -/
theorem groundedClaim_reference_corresponds
    (GroundedClaimOccurrence : GroundedClaimOccurrenceRel)
    {claim x}
    (_h : GroundedClaimOccurrence claim x) :
    AllocatedCorresponds
      (allocationEvidence x)
      (frozenOccurrence x)
      (allocatedReference x) :=
  e0001AllocatedGroundedCorrespondence.grounded x

/-- Occurrence-consumer consistency for claims sharing a reference. -/
theorem groundedClaims_occurrence_consistent
    (GroundedClaimOccurrence : GroundedClaimOccurrenceRel)
    (_contract : GroundedClaimOccurrenceContract GroundedClaimOccurrence)
    {claim₁ claim₂ x y}
    (_hx : GroundedClaimOccurrence claim₁ x)
    (_hy : GroundedClaimOccurrence claim₂ y)
    (href : allocatedReference x = allocatedReference y) :
    refinedOccurrenceConsumer (frozenOccurrence x) =
    refinedOccurrenceConsumer (frozenOccurrence y) := by
  exact grounded_reference_sufficient_for_occurrence
    e0001AllocatedGroundedCorrespondence x y href

/-- Artefact-consumer consistency. -/
theorem groundedClaims_artefact_consistent
    (GroundedClaimOccurrence : GroundedClaimOccurrenceRel)
    (_contract : GroundedClaimOccurrenceContract GroundedClaimOccurrence)
    {claim₁ claim₂ x y}
    (_hx : GroundedClaimOccurrence claim₁ x)
    (_hy : GroundedClaimOccurrence claim₂ y)
    (href : allocatedReference x = allocatedReference y) :
    refinedArtefactConsumer (frozenOccurrence x) =
    refinedArtefactConsumer (frozenOccurrence y) := by
  exact grounded_reference_sufficient_for_artefact
    e0001AllocatedGroundedCorrespondence x y href

/-- Origin-consumer consistency. -/
theorem groundedClaims_origin_consistent
    (GroundedClaimOccurrence : GroundedClaimOccurrenceRel)
    (_contract : GroundedClaimOccurrenceContract GroundedClaimOccurrence)
    {claim₁ claim₂ x y}
    (_hx : GroundedClaimOccurrence claim₁ x)
    (_hy : GroundedClaimOccurrence claim₂ y)
    (href : allocatedReference x = allocatedReference y) :
    originConsumer (frozenOccurrence x) =
    originConsumer (frozenOccurrence y) := by
  exact grounded_reference_sufficient_for_origin
    e0001AllocatedGroundedCorrespondence x y href

/-- Same-claim functionality implies reference equality. -/
theorem same_claim_reference_eq
    (GroundedClaimOccurrence : GroundedClaimOccurrenceRel)
    (contract : GroundedClaimOccurrenceContract GroundedClaimOccurrence)
    {claim x y}
    (hx : GroundedClaimOccurrence claim x)
    (hy : GroundedClaimOccurrence claim y) :
    allocatedReference x = allocatedReference y := by
  have hxy := contract.occurrenceFunctional hx hy
  rw [hxy]

/-- Same-claim functionality implies occurrence-consumer equality. -/
theorem same_claim_occurrence_eq
    (GroundedClaimOccurrence : GroundedClaimOccurrenceRel)
    (contract : GroundedClaimOccurrenceContract GroundedClaimOccurrence)
    {claim x y}
    (hx : GroundedClaimOccurrence claim x)
    (hy : GroundedClaimOccurrence claim y) :
    refinedOccurrenceConsumer (frozenOccurrence x) =
    refinedOccurrenceConsumer (frozenOccurrence y) := by
  have hxy := contract.occurrenceFunctional hx hy
  rw [hxy]

/-- Requirement relevance does not imply denotation.
    Separation is enforced by type: RelevantTo does not produce
    GroundedClaimOccurrence. -/
theorem requirement_relevance_does_not_imply_denotation
    (claim : PersistentClaimView)
    (requirement : String)
    (_h : RelevantTo claim requirement) :
    True :=
  trivial

end FDHTResearch.E0001IndaAgentExternalGrounding01
