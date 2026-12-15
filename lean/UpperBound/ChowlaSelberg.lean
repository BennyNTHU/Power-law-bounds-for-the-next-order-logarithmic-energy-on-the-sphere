import EquianharmonicPeriod
import UpperBound.RBStrain

/-!
# Paper 2, node D2: `H_CS` from Chandler's hexagonal eta value

`RouteB.Strain.HCS` is the statement `ψ(β₀) = C_BHS/2`, with `β₀ = √3/2`. It is Chowla–Selberg at
`e^{iπ/3}`. Until now the upper bound `RBUpperAssembly.upper_explicit` took it as a hypothesis.

Chandler's vendored project (`Vendor/Chandler`, standard axioms) proves:
* `log_norm_eta` (ReferenceConstant.lean): `log ‖η(τ)‖ = -π√3/24 + Σ_n log(1 - nome^{n+1})`,
  where `τ = 1/2 + i√3/2` and `nome = -e^{-π√3}`;
* `hexagonal_eta_from_period` (EquianharmonicPeriod.lean): `‖η(τ)‖ = 3^{1/8} Γ(1/3)^{3/2} / (2π)`.

Our `b(β₀) = -Σ_d log(1 - (-e^{-2πβ₀})^d)` has the same factors, because `-e^{-2πβ₀} = nome`.
So `ψ(β₀) = -log ‖η(τ)‖ - ¼ log(π√3/2)` (`psi_beta0_eq`), and the Gamma value gives `C_BHS/2`
(`hcs`).

Main result: `Paper2.hcs : RouteB.Strain.HCS`, with no hypotheses.
-/

open Real

namespace Paper2

open RouteB.Strain SphericalLogEnergy.Triangular

/-- `-q(β₀) = nome`, since `2π·(√3/2) = π√3`. -/
theorem neg_qb_beta0 : -qb beta0 = nome := by
  simp only [qb, beta0, nome]
  rw [show -(2 * π * (√3 / 2)) = -π * √3 by ring]

/-- `b(β₀) = -Σ_n log(1 - nome^{n+1})`. -/
theorem bsum_beta0 : bsum beta0 = -∑' n : ℕ, log (1 - nome ^ (n + 1)) := by
  unfold bsum
  rw [← tsum_neg]
  congr 1
  funext j
  simp only [fd, xd, neg_qb_beta0]

/-- `ψ(β₀) = -log ‖η(τ)‖ - ¼ log(π β₀)`. -/
theorem psi_beta0_eq :
    psi beta0 = -log ‖ModularForm.eta tau‖ - log (π * beta0) / 4 := by
  have h := log_norm_eta
  rw [psi, bsum_beta0]
  simp only [beta0] at *
  linarith

/-- **D2.** Chowla–Selberg at `e^{iπ/3}`: `ψ(β₀) = C_BHS/2`. -/
theorem hcs : HCS := by
  have hη := hexagonal_eta_from_period
  unfold hexagonalEtaValue at hη
  unfold HCS
  rw [psi_beta0_eq, hη]
  have hπ : 0 < π := pi_pos
  have hΓ : 0 < Real.Gamma (1 / 3) := Real.Gamma_pos_of_pos (by norm_num)
  have h3 : (0 : ℝ) < 3 := by norm_num
  have e1 : log ((3 : ℝ) ^ (1 / 8 : ℝ) * Real.Gamma (1 / 3) ^ (3 / 2 : ℝ) / (2 * π)) =
      (1 / 8) * log 3 + (3 / 2) * log (Real.Gamma (1 / 3)) - (log 2 + log π) := by
    rw [log_div (by positivity) (by positivity), log_mul (by positivity) (by positivity),
      log_rpow h3, log_rpow hΓ, log_mul (by norm_num) hπ.ne']
  have e2 : log (π * (√3 / 2)) = log π + log 3 / 2 - log 2 := by
    rw [log_mul hπ.ne' (by positivity), log_div (by positivity) (by norm_num),
      log_sqrt h3.le]
    ring
  have e3 : log (2 / 3 : ℝ) = log 2 - log 3 := log_div (by norm_num) (by norm_num)
  have e4 : log (√π / Real.Gamma (1 / 3)) = log π / 2 - log (Real.Gamma (1 / 3)) := by
    rw [log_div (by positivity) hΓ.ne', log_sqrt hπ.le]
  simp only [beta0]
  rw [e1, e2, Smale7.ErrorControl.RouteA.CBHS, e3, e4]
  ring

end Paper2
