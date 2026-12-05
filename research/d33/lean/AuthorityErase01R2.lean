/-
AUTH-ERASE-01-R2
Same-proposal authority-erasure falsification.

Hold the transition fixed (exact τAB).
Vary authority evidence only (Γ₀ vs Γ₁).
Erase authority.
Show the erased observation is insufficient for the authority consumer.
Show that retaining authority restores sufficiency.

Authority consumer derives from AuthorisesTauAB.
Does not use the old authorityGate.
Does not use treatment success.
Does not use provenance, source, or elaboration as authority.
-/

namespace FDHTResearch.AuthorityErase01R2

/-! ## Reproduced authority boundary (standalone research probe) -/

inductive E0001RewriteProposal
  | rewriteAB
  deriving DecidableEq, Repr

def τAB : E0001RewriteProposal := .rewriteAB

inductive TauABAuthorityEvidence
  | historicalGamma0
  | prospectiveGamma1
  deriving DecidableEq, Repr

/-- Contract-grounded authority relation for the exact τAB proposal. -/
def AuthorisesTauAB :
    TauABAuthorityEvidence → E0001RewriteProposal → Prop
  | .historicalGamma0, _ => False
  | .prospectiveGamma1, proposal => proposal = τAB

theorem gamma0_not_authorised :
    ¬ AuthorisesTauAB .historicalGamma0 τAB :=
  fun h => h

theorem gamma1_authorised :
    AuthorisesTauAB .prospectiveGamma1 τAB :=
  rfl

instance : Decidable (AuthorisesTauAB e p) :=
  match e, p with
  | .historicalGamma0, _ => isFalse (fun h => h)
  | .prospectiveGamma1, .rewriteAB => isTrue rfl

/-! ## Readiness (reproduced) -/

structure E0001RewriteAuthorityWitness
    (Authorises : TauABAuthorityEvidence → E0001RewriteProposal → Prop) where
  unauthorisedEvidence : TauABAuthorityEvidence
  authorisedEvidence : TauABAuthorityEvidence
  unauthorised : ¬ Authorises unauthorisedEvidence τAB
  authorised : Authorises authorisedEvidence τAB

def tauABAuthorityWitness :
    E0001RewriteAuthorityWitness AuthorisesTauAB :=
  { unauthorisedEvidence := .historicalGamma0
    authorisedEvidence := .prospectiveGamma1
    unauthorised := gamma0_not_authorised
    authorised := gamma1_authorised }

def ReadyForAuthorityErasureTest : Prop :=
  Nonempty (E0001RewriteAuthorityWitness AuthorisesTauAB)

theorem tauAB_ready_for_authority_erasure :
    ReadyForAuthorityErasureTest :=
  ⟨tauABAuthorityWitness⟩

/-! ## Authority-input carrier -/

structure TauABAuthorityInput where
  proposal : E0001RewriteProposal
  authorityEvidence : TauABAuthorityEvidence
  deriving DecidableEq, Repr

def gamma0Input : TauABAuthorityInput :=
  { proposal := τAB
    authorityEvidence := .historicalGamma0 }

def gamma1Input : TauABAuthorityInput :=
  { proposal := τAB
    authorityEvidence := .prospectiveGamma1 }

theorem gamma0_proposal_eq : gamma0Input.proposal = τAB := rfl

theorem gamma1_proposal_eq : gamma1Input.proposal = τAB := rfl

theorem authority_evidence_ne :
    gamma0Input.authorityEvidence ≠ gamma1Input.authorityEvidence := by
  decide

/-! ## Authority erasure -/

/-- Erasure retains only the proposal. Authority evidence is discarded. -/
def eraseAuthority (input : TauABAuthorityInput) : E0001RewriteProposal :=
  input.proposal

theorem erased_eq :
    eraseAuthority gamma0Input = eraseAuthority gamma1Input := rfl

/-! ## Authority consumer (derived from AuthorisesTauAB) -/

/-- Bounded authority consumer.
    Derives directly from whether the supplied evidence authorises the
    input's proposal under AuthorisesTauAB. -/
def authorityConsumer (input : TauABAuthorityInput) : Bool :=
  decide (AuthorisesTauAB input.authorityEvidence input.proposal)

theorem gamma0_consumer_result :
    authorityConsumer gamma0Input = false := by
  decide

theorem gamma1_consumer_result :
    authorityConsumer gamma1Input = true := by
  decide

theorem consumer_ne :
    authorityConsumer gamma0Input ≠ authorityConsumer gamma1Input := by
  intro h
  rw [gamma0_consumer_result, gamma1_consumer_result] at h
  exact Bool.false_ne_true h

/-! ## Generic observation predicates (reused from SourceLayer) -/

def SufficientFor {X Q R : Type} (O : X → Q) (C : X → R) : Prop :=
  ∀ x y, O x = O y → C x = C y

def ObservableLoss {X Q R : Type} (O : X → Q) (C : X → R) : Prop :=
  ∃ x y, O x = O y ∧ C x ≠ C y

/-! ## Authority ObservableLoss -/

theorem authority_observable_loss :
    ObservableLoss eraseAuthority authorityConsumer :=
  ⟨gamma0Input, gamma1Input, erased_eq, consumer_ne⟩

/-! ## Erased observation is insufficient -/

theorem not_sufficient_erased :
    ¬ SufficientFor eraseAuthority authorityConsumer := by
  intro h
  exact consumer_ne (h gamma0Input gamma1Input erased_eq)

/-! ## Retained-authority observation -/

/-- Retains both proposal and authority evidence. -/
def retainAuthority (input : TauABAuthorityInput) :
    E0001RewriteProposal × TauABAuthorityEvidence :=
  (input.proposal, input.authorityEvidence)

theorem retain_sufficient :
    SufficientFor retainAuthority authorityConsumer := by
  intro x y h
  simp only [retainAuthority] at h
  have hp : x.proposal = y.proposal := congrArg Prod.fst h
  have he : x.authorityEvidence = y.authorityEvidence := congrArg Prod.snd h
  simp [authorityConsumer]
  rw [hp, he]

/-! ## Authority-only variation -/

theorem authority_only_variation :
    gamma0Input.proposal = gamma1Input.proposal
    ∧ gamma0Input.authorityEvidence ≠ gamma1Input.authorityEvidence
    ∧ authorityConsumer gamma0Input ≠ authorityConsumer gamma1Input :=
  ⟨rfl, authority_evidence_ne, consumer_ne⟩

/-! ## Bounded theorem package -/

theorem authority_erasure_package :
    gamma0Input.authorityEvidence ≠ gamma1Input.authorityEvidence
    ∧ eraseAuthority gamma0Input = eraseAuthority gamma1Input
    ∧ authorityConsumer gamma0Input ≠ authorityConsumer gamma1Input
    ∧ ¬ SufficientFor eraseAuthority authorityConsumer
    ∧ SufficientFor retainAuthority authorityConsumer :=
  ⟨authority_evidence_ne, erased_eq, consumer_ne, not_sufficient_erased, retain_sufficient⟩

/-! ## Structural comparison with provenance erasure (comment only) -/

-- Provenance erasure (established elsewhere):
--   same elaboration, differing origin consumer result.
-- Authority erasure (this probe):
--   same proposal, differing authority consumer result.
-- Structural analogy only. No claim of mathematical orthogonality.

end FDHTResearch.AuthorityErase01R2
