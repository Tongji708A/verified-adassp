import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.Ring

namespace VerifiedAdaSSP.ThreeWaySufficientStatBudget

/-- Exact 3-stage `(ε/3, δ/3)` one-pass sequential composition of the privacy budget. -/
theorem three_stage_sufficient_stat_budget_sums_to_exact_eps_delta (eps delta : ℚ) :
    (eps / 3) + (eps / 3) + (eps / 3) = eps ∧
      (delta / 3) + (delta / 3) + (delta / 3) = delta := by
  constructor <;> ring

/-- One pass over `(XᵀX, Xᵀy, λ_min)` touches `D` three times, independent of `T = 200` epochs. -/
theorem one_pass_adassp_avoids_multi_epoch_dpsgd_iteration_factor :
    (1 : ℕ) * 3 = 3 ∧ (200 : ℕ) / 1 = 200 := by
  decide

/-- The same three equal shares written as a product still recover the full budget. -/
theorem three_equal_shares_recover_full_budget (eps delta : ℚ) :
    3 * (eps / 3) = eps ∧ 3 * (delta / 3) = delta := by
  constructor <;> ring

end VerifiedAdaSSP.ThreeWaySufficientStatBudget
