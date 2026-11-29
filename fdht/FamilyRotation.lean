import FDHT_Audit_ArbitraryCollision
import FDHTRotationCore
import FDHTThreadCore
open KernelExprContext

variable {Store : Sort u} {Location : Sort v}

/-! ============================================================
    Single-thread rotation layer
============================================================ -/

-- base definitions from FDHTRotationCore

-- identityRotation_respectsFoldKernel from FDHTRotationCore

-- foldCompatibleRotationIdentity from FDHTRotationCore

/-! ============================================================
    ThreadFamily layer
============================================================ -/

-- ThreadFamily from FDHTThreadCore

-- projectThreadFamily from FDHTThreadCore

-- ThreadFamilyKernel from FDHTThreadCore

/-! ============================================================
    Componentwise family rotation
============================================================ -/

-- rotateThreadFamily from FDHTRotationCore

theorem rotateThreadFamily_apply
    (resolve : KernelExpr → Store → Location)
    {n : Nat}
    (r : FoldCompatibleRotation resolve)
    (p : ThreadFamily resolve n)
    (i : Fin n) :
    rotateThreadFamily resolve r p i =
    r.rotate (p i) := by
  rfl

/-! ============================================================
    Kernel compatibility
============================================================ -/

theorem rotateThreadFamily_respects_kernel
    (resolve : KernelExpr → Store → Location)
    {n : Nat}
    (r : FoldCompatibleRotation resolve)
    {p q : ThreadFamily resolve n}
    (h : ThreadFamilyKernel resolve p q) :
    ThreadFamilyKernel resolve
      (rotateThreadFamily resolve r p)
      (rotateThreadFamily resolve r q) := by
  unfold ThreadFamilyKernel projectThreadFamily rotateThreadFamily at *
  funext i
  have hProj : trajectoryProjection resolve (p i) = trajectoryProjection resolve (q i) :=
    congrFun h i
  exact r.compatible (p i) (q i) hProj

/-! ============================================================
    Identity family rotation
============================================================ -/

theorem identityFamilyRotation_is_id
    (resolve : KernelExpr → Store → Location)
    {n : Nat}
    (p : ThreadFamily resolve n) :
    rotateThreadFamily resolve (foldCompatibleRotationIdentity resolve) p
    =
    p := by
  funext i
  rfl

/-! ============================================================
    Family rotation composition
============================================================ -/

-- foldCompatibleRotationCompose from FDHTRotationCore

theorem familyRotation_compose
    (resolve : KernelExpr → Store → Location)
    {n : Nat}
    (r₁ r₂ : FoldCompatibleRotation resolve)
    (p : ThreadFamily resolve n) :
    rotateThreadFamily resolve
      (foldCompatibleRotationCompose resolve r₁ r₂) p
    =
    rotateThreadFamily resolve r₁
      (rotateThreadFamily resolve r₂ p) := by
  funext i
  rfl

/-! ============================================================
    Family rotation boundary equivalence
============================================================ -/

-- FamilyRotationBoundaryEquivalent from FDHTRotationCore

theorem rawFamilyRotationEquality_implies_boundaryEquivalent
    (resolve : KernelExpr → Store → Location)
    (n : Nat)
    (r₁ r₂ : FoldCompatibleRotation resolve)
    (h : r₁.rotate = r₂.rotate) :
    FamilyRotationBoundaryEquivalent resolve n r₁ r₂ := by
  intro p
  funext i
  show trajectoryProjection resolve (r₁.rotate (p i)) =
       trajectoryProjection resolve (r₂.rotate (p i))
  rw [h]

/-! ============================================================
    Family rotation kernel
============================================================ -/

-- FamilyRotationKernel from FDHTRotationCore

theorem FamilyRotationKernel_refl
    (resolve : KernelExpr → Store → Location)
    (n : Nat)
    (r : FoldCompatibleRotation resolve) :
    FamilyRotationKernel resolve n r r := by
  intro p
  rfl

theorem FamilyRotationKernel_symm
    (resolve : KernelExpr → Store → Location)
    (n : Nat)
    {r₁ r₂ : FoldCompatibleRotation resolve}
    (h : FamilyRotationKernel resolve n r₁ r₂) :
    FamilyRotationKernel resolve n r₂ r₁ := by
  intro p
  exact (h p).symm

theorem FamilyRotationKernel_trans
    (resolve : KernelExpr → Store → Location)
    (n : Nat)
    {r₁ r₂ r₃ : FoldCompatibleRotation resolve}
    (h12 : FamilyRotationKernel resolve n r₁ r₂)
    (h23 : FamilyRotationKernel resolve n r₂ r₃) :
    FamilyRotationKernel resolve n r₁ r₃ := by
  intro p
  exact (h12 p).trans (h23 p)

/-! ============================================================
    Compiler-facing checks
============================================================ -/

#check rotateThreadFamily
#check rotateThreadFamily_apply
#check rotateThreadFamily_respects_kernel
#check identityFamilyRotation_is_id
#check familyRotation_compose
#check FamilyRotationKernel_refl
#check FamilyRotationKernel_symm
#check FamilyRotationKernel_trans

#print axioms rotateThreadFamily_respects_kernel
#print axioms identityFamilyRotation_is_id
#print axioms familyRotation_compose
#print axioms FamilyRotationKernel_refl
#print axioms FamilyRotationKernel_symm
#print axioms FamilyRotationKernel_trans
