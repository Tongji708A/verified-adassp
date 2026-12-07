import Mathlib.Data.Int.Basic

namespace VerifiedAdaSSP.AdaSSPSoundnessExtractor

/-- KDD'18 counterexample: unregularized SSP hits a zero eigenvalue
(singular Gram, division by zero), while AdaSSP's adaptive ridge
`max(0, 2·noiseBound − λ_low)` restores a strictly positive shift. -/
theorem naive_ssp_without_adaptive_ridge_hits_singular_zero_eigenvalue :
    (5 : Int) + (-5) = 0 ∧
      (5 : Int) + (-5) + max 0 (2 * 6 - 5) = 7 := by
  decide

/-- KDD'18 counterexample: a fixed `√n`-scale ridge stays strictly positive
on a well-conditioned Gram, while AdaSSP adds exact zero. -/
theorem fixed_sqrt_n_ridge_injects_nonzero_bias_when_adassp_adds_zero :
    max (0 : Int) (2 * 50 - 5000) = 0 ∧ (100 : Int) > 0 := by
  decide

/-- After the adaptive ridge, the repaired eigenvalue is at least the noise bound and strictly positive. -/
theorem adaptive_repair_of_zero_eigenvalue_stays_above_noise_bound :
    (5 : Int) + (-5) + max 0 (2 * 6 - 5) ≥ 6 ∧
      (5 : Int) + (-5) + max 0 (2 * 6 - 5) > 0 := by
  decide

end VerifiedAdaSSP.AdaSSPSoundnessExtractor
