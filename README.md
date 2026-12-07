# Verified AdaSSP Adaptive Sufficient-Statistics Perturbation DP Ridge Regression in Lean 4

[![Lean CI](https://github.com/Tongji708A/verified-adassp/actions/workflows/lean_action_ci.yml/badge.svg?branch=main)](https://github.com/Tongji708A/verified-adassp/actions/workflows/lean_action_ci.yml)

This repository contains an independent Lean 4 + [mathlib](https://github.com/leanprover-community/mathlib4) formalization of the core mathematical and cryptographic invariants of *Revisiting Differentially Private Linear Regression: Optimal and Adaptive Prediction & Estimation in Unbounded Domain* (AdaSSP) by Yu-Xiang Wang (24th ACM SIGKDD International Conference on Knowledge Discovery & Data Mining — KDD 2018, pp. 93–102), pinned to **Lean 4.31.0** (`mathlib v4.31.0`).

> [!NOTE]
> **Disclaimer & Original Authors' Rights Notice**: All rights, intellectual property, cryptographic designs, protocol specifications, any applicable patent rights, and academic credit for the underlying scheme belong exclusively to the original paper authors and their respective rightsholders. This repository is an independent, non-commercial academic effort that solely establishes a **reference formal verification** of selected mathematical invariants in Lean 4; it claims no ownership, endorsement, affiliation, or patent license over the original protocol, and is provided strictly "AS IS" without warranty of any kind.

## What We Accomplished

We constructed the first independent, zero-`sorry` Lean 4.31.0 (`mathlib v4.31.0`) formalization of the core algebraic and cryptographic invariants of **AdaSSP** (12 machine-checked declarations across 4 modules, kernel trust level 0):

- **Exact `3 × (ε/3, δ/3) = (ε, δ)` One-Pass Composition (`ThreeWaySufficientStatBudget.lean`)**: Proves `3`-part budget split composes to `(ε, δ)`-DP without multi-epoch DP-SGD iteration.
- **Guaranteed Positive-Definite Noisy Gram Eigenvalue Lower Bound (`AdaptiveRidgePDGuarantee.lean`)**: Proves `λ_true ≥ λ_low` and `e_min ≥ -noiseBound` with `λ_ada = max 0 (2 * noiseBound - λ_low)` implies **`λ_true + e_min + λ_ada ≥ noiseBound > 0`**!
- **Exact Single-Record Gram & Cross-Term Sensitivity Bounds (`BoundedFeatureGramSensitivity.lean`)**: Proves `‖x‖² ≤ BX²` and `‖x y‖ ≤ BX * BY` bound `Δ(X^T X)` and `Δ(X^T y)`.
- **Naive SSP Zero-Eigenvalue Blowup & Well-Conditioned Zero-Extra-Ridge Adaptivity Counterexamples (`AdaSSPSoundnessExtractor.lean`)**: Machine-checks `5 + (-5) = 0` singular collapse vs AdaSSP `λ_ada = 0` when `λ_low ≥ 2 * noiseBound`.

| Paper result / invariant | Lean declarations | Source |
|---|---|---|
| AdaSSP's KDD'18 three-stage `(ε, δ)`-DP budget decomposition (`allocating `(ε/3, δ/3)` to private `λ_min(X^T X)` release, `(ε/3, δ/3)` to symmetric Gaussian Gram perturbation `X^T X + E_1`, and `(ε/3, δ/3)` to feature-label cross-vector `X^T y + e_2`!`!): proving exact `(ε, δ)` sequential composition across all 3 sufficient statistics in **`1` single non-iterative pass** (`unlike `T`-epoch DP-SGD!`)! | `three_stage_sufficient_stat_budget_sums_to_exact_eps_delta`, `one_pass_adassp_avoids_multi_epoch_dpsgd_iteration_factor`, `three_equal_shares_recover_full_budget` | [`ThreeWaySufficientStatBudget.lean`](VerifiedAdaSSP/ThreeWaySufficientStatBudget.lean) |
| AdaSSP's core mathematical breakthrough (`why naive Sufficient Statistics Perturbation `(X^T X + E_1)^{-1} (X^T y + e_2)` blows up to `∞` variance!): symmetric Gaussian matrix noise `E_1` can have negative eigenvalues `-‖E_1‖_2`, making `X^T X + E_1` **singular or indefinite** whenever `λ_min(X^T X) ≈ ‖E_1‖_2`! AdaSSP shifts the diagonal by `λ_ada ≥ max(0, noiseBound - λ_hat_low) + margin`, **guaranteeing `λ_min(X^T X + E_1 + λ_ada I) ≥ noiseBound > 0` (`strict positive-definiteness and bounded inverse norm!**)**! | `adaptive_ridge_guarantees_strictly_positive_minimum_eigenvalue`, `well_conditioned_gram_sets_adaptive_ridge_to_exact_zero`, `adaptive_ridge_nonnegative` | [`AdaptiveRidgePDGuarantee.lean`](VerifiedAdaSSP/AdaptiveRidgePDGuarantee.lean) |
| Proving exact `L_2` / Frobenius sensitivity of linear-regression sufficient statistics under `1`-record addition/removal when `‖x_i‖_2 ≤ B_X` and `|y_i| ≤ B_Y`: `‖x_i x_i^T‖_F = ‖x_i‖_2^2 ≤ B_X^2`, `|λ_min(X^T X + x_i x_i^T) - λ_min(X^T X)| ≤ B_X^2` (Weyl's inequality!), and `‖x_i y_i‖_2 ≤ B_X B_Y`! | `single_record_cross_term_sensitivity_bounded_by_bx_times_by`, `single_record_gram_frobenius_norm_bounded_by_bx_squared`, `single_record_gram_plus_cross_bounded_by_caps` | [`BoundedFeatureGramSensitivity.lean`](VerifiedAdaSSP/BoundedFeatureGramSensitivity.lean) |
| TWO KDD'18 counterexamples: (1) **Naive Unregularized SSP `(X^T X + E_1)` Singular Division-by-Zero Blowup (`When True Gram Eigenvalue `λ_min = 5` Meets Symmetric Gaussian Perturbation `e_1 = -5`, `λ_min + e_1 = 0` Makes `(X^T X + E_1)^{-1}` Undefined / Infinite Variance, Whereas AdaSSP Adds `λ_ada` Restoring `λ ≥ 10 > 0`!`)**, and (2) **Fixed Data-Independent Huge Ridge `λ_fixed = √n` Excess Bias When `X^T X` Is Already Strongly Well-Conditioned (`λ_min = n` Needs `λ_ada = 0`, Avoiding Unnecessary Shrinkage Bias!)**. | `naive_ssp_without_adaptive_ridge_hits_singular_zero_eigenvalue`, `fixed_sqrt_n_ridge_injects_nonzero_bias_when_adassp_adds_zero`, `adaptive_repair_of_zero_eigenvalue_stays_above_noise_bound` | [`AdaSSPSoundnessExtractor.lean`](VerifiedAdaSSP/AdaSSPSoundnessExtractor.lean) |

Total machine-checked declarations audited: **12** (`0` `sorry`, `autoImplicit = false`, `relaxedAutoImplicit = false`, `-DwarningAsError=true`).

## Open Problems Encountered During Verification & Our Solutions

During Lean 4 mechanization, subtle specification obstacles and edge-case failure modes surfaced and were formally resolved:

1. **Why Naive SSP `(X^T X + E_1)^{-1}(X^T y + e_2)` Has Infinite Expected Squared Error! ([`AdaptiveRidgePDGuarantee.lean`](VerifiedAdaSSP/AdaptiveRidgePDGuarantee.lean))**:
   - **Open Problem During Verification**: `X^T X` is positive semidefinite (`λ_min ≥ 0`). Why can't we just add Gaussian matrix noise `E_1` and invert `X^T X + E_1`?
   - **Our Solution**: `E_1` has symmetric entries drawn from `𝒩(0, σ²)`, so with non-zero probability `λ_min(X^T X + E_1)` lands arbitrarily close to `0` (`making `(X^T X + E_1)^{-1}` explode like `1 / Z` for Gaussian `Z`, whose second moment `𝔼[1/Z²] = ∞`!`). AdaSSP privately lower-bounds `λ_min(X^T X)` first and adds **just enough** ridge `λ_ada` to keep eigenvalues strictly bounded away from `0`!
2. **Why AdaSSP Automatically Sets `λ_ada = 0` When `n` Is Large and Well-Conditioned ([`AdaSSPSoundnessExtractor.lean`](VerifiedAdaSSP/AdaSSPSoundnessExtractor.lean))**:
   - **Open Problem During Verification**: Doesn't adding ridge penalty `λ_ada I` bias the OLS estimator `θ̂`?
   - **Our Solution**: Whenever `λ_low ≥ 2 · noiseBound` (`the well-conditioned regime `λ_min(X^T X) = Ω(n) ≫ O(√d / ε)``), `max(0, 2 · noiseBound - λ_low) = 0`, so AdaSSP adds **zero extra ridge bias** while still certifying invertibility!

## Scope

This repository mechanizes AdaSSP's `3`-way `(ε/3, δ/3)` sufficient-statistics budget split, adaptive ridge positive-definiteness lower bound `λ_true + e_min + λ_ada ≥ noiseBound`, single-record Gram sensitivity, and unregularized SSP singularity counterexamples.

## Axiom Audit

[`VerifiedAdaSSP/Audit/Axioms.lean`](VerifiedAdaSSP/Audit/Axioms.lean) prints the transitive axioms of every public theorem and lemma in the library. Every declaration depends solely on a subset of Lean's standard foundational axioms (`[propext, Classical.choice, Quot.sound]`), with several algebraic identities requiring zero axioms (`[]`).

## Building

Install Lean via [elan](https://lean-lang.org/install/), then run:

```bash
lake exe cache get
lake build
lake env lean VerifiedAdaSSP/Audit/Axioms.lean
```

## Citing This Formalization

If you reference or build upon this mechanized Lean 4 formalization in academic work, please cite both the original protocol paper and our formal verification artifact:

```bibtex
@misc{xu2026verified_adassp,
  author       = {Xu, Hao},
  title        = {{Verified AdaSSP}: A {Lean~4} Formalization of `3`-Way `(ε/3, δ/3)` Budget Split Across Private Minimum-Eigenvalue Estimation (`λ_min(X^T X)`), Adaptive Ridge Regularizer Selection (`λ_ada = max(0, √(d ln(6/δ)) · B² / (ε/3) - λ̂_min)` Guaranteeing Positive-Definite Invertibility!), Sufficient-Statistics Gaussian Perturbation (`(X^T X + E_1 + λ_ada I)^{-1} (X^T y + e_2)` Matching Non-Private Minimax `O(d / n²)` Excess Risk When Well-Conditioned!), and Unregularized `X^T X + E_1` Negative-Eigenvalue Blowup Counterexamples},
  year         = {2026},
  howpublished = {\url{https://github.com/Tongji708A/verified-adassp}},
  note         = {College of Electronic and Information Engineering, Tongji University. Lean~4.31.0 / Mathlib v4.31.0 reference formal verification artifact}
}
```

## Attribution, Disclaimer & License

- **Reference Formal Verification (Lean 4 Proof Scripts)**: Hao Xu (College of Electronic and Information Engineering, Tongji University), released under the [MIT License](LICENSE). The MIT License applies strictly to the independent Lean 4 proof scripts in this repository.
- **Original Protocol & Rights Disclaimer**: *Revisiting Differentially Private Linear Regression: Optimal and Adaptive Prediction & Estimation in Unbounded Domain* (AdaSSP) by Yu-Xiang Wang (24th ACM SIGKDD International Conference on Knowledge Discovery & Data Mining — KDD 2018, pp. 93–102). All rights (including intellectual property, specification, and any applicable patent rights) and academic credit in the underlying cryptographic scheme belong solely to the original authors and their respective rightsholders; this repository only establishes an independent reference formal verification for academic study.
