import FDHT_Audit_ArbitraryCollision
import FDHTThreadCore
import FDHTRotationCore
open KernelExprContext

variable {Store : Sort u} {Location : Sort v}

/-! ============================================================
    Verified single-thread and family layers
============================================================ -/

-- RotationRespectsFoldKernel from FDHTRotationCore

-- FoldCompatibleRotation from FDHTRotationCore

-- identityRotation from FDHTRotationCore

-- identityRotation_respectsFoldKernel from FDHTRotationCore

-- foldCompatibleRotationIdentity from FDHTRotationCore

-- foldCompatibleRotationCompose from FDHTRotationCore

-- ThreadFamily from FDHTThreadCore

-- projectThreadFamily from FDHTThreadCore

-- ThreadFamilyKernel from FDHTThreadCore

-- rotateThreadFamily from FDHTRotationCore

-- FamilyRotationBoundaryEquivalent from FDHTRotationCore

-- FamilyRotationKernel from FDHTRotationCore

/-! ============================================================
    Raw rotation equality
============================================================ -/

def RawRotationEqual
    (resolve : KernelExpr → Store → Location)
    (r₁ r₂ : FoldCompatibleRotation resolve) : Prop :=
  r₁.rotate = r₂.rotate

theorem rawRotationEqual_implies_familyKernel
    (resolve : KernelExpr → Store → Location)
    (n : Nat)
    (r₁ r₂ : FoldCompatibleRotation resolve)
    (h : RawRotationEqual resolve r₁ r₂) :
    FamilyRotationKernel resolve n r₁ r₂ := by
  intro p
  funext i
  show trajectoryProjection resolve (r₁.rotate (p i)) =
       trajectoryProjection resolve (r₂.rotate (p i))
  rw [h]

/-! ============================================================
    Family rotation faithfulness
============================================================ -/

-- FamilyRotationFaithful from FDHTRotationCore

/-! ============================================================
    Family rotation collision
============================================================ -/

-- FamilyRotationCollision from FDHTRotationCore

theorem familyRotationCollision_implies_not_faithful
    (resolve : KernelExpr → Store → Location)
    (n : Nat)
    (h : FamilyRotationCollision resolve n) :
    ¬ FamilyRotationFaithful resolve n := by
  intro hFaithful
  rcases h with ⟨r₁, r₂, hNe, hKernel⟩
  exact hNe (hFaithful r₁ r₂ hKernel)

/-! ============================================================
    Single-thread versus family observation
============================================================ -/

-- RotationBoundaryEquivalent from FDHTRotationCore


-- singleBoundaryEquivalent_implies_familyKernel from FDHTRotationCore

/-! ============================================================
    Zero-arity behaviour
============================================================ -/

theorem familyKernel_zero_vacuous
    (resolve : KernelExpr → Store → Location)
    (r₁ r₂ : FoldCompatibleRotation resolve) :
    FamilyRotationKernel resolve 0 r₁ r₂ := by
  intro p
  funext i
  exact Fin.elim0 i

/-! ============================================================
    Relation transport
============================================================ -/

def RelationTransportedByRotation
    (resolve : KernelExpr → Store → Location)
    {n : Nat}
    (r : FoldCompatibleRotation resolve)
    (R : ThreadFamily resolve n → Prop) :
    ThreadFamily resolve n → Prop :=
  fun p => R (rotateThreadFamily resolve r p)

theorem relationTransport_compose
    (resolve : KernelExpr → Store → Location)
    {n : Nat}
    (r₁ r₂ : FoldCompatibleRotation resolve)
    (R : ThreadFamily resolve n → Prop)
    (p : ThreadFamily resolve n) :
    RelationTransportedByRotation resolve
      (foldCompatibleRotationCompose resolve r₁ r₂) R p
    ↔
    RelationTransportedByRotation resolve r₂
      (RelationTransportedByRotation resolve r₁ R) p := by
  rfl

/-! ============================================================
    Countermodel witness predicates
============================================================ -/

def RawDistinctFoldedEqual
    (resolve : KernelExpr → Store → Location)
    (n : Nat) : Prop :=
  ∃ r₁ r₂ : FoldCompatibleRotation resolve,
    r₁.rotate ≠ r₂.rotate ∧
    FamilyRotationKernel resolve n r₁ r₂

def DifferentFoldedActions
    (resolve : KernelExpr → Store → Location)
    (n : Nat) : Prop :=
  ∃ r₁ r₂ : FoldCompatibleRotation resolve,
    ¬ FamilyRotationKernel resolve n r₁ r₂

def RelationTransformedDifferently
    (resolve : KernelExpr → Store → Location)
    {n : Nat}
    (r₁ r₂ : FoldCompatibleRotation resolve) : Prop :=
  ∃ (R : ThreadFamily resolve n → Prop) (p : ThreadFamily resolve n),
    R (rotateThreadFamily resolve r₁ p)
    ≠
    R (rotateThreadFamily resolve r₂ p)

/-! ============================================================
    Compiler-facing checks
============================================================ -/

#check rawRotationEqual_implies_familyKernel
#check familyRotationCollision_implies_not_faithful
#check singleBoundaryEquivalent_implies_familyKernel
#check familyKernel_zero_vacuous
#check relationTransport_compose

#print axioms rawRotationEqual_implies_familyKernel
#print axioms familyRotationCollision_implies_not_faithful
#print axioms singleBoundaryEquivalent_implies_familyKernel
#print axioms familyKernel_zero_vacuous
#print axioms relationTransport_compose
