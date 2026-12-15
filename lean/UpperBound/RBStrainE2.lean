import Mathlib
import UpperBound.RBStrain

/-!
# Route B, node U5(b): `ψ'(β₀) = 0`

Notes: `tasks/active/RB-U35-notes.md`, §4 and §U5(b)-Lean.

Let `τ₀ = ½ + iβ₀ = e^{iπ/3}` (`tau0`) and `r₀ = -e^{-2πβ₀} = e^{2πiτ₀}` (`r0`).

1. `G2_tau0`: `G₂(τ₀) = π/β₀` (`= 2π/√3`). Since `S τ₀ = -1/τ₀ = τ₀ - 1`, the `q`-expansion
   `G2_eq_tsum_cexp` gives `G₂(S τ₀) = G₂(τ₀)`, and the quasi-modular law `G2_S_transform`
   `G₂(τ) = τ⁻² G₂(Sτ) + 2πi/τ` at `τ = τ₀` becomes `G₂(τ₀)(τ₀² - 1) = 2πiτ₀`.
2. `tsum_sigma_r0`: `Σ_{n≥1} σ₁(n) r₀ⁿ = 1/24 - 1/(8πβ₀)` (from `G₂ = 2ζ(2) - 8π² Σ σ₁(n)qⁿ`).
3. `tsum_fd1_beta0`: `Σ_{d≥1} f_d'(β₀) = -2π Σ_{n≥1} σ₁(n) r₀ⁿ` (Lambert series,
   `tsum_pow_div_one_sub_eq_tsum_sigma`).
4. **U5(b)** `dpsi_beta0`: `ψ'(β₀) = 0`.
5. `strain_bound0`: under `H_CS`, `m Φ(β) ≤ m (β - β₀)²` for `m ≥ 0`, `β ≥ β₋`.

The normalization `E₂ = G₂/(2ζ(2))`, `E₂(τ₀) = 2√3/π`, is not needed: everything is done with `G₂`.
-/

open Real UpperHalfPlane EisensteinSeries
open scoped ArithmeticFunction.sigma

namespace RouteB.Strain

lemma beta0_pos : 0 < beta0 := lt_trans (by norm_num) beta0_bounds.1

lemma beta0_sq : beta0 ^ 2 = 3 / 4 := by
  unfold beta0; rw [div_pow, Real.sq_sqrt (by norm_num)]; norm_num

/-- `τ₀ = ½ + iβ₀ = e^{iπ/3} ∈ ℍ`. -/
noncomputable def tau0 : ℍ :=
  UpperHalfPlane.mk ((1 / 2 : ℂ) + (beta0 : ℂ) * Complex.I) (by simp [beta0_pos])

lemma coe_tau0 : (tau0 : ℂ) = (1 / 2 : ℂ) + (beta0 : ℂ) * Complex.I := rfl

/-- `r₀ = -e^{-2πβ₀}`, so that `x_d(β₀) = r₀^d`. -/
noncomputable def r0 : ℝ := -qb beta0

lemma abs_r0_lt_one : ‖r0‖ < 1 := by
  rw [r0, norm_neg, Real.norm_eq_abs, abs_of_pos (qb_pos _)]; exact qb_lt_one beta0_pos

/-- `e^{2πiτ₀} = r₀`. -/
lemma qparam_tau0 : Complex.exp (2 * π * Complex.I * (tau0 : ℂ)) = (r0 : ℂ) := by
  have h : 2 * (π : ℂ) * Complex.I * (tau0 : ℂ) =
      (π : ℂ) * Complex.I + ((-(2 * π * beta0) : ℝ) : ℂ) := by
    rw [coe_tau0]; push_cast; ring_nf; rw [Complex.I_sq]; ring
  rw [h, Complex.exp_add, Complex.exp_pi_mul_I, ← Complex.ofReal_exp]
  simp [r0, qb]

/-- `S τ₀ = -1/τ₀ = τ₀ - 1`. -/
lemma coe_S_tau0 : ((ModularGroup.S • tau0 : ℍ) : ℂ) = (tau0 : ℂ) - 1 := by
  rw [modular_S_smul, coe_mk]
  have hm : (tau0 : ℂ) * ((1 / 2 : ℂ) - (beta0 : ℂ) * Complex.I) = 1 := by
    rw [coe_tau0]
    have hb : (beta0 : ℂ) ^ 2 = 3 / 4 := by rw [← Complex.ofReal_pow, beta0_sq]; norm_num
    linear_combination (-(beta0 : ℂ) ^ 2) * Complex.I_sq + hb
  rw [inv_neg, inv_eq_of_mul_eq_one_right hm, coe_tau0]; ring

lemma qparam_S_tau0 :
    Complex.exp (2 * π * Complex.I * ((ModularGroup.S • tau0 : ℍ) : ℂ)) =
      Complex.exp (2 * π * Complex.I * (tau0 : ℂ)) := by
  rw [coe_S_tau0, mul_sub, mul_one, Complex.exp_sub, Complex.exp_two_pi_mul_I, div_one]

