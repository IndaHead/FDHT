import FDHT_Audit_ArbitraryCollision
import FDHTRotationCore
import FDHTThreadCore
open KernelExprContext

variable {Store : Sort u} {Location : Sort v}

/-! ============================================================
    Verified layers
============================================================ -/

-- base definitions from FDHTRotationCore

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
    Relation-action equivalence
============================================================ -/

def RotationRelationEquivalent
    (resolve : KernelExpr → Store → Location)
    (n : Nat)
    (r₁ r₂ : FoldCompatibleRotation resolve)
    (R : ThreadFamily resolve n → Prop) : Prop :=
  ∀ p : ThreadFamily resolve n,
    R (rotateThreadFamily resolve r₁ p)
    ↔
    R (rotateThreadFamily resolve r₂ p)

def RotationAllRelationsEquivalent
    (resolve : KernelExpr → Store → Location)
    (n : Nat)
    (r₁ r₂ : FoldCompatibleRotation resolve) : Prop :=
  ∀ R : ThreadFamily resolve n → Prop,
    RotationRelationEquivalent resolve n r₁ r₂ R

def FamilyRawActionEqual
    (resolve : KernelExpr → Store → Location)
    (n : Nat)
    (r₁ r₂ : FoldCompatibleRotation resolve) : Prop :=
  ∀ p : ThreadFamily resolve n,
    rotateThreadFamily resolve r₁ p =
    rotateThreadFamily resolve r₂ p

theorem rawFamilyActionEqual_implies_allRelationsEquivalent
    (resolve : KernelExpr → Store → Location)
    (n : Nat)
    (r₁ r₂ : FoldCompatibleRotation resolve)
    (h : FamilyRawActionEqual resolve n r₁ r₂) :
    RotationAllRelationsEquivalent resolve n r₁ r₂ := by
  intro R p
  rw [h p]

theorem allRelationsEquivalent_implies_rawFamilyActionEqual
    (resolve : KernelExpr → Store → Location)
    (n : Nat)
    (r₁ r₂ : FoldCompatibleRotation resolve)
    (h : RotationAllRelationsEquivalent resolve n r₁ r₂) :
    FamilyRawActionEqual resolve n r₁ r₂ := by
  intro p
  let R : ThreadFamily resolve n → Prop :=
    fun x => x = rotateThreadFamily resolve r₁ p
  have hR := h R p
  have hLeft : R (rotateThreadFamily resolve r₁ p) := rfl
  have hRight := hR.mp hLeft
  exact hRight.symm

theorem allRelationsEquivalent_iff_rawFamilyActionEqual
    (resolve : KernelExpr → Store → Location)
    (n : Nat)
    (r₁ r₂ : FoldCompatibleRotation resolve) :
    RotationAllRelationsEquivalent resolve n r₁ r₂
    ↔
    FamilyRawActionEqual resolve n r₁ r₂ := by
  constructor
  · exact allRelationsEquivalent_implies_rawFamilyActionEqual resolve n r₁ r₂
  · exact rawFamilyActionEqual_implies_allRelationsEquivalent resolve n r₁ r₂

/-! ============================================================
    Relation-sensitive witness
============================================================ -/

def RelationSensitiveRotationCollision
    (resolve : KernelExpr → Store → Location)
    (n : Nat) : Prop :=
  ∃ (r₁ r₂ : FoldCompatibleRotation resolve)
    (R : ThreadFamily resolve n → Prop)
    (p : ThreadFamily resolve n),
      FamilyRotationKernel resolve n r₁ r₂ ∧
      (R (rotateThreadFamily resolve r₁ p)
       ≠
       R (rotateThreadFamily resolve r₂ p))

theorem relationSensitiveWitness_refutes_allRelationsEquivalent
    (resolve : KernelExpr → Store → Location)
    (n : Nat)
    (r₁ r₂ : FoldCompatibleRotation resolve)
    (R : ThreadFamily resolve n → Prop)
    (p : ThreadFamily resolve n)
    (hRel :
      R (rotateThreadFamily resolve r₁ p)
      ≠
      R (rotateThreadFamily resolve r₂ p)) :
    ¬ RotationAllRelationsEquivalent resolve n r₁ r₂ := by
  intro hAll
  exact hRel (propext (hAll R p))

/-! ============================================================
    Rotation orbit
============================================================ -/

def SameRotationOrbit
    (resolve : KernelExpr → Store → Location)
    {n : Nat}
    (p q : ThreadFamily resolve n) : Prop :=
  ∃ (r : FoldCompatibleRotation resolve),
    rotateThreadFamily resolve r p = q

theorem SameRotationOrbit_refl
    (resolve : KernelExpr → Store → Location)
    {n : Nat}
    (p : ThreadFamily resolve n) :
    SameRotationOrbit resolve p p := by
  exact ⟨foldCompatibleRotationIdentity resolve, by funext i; rfl⟩

theorem SameRotationOrbit_trans
    (resolve : KernelExpr → Store → Location)
    {n : Nat}
    {p q s : ThreadFamily resolve n}
    (hpq : SameRotationOrbit resolve p q)
    (hqs : SameRotationOrbit resolve q s) :
    SameRotationOrbit resolve p s := by
  rcases hpq with ⟨r₁, hr₁⟩
  rcases hqs with ⟨r₂, hr₂⟩
  exact ⟨foldCompatibleRotationCompose resolve r₂ r₁,
         by rw [← hr₂, ← hr₁]; funext i; rfl⟩

/-! ============================================================
    Relation variation along orbit
============================================================ -/

def RelationVariesAlongRotation
    (resolve : KernelExpr → Store → Location)
    {n : Nat}
    (R : ThreadFamily resolve n → Prop) : Prop :=
  ∃ p q,
    SameRotationOrbit resolve p q ∧
    R p ≠ R q

def FoldedTrivialRotationStep
    (resolve : KernelExpr → Store → Location)
    {n : Nat}
    (p q : ThreadFamily resolve n) : Prop :=
  SameRotationOrbit resolve p q ∧
  ThreadFamilyKernel resolve p q

def RelationChangesAcrossFoldedTrivialRotation
    (resolve : KernelExpr → Store → Location)
    {n : Nat}
    (R : ThreadFamily resolve n → Prop) : Prop :=
  ∃ p q,
    FoldedTrivialRotationStep resolve p q ∧
    R p ≠ R q

/-! ============================================================
    Compiler-facing checks
============================================================ -/

#check rawFamilyActionEqual_implies_allRelationsEquivalent
#check allRelationsEquivalent_implies_rawFamilyActionEqual
#check allRelationsEquivalent_iff_rawFamilyActionEqual
#check relationSensitiveWitness_refutes_allRelationsEquivalent
#check SameRotationOrbit_refl
#check SameRotationOrbit_trans

#print axioms rawFamilyActionEqual_implies_allRelationsEquivalent
#print axioms allRelationsEquivalent_implies_rawFamilyActionEqual
#print axioms allRelationsEquivalent_iff_rawFamilyActionEqual
#print axioms relationSensitiveWitness_refutes_allRelationsEquivalent
#print axioms SameRotationOrbit_refl
#print axioms SameRotationOrbit_trans
