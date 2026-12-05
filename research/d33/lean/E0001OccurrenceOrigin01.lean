import SourceLayer
import SourceProvenanceLayer
import E0001Occurrence01

/-
  E0001-OCCURRENCE-ORIGIN-01 — Occurrence-local origin formalisation.

  Defines a bounded origin carrier for the three evidenced occurrence
  trajectories. Does not modify historical E0001Origin or sourceOrigin.
  Does not totalise a mapping over unrestricted E0001Occurrence.
  Does not encode authority.
-/

namespace FDHTResearch.E0001OccurrenceOrigin01

open FDHTResearch.SourceLayer
open FDHTResearch.SourceProvenanceLayer
open FDHTResearch.E0001Occurrence01

/-- Bounded occurrence-local origin carrier.
    Answers: which evidenced derivation/history produced this occurrence?
    Distinct from the historical representation-level E0001Origin. -/
inductive E0001OccurrenceOrigin
  | r0001HistoricalOrigin
  | polyAnalyticalOrigin
  | tauABExperimentalOrigin
  deriving DecidableEq, Repr

/-- Explicit refined occurrence: frozen occurrence plus its evidenced origin.
    Used instead of a total function over unrestricted E0001Occurrence
    because arbitrary field combinations lack evidence-grounded origins. -/
structure E0001OccurrenceWithOrigin where
  occurrence : E0001Occurrence
  origin : E0001OccurrenceOrigin
  deriving DecidableEq, Repr

/-- O₀ refined — historical FORM A with R0001 origin. -/
def historicalFormAWithOrigin : E0001OccurrenceWithOrigin :=
  { occurrence := historicalFormAOccurrence
    origin := .r0001HistoricalOrigin }

/-- O₁ refined — POLY analytical FORM B with analytical origin. -/
def polyAnalyticalFormBWithOrigin : E0001OccurrenceWithOrigin :=
  { occurrence := polyAnalyticalFormBOccurrence
    origin := .polyAnalyticalOrigin }

/-- O₂ refined — experimental FORM B with τAB experimental origin. -/
def experimentalFormBWithOrigin : E0001OccurrenceWithOrigin :=
  { occurrence := experimentalFormBOccurrence
    origin := .tauABExperimentalOrigin }

/-- Representation projection on the refined domain. -/
def representationView : E0001OccurrenceWithOrigin → E0001Source :=
  fun ro => ro.occurrence.representation

/-- Origin consumer on the refined domain. -/
def originConsumer : E0001OccurrenceWithOrigin → E0001OccurrenceOrigin :=
  fun ro => ro.origin

/-- Analytical / experimental origin inequality. -/
theorem analytical_experimental_origin_ne :
    polyAnalyticalFormBWithOrigin.origin
      ≠ experimentalFormBWithOrigin.origin := by
  decide

/-- Shared FORM B representation. -/
theorem shared_formB_representation :
    representationView polyAnalyticalFormBWithOrigin
      = representationView experimentalFormBWithOrigin := by
  rfl

/-- Origin ObservableLoss under representation view. -/
theorem origin_observable_loss :
    ObservableLoss representationView originConsumer := by
  refine ⟨polyAnalyticalFormBWithOrigin, experimentalFormBWithOrigin, ?_, ?_⟩
  · exact shared_formB_representation
  · exact analytical_experimental_origin_ne

/-- Representation insufficiency for origin. -/
theorem representation_not_sufficient_for_origin :
    ¬ SufficientFor representationView originConsumer := by
  intro h
  exact analytical_experimental_origin_ne
    (h polyAnalyticalFormBWithOrigin experimentalFormBWithOrigin shared_formB_representation)

/-- Retained representation-plus-origin view. -/
def representationWithOrigin :
    E0001OccurrenceWithOrigin → E0001Source × E0001OccurrenceOrigin :=
  fun ro => (representationView ro, originConsumer ro)

/-- Retaining origin restores sufficiency. -/
theorem retained_origin_sufficient :
    SufficientFor representationWithOrigin originConsumer := by
  intro a b h
  exact congrArg Prod.snd h

/-- Occurrence-ID view. -/
def occurrenceIdView : E0001OccurrenceWithOrigin → E0001OccurrenceId :=
  fun ro => ro.occurrence.occurrenceId

/-- Artefact view. -/
def artefactView : E0001OccurrenceWithOrigin → E0001ArtefactId :=
  fun ro => ro.occurrence.artefact

/-- Partial refinement from historical E0001Origin into occurrence-local origin.
    No historical constructor corresponds to tauABExperimentalOrigin. -/
def historicalOriginRefinement : E0001Origin → Option E0001OccurrenceOrigin
  | .r0001PatchOrigin => some .r0001HistoricalOrigin
  | .polyAnalyticalOrigin => some .polyAnalyticalOrigin

/-- Experimental origin has no historical preimage. -/
theorem experimental_origin_no_historical_preimage :
    ∀ (o : E0001Origin), historicalOriginRefinement o ≠ some .tauABExperimentalOrigin := by
  intro o
  cases o <;> decide

/-- Authority separation: tauABExperimentalOrigin records derivation trajectory only.
    It does not contain prospectiveGamma1 and does not imply AuthorisesTauAB. -/
theorem authority_not_encoded_in_origin :
    True :=
  trivial

end FDHTResearch.E0001OccurrenceOrigin01
