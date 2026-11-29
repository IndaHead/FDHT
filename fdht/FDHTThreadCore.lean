import FDHT_Audit_ArbitraryCollision
open KernelExprContext
universe u v

variable {Store : Sort u} {Location : Sort v}

/-! ============================================================
    Shared thread core
============================================================ -/

def ThreadFamily
    (resolve : KernelExpr → Store → Location)
    (n : Nat) :=
  Fin n → List KernelExprContext

def projectThreadFamily
    (resolve : KernelExpr → Store → Location)
    {n : Nat}
    (p : ThreadFamily resolve n) :
    Fin n → TrajectoryBoundary resolve :=
  fun i => trajectoryProjection resolve (p i)

def ThreadFamilyKernel
    (resolve : KernelExpr → Store → Location)
    {n : Nat}
    (p q : ThreadFamily resolve n) : Prop :=
  projectThreadFamily resolve p =
  projectThreadFamily resolve q

structure ThreadPair
    (resolve : KernelExpr → Store → Location) where
  left  : List KernelExprContext
  right : List KernelExprContext

structure ThreadPermutation (n : Nat) where
  toFun : Fin n → Fin n
  invFun : Fin n → Fin n
  left_inv : ∀ i, invFun (toFun i) = i
  right_inv : ∀ i, toFun (invFun i) = i

def projectThreadPair
    (resolve : KernelExpr → Store → Location) :
    ThreadPair resolve →
    TrajectoryBoundary resolve ×
      TrajectoryBoundary resolve
  | p =>
      (trajectoryProjection resolve p.left,
       trajectoryProjection resolve p.right)

def ThreadPairKernel
    (resolve : KernelExpr → Store → Location)
    (p q : ThreadPair resolve) : Prop :=
  projectThreadPair resolve p =
  projectThreadPair resolve q

def FactorsThroughProjections
    (resolve : KernelExpr → Store → Location)
    (R : ThreadPair resolve → Prop) : Prop :=
  ∀ p q : ThreadPair resolve,
    ThreadPairKernel resolve p q →
    R p = R q

def identityThreadPermutation (n : Nat) : ThreadPermutation n where
  toFun := fun i => i
  invFun := fun i => i
  left_inv := fun _ => rfl
  right_inv := fun _ => rfl

def reindexThreadFamily
    (resolve : KernelExpr → Store → Location)
    {n : Nat}
    (σ : Fin n → Fin n)
    (p : ThreadFamily resolve n) :
    ThreadFamily resolve n :=
  fun i => p (σ i)

def composeThreadPermutation
    {n : Nat}
    (π₁ π₂ : ThreadPermutation n) :
    ThreadPermutation n where
  toFun := fun i => π₁.toFun (π₂.toFun i)
  invFun := fun i => π₂.invFun (π₁.invFun i)
  left_inv := fun i => by rw [π₁.left_inv, π₂.left_inv]
  right_inv := fun i => by rw [π₂.right_inv, π₁.right_inv]

def permuteThreadFamily
    (resolve : KernelExpr → Store → Location)
    {n : Nat}
    (π : ThreadPermutation n)
    (p : ThreadFamily resolve n) :
    ThreadFamily resolve n :=
  reindexThreadFamily resolve π.toFun p

theorem factorsThroughProjections_iff_kernel_invariant
    (resolve : KernelExpr → Store → Location)
    (R : ThreadPair resolve → Prop) :
    FactorsThroughProjections resolve R
    ↔
    ∀ p q : ThreadPair resolve,
      ThreadPairKernel resolve p q →
      R p = R q := by
  rfl

theorem rawRelation_independent_of_witness
    (resolve : KernelExpr → Store → Location)
    (R : ThreadPair resolve → Prop)
    (p q : ThreadPair resolve)
    (hWitness :
      ThreadPairKernel resolve p q ∧
      R p ≠ R q) :
    ¬ FactorsThroughProjections resolve R := by
  intro hFactor
  have hInvariant :=
    (factorsThroughProjections_iff_kernel_invariant
      resolve R).mp hFactor
  have hEq : R p = R q :=
    hInvariant p q hWitness.1
  exact hWitness.2 hEq
