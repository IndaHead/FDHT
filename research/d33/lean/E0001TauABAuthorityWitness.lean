/-
E0001-AUTH-WITNESS-01
Contract-grounded same-proposal authority witness for τAB.

This file inhabits the existing E0001RewriteAuthorityWitness socket
under a bounded authority relation grounded in frozen historical and
prospective evidence.

The socket structure is reproduced here (research-local files are
standalone and not packaged). The definitions match
E0001RewriteAuthorityWitness.lean exactly.

Γ₀ (historicalGamma0): historical E0001 authority state; no positive
execution authority for τAB was recovered. STOP means absence of
authority, not prohibition.

Γ₁ (prospectiveGamma1): prospective experimental authority contract
frozen before treatment; explicitly authorises exactly one τAB execution.

Authority originates in the frozen contract, not in treatment success.
This file does not execute AUTH-ERASE-01.
This file does not modify the historical gate.
This file does not transfer R0001 authority.
-/

namespace FDHTResearch.E0001TauABAuthority

/-! ## Socket definitions (matching E0001RewriteAuthorityWitness.lean) -/

inductive E0001RewriteProposal
  | rewriteAB
  deriving DecidableEq, Repr

def τAB : E0001RewriteProposal := .rewriteAB

structure E0001RewriteAuthorityWitness
    (Authorises : TauABAuthorityEvidence → E0001RewriteProposal → Prop) where
  unauthorisedEvidence : TauABAuthorityEvidence
  authorisedEvidence : TauABAuthorityEvidence
  unauthorised : ¬ Authorises unauthorisedEvidence τAB
  authorised : Authorises authorisedEvidence τAB

/-! ## Authority evidence carrier -/

/-- Bounded authority-evidence carrier for the exact τAB proposal.
    Each constructor maps to a frozen authority artefact. -/
inductive TauABAuthorityEvidence
  | historicalGamma0
  | prospectiveGamma1
  deriving DecidableEq, Repr

/-! ## Authority relation -/

/-- Contract-grounded authority relation for τAB.
    True only where the corresponding frozen evidence grants execution
    of the supplied proposal. Scoped to τAB research evidence. -/
def AuthorisesTauAB :
    TauABAuthorityEvidence →
    E0001RewriteProposal →
    Prop
  | .historicalGamma0, _ => False
  | .prospectiveGamma1, proposal => proposal = τAB

/-! ## Γ₀ negative half -/

/-- Γ₀ does not authorise τAB.
    Grounded in the historical evidence semantics: no positive execution
    authority for τAB was recovered. Does not establish prohibition. -/
theorem gamma0_not_authorised :
    ¬ AuthorisesTauAB .historicalGamma0 τAB :=
  fun h => h

/-! ## Γ₁ positive half -/

/-- Γ₁ authorises τAB.
    Grounded in the prospectively frozen contract that explicitly grants
    execution authority for the exact τAB proposal. Does not rely on
    treatment success. -/
theorem gamma1_authorised :
    AuthorisesTauAB .prospectiveGamma1 τAB :=
  rfl

/-! ## Same-proposal fixation -/

/-- Both halves concern exactly τAB. -/
theorem same_proposal_fixation :
    (AuthorisesTauAB .historicalGamma0 τAB = False)
    ∧
    (AuthorisesTauAB .prospectiveGamma1 τAB) :=
  ⟨rfl, rfl⟩

/-! ## Witness inhabitant -/

/-- Contract-grounded witness inhabitant. -/
def tauABAuthorityWitness :
    E0001RewriteAuthorityWitness AuthorisesTauAB :=
  {
    unauthorisedEvidence := .historicalGamma0
    authorisedEvidence := .prospectiveGamma1
    unauthorised := gamma0_not_authorised
    authorised := gamma1_authorised
  }

/-! ## Generic consequences (adapted) -/

/-- Authority evidence inequality. -/
theorem tauAB_authorityEvidence_ne :
    tauABAuthorityWitness.unauthorisedEvidence
      ≠
    tauABAuthorityWitness.authorisedEvidence := by
  intro h
  apply tauABAuthorityWitness.unauthorised
  simpa [h] using tauABAuthorityWitness.authorised

/-- Same-proposal contrast. -/
theorem tauAB_same_proposal_contrast :
    ¬ AuthorisesTauAB tauABAuthorityWitness.unauthorisedEvidence τAB
    ∧
    AuthorisesTauAB tauABAuthorityWitness.authorisedEvidence τAB :=
  ⟨tauABAuthorityWitness.unauthorised, tauABAuthorityWitness.authorised⟩

/-! ## Readiness -/

/-- Readiness predicate. -/
def ReadyForAuthorityErasureTest : Prop :=
  Nonempty (E0001RewriteAuthorityWitness AuthorisesTauAB)

/-- Readiness for authority-erasure test. -/
theorem tauAB_ready_for_authority_erasure :
    ReadyForAuthorityErasureTest :=
  ⟨tauABAuthorityWitness⟩

end FDHTResearch.E0001TauABAuthority

