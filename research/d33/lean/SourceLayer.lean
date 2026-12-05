/-
  SRC-LAYER-01 — Bounded E0001 source layer

  Research-local formalisation. Does not modify permanent FDHT source.
  Reuses the SufficientFor definition from the verified generic core.
  No provenance or authority fields.
-/

universe u

namespace FDHTResearch.SourceLayer

/-- Bounded E0001 source domain. -/
inductive E0001Source
  | formA
  | formB
  deriving DecidableEq, Repr

/-- Source spelling consumer. -/
def sourceSpelling : E0001Source → String
  | .formA =>
      "universe w x\nvariable {Store : Type w} {Location : Type x}\n"
  | .formB =>
      "universe w x\nvariable {Store : Sort (w + 1)} {Location : Sort (x + 1)}\n"

/-- Exact-byte consumer (UTF-8 of the spelling). -/
def sourceBytes : E0001Source → ByteArray
  | s => (sourceSpelling s).toUTF8

/-- Bounded elaborated-structure observation.
    This records the externally verified compiler fact that both forms
    elaborate to the same relevant sort structure. It is not a replacement
    elaborator. -/
inductive E0001Elaborated
  | storeLocationAtSuccessorLevels
  deriving DecidableEq, Repr

def elaboratedObservation : E0001Source → E0001Elaborated
  | .formA => .storeLocationAtSuccessorLevels
  | .formB => .storeLocationAtSuccessorLevels

/-- Generic SufficientFor (reused from verified core). -/
def SufficientFor {X Q R : Type u}
    (O : X → Q) (C : X → R) : Prop :=
  ∀ x y, O x = O y → C x = C y

/-- Observable loss: observation collapses a distinction the consumer preserves. -/
def ObservableLoss {X Q R : Type u}
    (O : X → Q) (C : X → R) : Prop :=
  ∃ x y, O x = O y ∧ C x ≠ C y

theorem forms_raw_ne :
    E0001Source.formA ≠ E0001Source.formB := by
  decide

theorem spelling_ne :
    sourceSpelling .formA ≠ sourceSpelling .formB := by
  decide

theorem bytes_ne :
    sourceBytes .formA ≠ sourceBytes .formB := by
  decide

theorem elaborated_eq :
    elaboratedObservation .formA = elaboratedObservation .formB :=
  rfl

/-- Compiler-evidence boundary: elaborated_eq records the externally
    verified fact that both forms elaborate to the same relevant sort
    structure under Lean 4.35.0. It is not itself a proof of the
    elaborator's behaviour. -/
theorem spelling_observable_loss :
    ObservableLoss elaboratedObservation sourceSpelling := by
  refine ⟨.formA, .formB, ?_, ?_⟩
  · exact elaborated_eq
  · exact spelling_ne

theorem bytes_observable_loss :
    ObservableLoss elaboratedObservation sourceBytes := by
  refine ⟨.formA, .formB, ?_, ?_⟩
  · exact elaborated_eq
  · exact bytes_ne

theorem not_sufficient_for_spelling :
    ¬ SufficientFor elaboratedObservation sourceSpelling := by
  intro h
  obtain ⟨x, y, hO, hC⟩ := spelling_observable_loss
  exact hC (h x y hO)

theorem not_sufficient_for_bytes :
    ¬ SufficientFor elaboratedObservation sourceBytes := by
  intro h
  obtain ⟨x, y, hO, hC⟩ := bytes_observable_loss
  exact hC (h x y hO)

/-- Refined observation restores sufficiency within the frozen domain. -/
def refinedElabSpelling (s : E0001Source) :=
  (elaboratedObservation s, sourceSpelling s)

def refinedElabBytes (s : E0001Source) :=
  (elaboratedObservation s, sourceBytes s)

theorem refined_spelling_sufficient :
    SufficientFor refinedElabSpelling sourceSpelling := by
  intro x y h
  exact congrArg Prod.snd h

theorem refined_bytes_sufficient :
    SufficientFor refinedElabBytes sourceBytes := by
  intro x y h
  exact congrArg Prod.snd h

end FDHTResearch.SourceLayer
