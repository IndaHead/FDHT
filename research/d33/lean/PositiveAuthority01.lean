/-
AUTH-POS-01
Bounded positive authority witness extracted from historical R0001.
This is a research-local model of one historical positive event.
It does not define representation-rewrite authority.
It does not transfer R0001 authority to any other operation.
-/

namespace FDHTResearch.PositiveAuthority01

/-- Historical R0001 operation. -/
inductive R0001Operation
  | addExplicitBinder
  deriving DecidableEq, Repr

/-- Historical R0001 target. -/
inductive R0001Target
  | storeLocationPair
  deriving DecidableEq, Repr

/-- Downstream category explicitly bounded by the R0001 contract. -/
inductive DownstreamCategory
  | downstreamRepair
  deriving DecidableEq, Repr

/-- Authority evidence for the R0001 event. -/
structure R0001AuthorityEvidence where
  operationAuthorised : Bool
  downstreamRepairsAuthorised : Bool
  deriving DecidableEq, Repr

/-- The historical R0001 evidence record. -/
def r0001Evidence : R0001AuthorityEvidence :=
  { operationAuthorised := true
    downstreamRepairsAuthorised := false }

/-- Bounded positive authority relation for the R0001 operation and target. -/
def AuthorisedR0001
    (e : R0001AuthorityEvidence)
    (op : R0001Operation)
    (tgt : R0001Target) : Prop :=
  e.operationAuthorised = true ∧
  op = .addExplicitBinder ∧
  tgt = .storeLocationPair

/-- Bounded non-delegation relation for the R0001 contract. -/
def DelegatesDownstream
    (e : R0001AuthorityEvidence)
    (d : DownstreamCategory) : Prop :=
  e.downstreamRepairsAuthorised = true ∧
  d = .downstreamRepair

/-- Positive historical fact: R0001 authorised its exact operation. -/
theorem r0001_positive_authority :
    AuthorisedR0001
      r0001Evidence
      .addExplicitBinder
      .storeLocationPair := by
  constructor
  · rfl
  constructor
  · rfl
  · rfl

/-- Negative historical boundary: R0001 did not authorise downstream repairs. -/
theorem r0001_downstream_not_authorised :
    ¬ DelegatesDownstream r0001Evidence .downstreamRepair := by
  intro h
  cases h with
  | intro hOp _ =>
    cases hOp

/-- Operation authority and downstream authority are distinct for R0001. -/
theorem r0001_operation_not_downstream :
    AuthorisedR0001 r0001Evidence .addExplicitBinder .storeLocationPair
    ∧
    ¬ DelegatesDownstream r0001Evidence .downstreamRepair :=
  ⟨r0001_positive_authority, r0001_downstream_not_authorised⟩

end FDHTResearch.PositiveAuthority01
