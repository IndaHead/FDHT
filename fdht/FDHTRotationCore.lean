import FDHT_Audit_ArbitraryCollision
import FDHTThreadCore
open KernelExprContext
universe u v

variable {Store : Sort u} {Location : Sort v}

/-! ============================================================
    Shared rotation core
============================================================ -/

def RotationRespectsFoldKernel
    (resolve : KernelExpr → Store → Location)
    (rotation : List KernelExprContext → List KernelExprContext) : Prop :=
  ∀ xs ys,
    FoldKernel resolve xs ys →
    FoldKernel resolve (rotation xs) (rotation ys)

structure FoldCompatibleRotation
    (resolve : KernelExpr → Store → Location) where
  rotate : List KernelExprContext → List KernelExprContext
  compatible : RotationRespectsFoldKernel resolve rotate

def identityRotation : List KernelExprContext → List KernelExprContext :=
  id

theorem identityRotation_respectsFoldKernel
    (resolve : KernelExpr → Store → Location) :
    RotationRespectsFoldKernel resolve identityRotation := by
  intro xs ys h
  exact h

def foldCompatibleRotationIdentity
    (resolve : KernelExpr → Store → Location) :
    FoldCompatibleRotation resolve where
  rotate := identityRotation
  compatible := identityRotation_respectsFoldKernel resolve

def rotateThreadFamily
    (resolve : KernelExpr → Store → Location)
    {n : Nat}
    (r : FoldCompatibleRotation resolve)
    (p : ThreadFamily resolve n) :
    ThreadFamily resolve n :=
  fun i => r.rotate (p i)
def RotationBoundaryEquivalent
    (resolve : KernelExpr → Store → Location)
    (r₁ r₂ : FoldCompatibleRotation resolve) : Prop :=
  ∀ q : TrajectoryBoundary resolve,
    Quotient.lift
      (s := trajectorySetoid resolve)
      (fun xs => trajectoryProjection resolve (r₁.rotate xs))
      (by
        intro xs ys hEq
        have hKernel : FoldKernel resolve xs ys :=
          (by
            unfold FoldKernel trajectoryProjection toTrajectoryBoundary
            exact Quotient.sound hEq)
        exact r₁.compatible xs ys hKernel)
      q
    =
    Quotient.lift
      (s := trajectorySetoid resolve)
      (fun xs => trajectoryProjection resolve (r₂.rotate xs))
      (by
        intro xs ys hEq
        have hKernel : FoldKernel resolve xs ys :=
          (by
            unfold FoldKernel trajectoryProjection toTrajectoryBoundary
            exact Quotient.sound hEq)
        exact r₂.compatible xs ys hKernel)
      q

def foldCompatibleRotationCompose
    (resolve : KernelExpr → Store → Location)
    (r₁ r₂ : FoldCompatibleRotation resolve) :
    FoldCompatibleRotation resolve where
  rotate := fun xs => r₁.rotate (r₂.rotate xs)
  compatible := by
    intro xs ys h
    exact r₁.compatible (r₂.rotate xs) (r₂.rotate ys)
      (r₂.compatible xs ys h)

def FamilyRotationBoundaryEquivalent
    (resolve : KernelExpr → Store → Location)
    (n : Nat)
    (r₁ r₂ : FoldCompatibleRotation resolve) : Prop :=
  ∀ p : ThreadFamily resolve n,
    projectThreadFamily resolve (rotateThreadFamily resolve r₁ p) =
    projectThreadFamily resolve (rotateThreadFamily resolve r₂ p)

def FamilyRotationKernel
    (resolve : KernelExpr → Store → Location)
    (n : Nat)
    (r₁ r₂ : FoldCompatibleRotation resolve) : Prop :=
  FamilyRotationBoundaryEquivalent resolve n r₁ r₂

def FamilyRotationFaithful
    (resolve : KernelExpr → Store → Location)
    (n : Nat) : Prop :=
  ∀ r₁ r₂ : FoldCompatibleRotation resolve,
    FamilyRotationKernel resolve n r₁ r₂ →
    r₁.rotate = r₂.rotate

def FamilyRotationCollision
    (resolve : KernelExpr → Store → Location)
    (n : Nat) : Prop :=
  ∃ r₁ r₂ : FoldCompatibleRotation resolve,
    r₁.rotate ≠ r₂.rotate ∧
    FamilyRotationKernel resolve n r₁ r₂

theorem singleBoundaryEquivalent_implies_familyKernel
    (resolve : KernelExpr → Store → Location)
    (n : Nat)
    (r₁ r₂ : FoldCompatibleRotation resolve)
    (h : RotationBoundaryEquivalent resolve r₁ r₂) :
    FamilyRotationKernel resolve n r₁ r₂ := by
  intro p
  funext i
  show trajectoryProjection resolve (r₁.rotate (p i)) =
       trajectoryProjection resolve (r₂.rotate (p i))
  exact h (trajectoryProjection resolve (p i))
