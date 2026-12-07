import Mathlib.Data.Int.Basic

namespace VerifiedAdaSSP.AdaptiveRidgePDGuarantee

/-- Adaptive ridge `λ_ada = max(0, 2·noiseBound − λ_low)` on the private Gram lower bound. -/
def adaRidge (noiseBound lamLow : Int) : Int := max 0 (2 * noiseBound - lamLow)

/-- `XᵀX + E₁ + λ_ada I` stays at least `noiseBound` above zero, hence strictly positive definite. -/
theorem adaptive_ridge_guarantees_strictly_positive_minimum_eigenvalue
    (noiseBound lamLow lamTrue eMin : Int)
    (hNoise : noiseBound > 0)
    (hLam : lamTrue ≥ lamLow)
    (hE : eMin ≥ -noiseBound) :
    lamTrue + eMin + adaRidge noiseBound lamLow ≥ noiseBound ∧
      lamTrue + eMin + adaRidge noiseBound lamLow > 0 := by
  unfold adaRidge
  omega

/-- A well-conditioned Gram (`λ_low ≥ 2·noiseBound`) sets the adaptive ridge to exact zero. -/
theorem well_conditioned_gram_sets_adaptive_ridge_to_exact_zero
    (noiseBound lamLow : Int)
    (h : lamLow ≥ 2 * noiseBound) :
    adaRidge noiseBound lamLow = 0 := by
  unfold adaRidge
  omega

/-- Adaptive ridge never goes negative: it is `max(0, 2·noiseBound − λ_low)`. -/
theorem adaptive_ridge_nonnegative (noiseBound lamLow : Int) :
    adaRidge noiseBound lamLow ≥ 0 := by
  unfold adaRidge
  omega

end VerifiedAdaSSP.AdaptiveRidgePDGuarantee
