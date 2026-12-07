import Mathlib.Tactic.Ring

namespace VerifiedAdaSSP.BoundedFeatureGramSensitivity

/-- A single feature–label cross term is bounded by the product of the two norm caps. -/
theorem single_record_cross_term_sensitivity_bounded_by_bx_times_by
    (normX bx normY by_ : ℕ) (h1 : normX ≤ bx) (h2 : normY ≤ by_) :
    normX * normY ≤ bx * by_ := by
  exact Nat.mul_le_mul h1 h2

/-- The Gram contribution of one record is bounded by the square of its feature-norm cap. -/
theorem single_record_gram_frobenius_norm_bounded_by_bx_squared
    (normX bx : ℕ) (h : normX ≤ bx) :
    normX * normX ≤ bx * bx := by
  exact Nat.mul_le_mul h h

/-- One record's Gram term plus its feature–label cross term stays under the sum of the caps. -/
theorem single_record_gram_plus_cross_bounded_by_caps
    (normX bx normY by_ : ℕ) (h1 : normX ≤ bx) (h2 : normY ≤ by_) :
    normX * normX + normX * normY ≤ bx * bx + bx * by_ := by
  exact Nat.add_le_add (Nat.mul_le_mul h1 h1) (Nat.mul_le_mul h1 h2)

end VerifiedAdaSSP.BoundedFeatureGramSensitivity
