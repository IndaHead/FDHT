/-
E0001-REWRITE-WITNESS-01
Formalises the *type* of a same-proposal authority contrast for the
E0001 A→B rewrite proposal.

This file does not construct an inhabitant.
It does not define positive representation-rewrite authority.
It does not modify or replace the existing authorityGate.
It does not transfer R0001 authority.

The proposal is fixed by name to the existing rewriteABProposal concept.
-/

namespace FDHTResearch.E0001RewriteWitness

variable {AuthorityEvidence : Type}
variable (Authorises : AuthorityEvidence → E0001RewriteProposal → Prop)

inductive E0001RewriteProposal
  | rewriteAB
  deriving DecidableEq, Repr

def τAB : E0001RewriteProposal := .rewriteAB

structure E0001RewriteAuthorityWitness where
  unauthorisedEvidence : AuthorityEvidence
  authorisedEvidence : AuthorityEvidence
  unauthorised : ¬ Authorises unauthorisedEvidence τAB
  authorised : Authorises authorisedEvidence τAB

theorem authorityEvidence_ne
    (w : E0001RewriteAuthorityWitness Authorises) :
    w.unauthorisedEvidence ≠ w.authorisedEvidence := by
  intro h
  apply w.unauthorised
  simpa [h] using w.authorised

theorem same_proposal_contrast
    (w : E0001RewriteAuthorityWitness Authorises) :
    ¬ Authorises w.unauthorisedEvidence τAB
    ∧
    Authorises w.authorisedEvidence τAB :=
  ⟨w.unauthorised, w.authorised⟩

def ReadyForAuthorityErasureTest : Prop :=
  Nonempty (E0001RewriteAuthorityWitness Authorises)

end FDHTResearch.E0001RewriteWitness
