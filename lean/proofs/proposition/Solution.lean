-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Quantum.Measurements.FewerEffectsOrthogonalityRefutation

open scoped BigOperators ComplexOrder MatrixOrder

open D5.S3.Quantum.Measurements.FewerEffectsOrthogonalityRefutation in
theorem wishpool_disproof : ¬ wishpool_target_prop := by
  simpa only [wishpool_target_prop, claim,
    LiuDeBrotaFewerEffects.IsPOVMWith, IsPOVMWith,
    LiuDeBrotaFewerEffects.construction, construction,
    LiuDeBrotaFewerEffects.orthogonality, orthogonality,
    LiuDeBrotaFewerEffects.gram, gram,
    D5.S3.Quantum.GeneralizedFidelity.fidelity,
    D5.S3.Quantum.RandomCircuits.CHaarConcatenationNonmonotone.hsNormSq,
    CFC.sqrt_one, one_mul, mul_one, inv_one] using result
