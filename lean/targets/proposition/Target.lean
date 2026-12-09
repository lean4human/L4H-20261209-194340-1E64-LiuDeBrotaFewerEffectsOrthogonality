import Mathlib

open scoped BigOperators ComplexOrder MatrixOrder

/-- Gram matrix of the positive square roots of the effects, from equation (19). -/
noncomputable def LiuDeBrotaFewerEffects.gram {n d : ℕ}
    (f : Fin n → Matrix (Fin d) (Fin d) ℂ) : Matrix (Fin n) (Fin n) ℂ :=
  fun i j => Matrix.trace (CFC.sqrt (f i) * CFC.sqrt (f j))

/-- The squared Frobenius distance from the identity, from equation (20). -/
noncomputable def LiuDeBrotaFewerEffects.orthogonality {n d : ℕ}
    (f : Fin n → Matrix (Fin d) (Fin d) ℂ) : ℝ :=
  ∑ i, ∑ j, Complex.normSq ((LiuDeBrotaFewerEffects.gram f - 1) i j)

/-- Exactly n indexed nonzero positive semidefinite effects summing to the identity. -/
def LiuDeBrotaFewerEffects.IsPOVMWith (n d : ℕ)
    (f : Fin n → Matrix (Fin d) (Fin d) ℂ) : Prop :=
  (∀ i, (f i).PosSemidef ∧ f i ≠ 0) ∧ ∑ i, f i = 1

/-- The disjoint coordinate projectors in (C1)–(C2).
The first n - 1 blocks have size d / n and the last contains the remaining coordinates. -/
noncomputable def LiuDeBrotaFewerEffects.construction (n d : ℕ) :
    Fin n → Matrix (Fin d) (Fin d) ℂ :=
  fun i => Matrix.diagonal fun k =>
    if i.val * (d / n) ≤ k.val ∧
        k.val < (if i.val < n - 1 then (i.val + 1) * (d / n) else d)
    then 1 else 0

/-- Liu–DeBrota, arXiv:2105.02074v2, Appendix C.1, Conjecture 2. -/
def wishpool_target_prop : Prop :=
  ∀ n d : ℕ, 0 < n → n < d →
    ∀ f : Fin n → Matrix (Fin d) (Fin d) ℂ,
      LiuDeBrotaFewerEffects.IsPOVMWith n d f →
        LiuDeBrotaFewerEffects.orthogonality
          (LiuDeBrotaFewerEffects.construction n d) ≤
        LiuDeBrotaFewerEffects.orthogonality f