/-- `G₂(τ₀) = π/β₀ = 2π/√3`. -/
theorem G2_tau0 : G2 tau0 = (π : ℂ) / (beta0 : ℂ) := by
  have hS : G2 (ModularGroup.S • tau0) = G2 tau0 := by
    rw [G2_eq_tsum_cexp, G2_eq_tsum_cexp, qparam_S_tau0]
  have h := G2_S_transform tau0
  rw [hS] at h
  set G := G2 tau0
  set z : ℂ := (tau0 : ℂ) with hz
  have hb0 : (beta0 : ℂ) ≠ 0 := by exact_mod_cast beta0_pos.ne'
  have hb : (beta0 : ℂ) ^ 2 = 3 / 4 := by rw [← Complex.ofReal_pow, beta0_sq]; norm_num
  have hz0 : z ≠ 0 := tau0.ne_zero
  have hzz : z ^ 2 - 1 ≠ 0 := by
    intro h0
    have := congrArg Complex.re h0
    simp [hz, coe_tau0, sq] at this
    nlinarith [beta0_sq]
  have h1 : G * (z ^ 2 - 1) = 2 * π * Complex.I * z := by
    field_simp at h
    linear_combination h
  have h2 : (π : ℂ) / (beta0 : ℂ) * (z ^ 2 - 1) = 2 * π * Complex.I * z := by
    rw [hz, coe_tau0, div_mul_eq_mul_div, div_eq_iff hb0]
    linear_combination (-(π : ℂ) * (beta0 : ℂ) ^ 2) * Complex.I_sq + (π : ℂ) * hb
  exact mul_right_cancel₀ hzz (h1.trans h2.symm)

/-- `Σ_{n≥1} σ₁(n) r₀ⁿ = 1/24 - 1/(8πβ₀)` (from `G2_tau0` and the `q`-expansion of `G₂`). -/
theorem tsum_sigma_r0 :
    ∑' n : ℕ+, (σ 1 n : ℝ) * r0 ^ (n : ℕ) = 1 / 24 - 1 / (8 * π * beta0) := by
  have h := G2_eq_tsum_cexp tau0
  rw [qparam_tau0, G2_tau0, riemannZeta_two] at h
  have hc : ∑' n : ℕ+, ((σ 1 n : ℕ) : ℂ) * (r0 : ℂ) ^ (n : ℕ) =
      ((∑' n : ℕ+, (σ 1 n : ℝ) * r0 ^ (n : ℕ) : ℝ) : ℂ) := by
    rw [Complex.ofReal_tsum]; push_cast; rfl
  rw [hc] at h
  set T := ∑' n : ℕ+, (σ 1 n : ℝ) * r0 ^ (n : ℕ)
  have hR : π / beta0 = 2 * (π ^ 2 / 6) - 8 * π ^ 2 * T := by exact_mod_cast h
  have hb := beta0_pos
  have hπ := Real.pi_pos
  field_simp at hR ⊢
  linear_combination 4 * hR

/-- Lambert series: `Σ_{d≥1} f_d'(β₀) = -2π Σ_{n≥1} σ₁(n) r₀ⁿ`. -/
theorem tsum_fd1_beta0 :
    ∑' j : ℕ, fd1 (j + 1) beta0 = -(2 * π) * ∑' n : ℕ+, (σ 1 n : ℝ) * r0 ^ (n : ℕ) := by
  rw [← tsum_pow_div_one_sub_eq_tsum_sigma abs_r0_lt_one 1,
    tsum_pnat_eq_tsum_succ (f := fun n : ℕ => (n : ℝ) ^ 1 * r0 ^ n / (1 - r0 ^ n)),
    ← tsum_mul_left]
  refine tsum_congr fun j => ?_
  simp only [fd1, xd, r0]
  push_cast
  ring

/-- **U5(b).** `ψ'(β₀) = 0`. -/
theorem dpsi_beta0 : dpsi beta0 = 0 := by
  rw [dpsi, tsum_fd1_beta0, tsum_sigma_r0]
  have hb := beta0_pos
  have hπ := Real.pi_pos
  field_simp
  ring

/-- **U5 strain bound, no linear term.** Under `H_CS : ψ(β₀) = C_BHS/2`, for `m ≥ 0` and
`β ≥ β₋`: `m Φ(β) ≤ m (β - β₀)²`. -/
theorem strain_bound0 (hCS : HCS) {β : ℝ} (hβ : betaMinus ≤ β) {m : ℝ} (hm : 0 ≤ m) :
    m * Phi β ≤ m * (β - beta0) ^ 2 := by
  have := strain_bound hCS hβ hm
  rw [dpsi_beta0] at this
  simpa using this

/- Axiom check (run 2026-12-07; `#print axioms` on `dpsi_beta0`, `strain_bound0`, `G2_tau0`):
`[propext, Classical.choice, Quot.sound]`. -/

end RouteB.Strain
