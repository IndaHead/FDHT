import FDHT_Audit_ArbitraryCollision
import ThreadFamilyWitness
import ClassifierReconciliation
import FDHTRotationCore
open KernelExprContext

variable {Store : Sort u} {Location : Sort v}

/-! ============================================================
    Verified layers
============================================================ -/

-- base definitions from FDHTRotationCore

-- identityRotation_respectsFoldKernel from FDHTRotationCore

-- foldCompatibleRotationIdentity from FDHTRotationCore

-- rotateThreadFamily from FDHTRotationCore

-- unused FamilyRotationKernel removed (variant in FamilyRotation)

-- RotationBoundaryEquivalent from FDHTRotationCore


def RotationClassifierInvariant
    (resolve : KernelExpr → Store → Location)
    (C : RelationalClassifier (FoldCompatibleRotation resolve)) : Prop :=
  ClassifierInvariant C (RotationBoundaryEquivalent resolve)

def RotationClassifierFaithful
    (resolve : KernelExpr → Store → Location)
    (C : RelationalClassifier (FoldCompatibleRotation resolve)) : Prop :=
  ∀ r₁ r₂,
    C.classify r₁ = C.classify r₂ →
    RotationBoundaryEquivalent resolve r₁ r₂

/-! ============================================================
    Rotation-sensitive classifier
============================================================ -/

def RotationSensitiveClassifierWitness
    (resolve : KernelExpr → Store → Location)
    {n : Nat}
    (C : RelationalClassifier (ThreadFamily resolve n)) : Prop :=
  ∃ (r : FoldCompatibleRotation resolve)
    (p : ThreadFamily resolve n),
      C.classify (rotateThreadFamily resolve r p)
      ≠
      C.classify p

theorem identityRotation_not_sensitive_for_classifier
    (resolve : KernelExpr → Store → Location)
    {n : Nat}
    (C : RelationalClassifier (ThreadFamily resolve n))
    (p : ThreadFamily resolve n) :
    C.classify
      (rotateThreadFamily resolve
        (foldCompatibleRotationIdentity resolve) p)
    =
    C.classify p := by
  rfl

/-! ============================================================
    Folded-trivial rotation classifier
============================================================ -/

def FoldedTrivialRotationClassifierWitness
    (resolve : KernelExpr → Store → Location)
    {n : Nat}
    (C : RelationalClassifier (ThreadFamily resolve n)) : Prop :=
  ∃ (r : FoldCompatibleRotation resolve)
    (p : ThreadFamily resolve n),
      ThreadFamilyKernel resolve
        (rotateThreadFamily resolve r p) p
      ∧
      C.classify (rotateThreadFamily resolve r p)
      ≠
      C.classify p

/-! ============================================================
    Chirality specification
============================================================ -/

structure ChiralitySpecification
    (resolve : KernelExpr → Store → Location)
    (n : Nat) where
  classifier :
    RelationalClassifier (ThreadFamily resolve n)
  rotationSensitive :
    RotationSensitiveClassifierWitness resolve classifier
  foldedTrivialSensitive :
    FoldedTrivialRotationClassifierWitness resolve classifier

def ChiralitySpecificationExists
    (resolve : KernelExpr → Store → Location)
    (n : Nat) : Prop :=
  Nonempty (ChiralitySpecification resolve n)

/-! ============================================================
    Rotation-kernel classifier specification
============================================================ -/

def ChiralityClassifiesRotationKernel
    (resolve : KernelExpr → Store → Location)
    (C : RelationalClassifier (FoldCompatibleRotation resolve)) : Prop :=
  ∀ r₁ r₂,
    C.classify r₁ = C.classify r₂
    ↔
    RotationBoundaryEquivalent resolve r₁ r₂

/-! ============================================================
    Compiler-facing checks
============================================================ -/

#check RelationalClassifier
#check ClassifierInvariant
#check FamilyClassifierIndependentWitness
#check FoldedTrivialRotationClassifierWitness
#check ChiralitySpecification
#check ChiralitySpecificationExists

#print axioms identityRotation_not_sensitive_for_classifier
