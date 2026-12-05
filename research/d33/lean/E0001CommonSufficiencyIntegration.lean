/-
E0001-COMMON-SUFFICIENCY-INTEGRATION-01
Remove research-local SufficientFor / ObservableLoss interface duplication
by reproducing the authority-channel results against the generic
SourceLayer definitions.

Historical local definitions in AuthorityErase01R2 remain preserved.
No new mathematics. No orthogonality. No generic architecture.
-/

import SourceLayer
import SourceProvenanceLayer
import AuthorityErase01R2

namespace FDHTResearch.E0001CommonSufficiencyIntegration

open FDHTResearch.SourceLayer
open FDHTResearch.SourceProvenanceLayer
open FDHTResearch.AuthorityErase01R2 (eraseAuthority authorityConsumer retainAuthority
  gamma0Input gamma1Input erased_eq consumer_ne)

/-! ## Common (generic) authority ObservableLoss -/

/-- Authority erasure causes ObservableLoss under the generic SourceLayer
    definition. Uses the frozen fixture witnesses. -/
theorem authority_observable_loss_common :
    SourceLayer.ObservableLoss eraseAuthority authorityConsumer :=
  ⟨gamma0Input, gamma1Input, erased_eq, consumer_ne⟩

/-! ## Common authority insufficiency -/

/-- The authority-erased observation is insufficient for the authority
    consumer under the generic SufficientFor. -/
theorem authority_not_sufficient_common :
    ¬ SourceLayer.SufficientFor eraseAuthority authorityConsumer := by
  intro h
  exact consumer_ne (h gamma0Input gamma1Input erased_eq)

/-! ## Common retained-authority sufficiency -/

/-- Retaining proposal plus authority evidence restores sufficiency
    under the generic SufficientFor. -/
theorem authority_retain_sufficient_common :
    SourceLayer.SufficientFor retainAuthority authorityConsumer := by
  intro x y h
  simp only [retainAuthority] at h
  have hp : x.proposal = y.proposal := congrArg Prod.fst h
  have he : x.authorityEvidence = y.authorityEvidence := congrArg Prod.snd h
  simp [authorityConsumer]
  rw [hp, he]

/-! ## Common authority channel package -/

theorem e0001_authority_channel_common :
    SourceLayer.ObservableLoss eraseAuthority authorityConsumer
    ∧
    ¬ SourceLayer.SufficientFor eraseAuthority authorityConsumer
    ∧
    SourceLayer.SufficientFor retainAuthority authorityConsumer := by
  exact ⟨
    authority_observable_loss_common,
    authority_not_sufficient_common,
    authority_retain_sufficient_common
  ⟩

/-! ## Common two-channel surface -/

/-- Both channels instantiated against the single generic
    SourceLayer.ObservableLoss and SourceLayer.SufficientFor. -/
theorem e0001_two_channel_common_surface :
    ObservableLoss elaboratedObservation sourceOrigin
    ∧
    ¬ SufficientFor elaboratedObservation sourceOrigin
    ∧
    SufficientFor elaboratedWithOrigin sourceOrigin
    ∧
    ObservableLoss eraseAuthority authorityConsumer
    ∧
    ¬ SufficientFor eraseAuthority authorityConsumer
    ∧
    SufficientFor retainAuthority authorityConsumer := by
  exact ⟨
    provenance_observable_loss,
    not_sufficient_for_origin,
    refined_origin_sufficient,
    authority_observable_loss_common,
    authority_not_sufficient_common,
    authority_retain_sufficient_common
  ⟩

end FDHTResearch.E0001CommonSufficiencyIntegration
