import E0001IndaAgentExternalGrounding01
import E0001ConditionalCorrespondence01
import E0001ProspectiveReferenceVerify01

namespace FDHTResearch.E0001IndaAgentOccurrenceRetention01

open FDHTResearch.E0001IndaAgentExternalGrounding01
open FDHTResearch.E0001ProspectiveReferenceVerify01
open FDHTResearch.E0001ConditionalCorrespondence01

/-- A retained denotation edge from a persistent claim key to a frozen
    E0001 occurrence. This is the minimal semantic retention invariant.
    It does not represent storage, serialisation, or persistence. -/
structure RetainedClaimOccurrence where
  claim : PersistentClaimKey
  occurrence : FrozenE0001Occurrence

/-- The denotation relation induced by a retained edge. -/
def RetainedClaimOccurrence.denotes
    (edge : RetainedClaimOccurrence)
    (c : PersistentClaimKey)
    (o : FrozenE0001Occurrence) : Prop :=
  edge.claim = c ∧ edge.occurrence = o

/-- One retained edge cannot give its claim two different occurrences. -/
theorem retained_edge_functional
    (edge : RetainedClaimOccurrence)
    (o₁ o₂ : FrozenE0001Occurrence)
    (h₁ : edge.denotes edge.claim o₁)
    (h₂ : edge.denotes edge.claim o₂) :
    o₁ = o₂ := by
  obtain ⟨_, ho₁⟩ := h₁
  obtain ⟨_, ho₂⟩ := h₂
  rw [← ho₁, ← ho₂]

/-- Occurrence is directly available from the retained edge. -/
def recoverOccurrence (edge : RetainedClaimOccurrence) :
    FrozenE0001Occurrence :=
  edge.occurrence

/-- Allocated reference is derived from the occurrence via the existing
    package. -/
def recoverAllocatedReference (edge : RetainedClaimOccurrence) :
    String :=
  allocatedReference edge.occurrence

/-- Allocation evidence is derived from the occurrence via the existing
    package. -/
def recoverAllocationEvidence (edge : RetainedClaimOccurrence) :
    E0001AllocatedReferenceEvidence :=
  allocationEvidence edge.occurrence

/-- Reference recovery uses the existing grounded correspondence. -/
theorem reference_recovery
    (edge : RetainedClaimOccurrence) :
    AllocatedCorresponds
      (allocationEvidence edge.occurrence)
      (frozenOccurrence edge.occurrence)
      (allocatedReference edge.occurrence) := by
  exact e0001AllocatedGroundedCorrespondence.grounded edge.occurrence

/-- Bounded grounding consumer result. All fields derive from the
    retained occurrence. -/
structure GroundingConsumerResult where
  occurrence : FrozenE0001Occurrence
  allocatedReference : String
  allocationEvidence : E0001AllocatedReferenceEvidence

/-- The grounding consumer derives all outputs from the retained edge. -/
def groundingConsumer (edge : RetainedClaimOccurrence) :
    GroundingConsumerResult where
  occurrence := edge.occurrence
  allocatedReference := allocatedReference edge.occurrence
  allocationEvidence := allocationEvidence edge.occurrence

/-- The retained edge is sufficient for the grounding consumer. -/
theorem retainedOccurrence_sufficient_for_groundingConsumer
    (edge : RetainedClaimOccurrence) :
    groundingConsumer edge =
      { occurrence := edge.occurrence
        allocatedReference := allocatedReference edge.occurrence
        allocationEvidence := allocationEvidence edge.occurrence } :=
  rfl

/-- Erasure removes the occurrence target, leaving only the claim key. -/
def eraseOccurrence (edge : RetainedClaimOccurrence) :
    PersistentClaimKey :=
  edge.claim

end FDHTResearch.E0001IndaAgentOccurrenceRetention01
