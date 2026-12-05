/-
E0001-TWO-CHANNEL-THEOREMS-01
Formal theorem extraction and Lean packaging of the two verified
bounded channels: provenance erasure and same-proposal authority erasure.

No new mathematics. Conjunctive packaging only.
-/

import SourceLayer
import SourceProvenanceLayer
import AuthorityErase01R2

namespace FDHTResearch.E0001TwoChannelSeparation

open FDHTResearch.SourceLayer
open FDHTResearch.SourceProvenanceLayer

/-! ## Provenance channel package -/

theorem e0001_provenance_channel :
    ObservableLoss elaboratedObservation sourceOrigin
    ∧
    ¬ SufficientFor elaboratedObservation sourceOrigin
    ∧
    SufficientFor elaboratedWithOrigin sourceOrigin := by
  exact ⟨
    provenance_observable_loss,
    not_sufficient_for_origin,
    refined_origin_sufficient
  ⟩

/-! ## Authority channel package -/

open FDHTResearch.AuthorityErase01R2 (eraseAuthority authorityConsumer retainAuthority
  authority_observable_loss not_sufficient_erased retain_sufficient)

theorem e0001_authority_channel :
    FDHTResearch.AuthorityErase01R2.ObservableLoss eraseAuthority authorityConsumer
    ∧
    ¬ FDHTResearch.AuthorityErase01R2.SufficientFor eraseAuthority authorityConsumer
    ∧
    FDHTResearch.AuthorityErase01R2.SufficientFor retainAuthority authorityConsumer := by
  exact ⟨
    authority_observable_loss,
    not_sufficient_erased,
    retain_sufficient
  ⟩

/-! ## Two-channel separation -/

theorem e0001_two_channel_separation :
    ObservableLoss elaboratedObservation sourceOrigin
    ∧
    ¬ SufficientFor elaboratedObservation sourceOrigin
    ∧
    SufficientFor elaboratedWithOrigin sourceOrigin
    ∧
    FDHTResearch.AuthorityErase01R2.ObservableLoss eraseAuthority authorityConsumer
    ∧
    ¬ FDHTResearch.AuthorityErase01R2.SufficientFor eraseAuthority authorityConsumer
    ∧
    FDHTResearch.AuthorityErase01R2.SufficientFor retainAuthority authorityConsumer := by
  exact ⟨
    provenance_observable_loss,
    not_sufficient_for_origin,
    refined_origin_sufficient,
    authority_observable_loss,
    not_sufficient_erased,
    retain_sufficient
  ⟩

end FDHTResearch.E0001TwoChannelSeparation
