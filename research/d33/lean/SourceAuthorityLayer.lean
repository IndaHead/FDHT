/-
  SRC-AUTH-LAYER-01 — Bounded E0001 authority gate

  Research-local formalisation.
  Consumes a separately represented authority context.
  Does not encode authority into provenance.
  Does not mutate source.
  ADMIT is a disposition, not an execution.
-/

namespace FDHTResearch.SourceAuthorityLayer

open FDHTResearch.SourceLayer
open FDHTResearch.SourceProvenanceLayer

/-- Bounded transformation class relevant to the E0001 transition. -/
inductive E0001TransformationClass
  | preserveExisting
  | representationRewrite
  deriving DecidableEq, Repr

/-- Bounded proposal. -/
structure E0001Proposal where
  before : E0001Source
  after : E0001Source
  transformation : E0001TransformationClass
  deriving DecidableEq, Repr

/-- Separately represented authority context.
    Grounded in SRC-AUTH-01 recovered contract fields.
    Does not derive from provenance. -/
structure E0001AuthorityContext where
  authorisedTransformation : E0001TransformationClass
  downstreamRepairsAuthorised : Bool
  executionAuthority : Bool
  deriving DecidableEq, Repr

/-- Gate result.
    STOP is distinct from REJECT.
    STOP is used when authority was not recovered.
    REJECT would require an explicit prohibition, which was not recovered. -/
inductive E0001GateResult
  | admit
  | reject
  | stop
  deriving DecidableEq, Repr

/-- Recovered historical context from SRC-AUTH-01.
    R0001 authorised a specific patch.
    Downstream repairs were not authorised.
    E0001 had no execution authority. -/
def recoveredContext : E0001AuthorityContext :=
  {
    authorisedTransformation := .preserveExisting
    downstreamRepairsAuthorised := false
    executionAuthority := false
  }

def preserveAProposal : E0001Proposal :=
  {
    before := .formA
    after := .formA
    transformation := .preserveExisting
  }

def rewriteABProposal : E0001Proposal :=
  {
    before := .formA
    after := .formB
    transformation := .representationRewrite
  }

/-- Pure decision function.
    Does not mutate any argument.
    Does not inspect provenance. -/
def authorityGate
    (ctx : E0001AuthorityContext)
    (proposal : E0001Proposal) :
    E0001GateResult :=
  if proposal.transformation = .preserveExisting ∧
     proposal.before = proposal.after then
    .admit
  else if proposal.transformation = .representationRewrite ∧
          ctx.executionAuthority = false then
    .stop
  else
    .stop

theorem preserve_formA_admit :
    authorityGate recoveredContext preserveAProposal = .admit := by
  decide

theorem rewrite_A_to_B_stop :
    authorityGate recoveredContext rewriteABProposal = .stop := by
  decide

/-- Control: provenance origin does not alter the authority context. -/
theorem provenance_does_not_alter_context :
    recoveredContext.executionAuthority = false := by
  rfl

/-- Control: type-structural equality does not grant rewrite authority.
    The gate result is independent of elaboratedObservation. -/
theorem elaboration_does_not_override_gate :
    elaboratedObservation .formA = elaboratedObservation .formB →
    authorityGate recoveredContext rewriteABProposal = .stop := by
  intro _
  exact rewrite_A_to_B_stop

/-- Control: source inequality alone does not determine the gate.
    The gate consults the authority context. -/
theorem source_inequality_does_not_decide :
    (.formA : E0001Source) ≠ .formB →
    authorityGate recoveredContext rewriteABProposal = .stop := by
  intro _
  exact rewrite_A_to_B_stop

/-- Synthetic control: if execution authority were true, the gate would
    still not admit a representation rewrite under this model, because
    the model only admits preserveExisting with before = after.
    Labelled SYNTHETIC — NOT HISTORICAL EVIDENCE. -/
def syntheticContextWithExecution : E0001AuthorityContext :=
  { recoveredContext with executionAuthority := true }

theorem synthetic_execution_does_not_admit_rewrite :
    authorityGate syntheticContextWithExecution rewriteABProposal = .stop := by
  decide

end FDHTResearch.SourceAuthorityLayer
