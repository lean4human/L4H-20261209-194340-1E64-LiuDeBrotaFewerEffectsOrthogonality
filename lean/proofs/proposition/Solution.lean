-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Quantum.Measurements.FewerEffectsOrthogonalityRefutation

open scoped BigOperators ComplexOrder MatrixOrder
open D5.S3.Quantum.Measurements.FewerEffectsOrthogonalityRefutation

-- At the identity reference, upstream fidelity is the trace of the product of square roots.
private theorem gram_eq_frozen {n d : ℕ}
    (f : Fin n → Matrix (Fin d) (Fin d) ℂ) :
    gram f = LiuDeBrotaFewerEffects.gram f := by
  ext i j <;>
    simp only [gram, LiuDeBrotaFewerEffects.gram,
      D5.S3.Quantum.GeneralizedFidelity.fidelity, CFC.sqrt_one, one_mul, mul_one, inv_one]

private theorem orthogonality_eq_frozen {n d : ℕ}
    (f : Fin n → Matrix (Fin d) (Fin d) ℂ) :
    orthogonality f = LiuDeBrotaFewerEffects.orthogonality f := by
  change (∑ i, ∑ j, Complex.normSq ((gram f - 1) i j)) =
    (∑ i, ∑ j, Complex.normSq ((LiuDeBrotaFewerEffects.gram f - 1) i j))
  rw [gram_eq_frozen]

/-- The refutation at TrureTuring revision 5f1bb01d92f79c036c93b564d2a7931573620ef4
applied to the frozen target of L4H-20261209-194340-1E64-LiuDeBrotaFewerEffectsOrthogonality. -/
theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  apply result
  intro n d hn hnd f hf
  change LiuDeBrotaFewerEffects.IsPOVMWith n d f at hf
  simp only [orthogonality_eq_frozen]
  exact h n d hn hnd f hf
