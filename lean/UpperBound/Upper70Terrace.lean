import Mathlib
import UpperBound.RBTerrace

/-!
# Paper 2, `D_N ≤ 70 N^{2/3}`: the per-ring U3 constant `C₃ ≤ 19` (item 2 of `U70-lean.md`)

`RouteB.Terrace.C3_le` gives `C₃ ≤ 1500` from `4M ≤ n` alone. With `55M ≤ n` and `n ≥ 12899`
(both hold for the configurations of U★ with `N ≥ 12900`):
`γ = 2πβ₋(1 − M/n) ≥ 3`, `r = e^{−γ} ≤ e^{−3}`, `c₁ = 2πβ₊N/n ≤ 8.5082`,
`K ≤ (4c₁² + 2πβ₊/55)/(1 − r) ≤ 304.9`, `C₃ = K r/(1 − 4r) ≤ 19`.
-/

open Real

namespace Paper2.Upper70

open RouteB.Terrace RouteB.Strain

/-- `e^{−3} ≤ 0.0497871`. -/
theorem exp_neg_three_le : exp (-3) ≤ 0.0497871 := by
  have he := Real.exp_one_gt_d9
  have e3 : exp 3 = exp 1 * exp 1 * exp 1 := by rw [← exp_add, ← exp_add]; norm_num
  have h3 : (20.08553 : ℝ) ≤ exp 3 := by
    rw [e3]
    have h1 : (2.7182818283 : ℝ) ^ 3 ≤ exp 1 ^ 3 := pow_le_pow_left₀ (by norm_num) he.le 3
    nlinarith
  rw [exp_neg, inv_le_comm₀ (exp_pos _) (by norm_num)]
  calc (0.0497871 : ℝ)⁻¹ ≤ 20.08553 := by norm_num
    _ ≤ exp 3 := h3

/-- **`C₃ ≤ 19`** under `TerraceHyp`, `55M ≤ n` and `n ≥ 12899`. -/
theorem C3_le_19 {M n N u0 : ℝ} {L : ℕ} (h : TerraceHyp M n N u0 L) (hM55 : 55 * M ≤ n)
    (hn : 12899 ≤ n) : C3 M n N ≤ 19 := by
  have hπ := pi_lt_d4
  have hπ' := pi_gt_d4
  have hn0 : 0 < n := h.hn
  have hM0 := h.hM
  have hMn : M / n ≤ 1 / 55 := by rw [div_le_iff₀ hn0]; linarith
  have hMn0 : 0 ≤ M / n := div_nonneg hM0.le hn0.le
  -- γ ≥ 3
  have hg : 3 ≤ gam M n := by
    unfold gam betaMinus
    have : (54 / 55 : ℝ) ≤ 1 - M / n := by linarith
    nlinarith
  set r := exp (-gam M n) with hr
  have hr0 : 0 < r := exp_pos _
  have hr1 : r ≤ 0.0497871 :=
    (exp_le_exp.mpr (by linarith : -gam M n ≤ -3)).trans exp_neg_three_le
  -- c₁ ≤ 8.5082
  have hN : N = n + 1 := h.hN
  have hNn : N / n ≤ 1 + 1 / 12899 := by
    rw [div_le_iff₀ hn0, hN]
    nlinarith
  have hNn0 : 0 ≤ N / n := div_nonneg (by rw [hN]; linarith) hn0.le
  have hc1 : c1 n N ≤ 8.5082 := by
    unfold c1 betaPlus
    rw [mul_div_assoc]
    have h1 : 2 * π * (1354 / 1000) ≤ 2 * 3.1416 * (1354 / 1000) := by nlinarith
    have h2 : 0 ≤ 2 * π * (1354 / 1000) := by positivity
    calc 2 * π * (1354 / 1000) * (N / n) ≤ 2 * 3.1416 * (1354 / 1000) * (1 + 1 / 12899) :=
          mul_le_mul h1 hNn hNn0 (by norm_num)
      _ ≤ 8.5082 := by norm_num
  have hc1' : 0 ≤ c1 n N := by
    unfold c1 betaPlus; rw [hN]; positivity
  have hnum : 4 * c1 n N ^ 2 + 2 * π * betaPlus * M / n ≤ 289.72 := by
    have e : 2 * π * betaPlus * M / n = 2 * π * betaPlus * (M / n) := by ring
    rw [e]; unfold betaPlus
    have h1 : c1 n N ^ 2 ≤ 8.5082 ^ 2 := pow_le_pow_left₀ hc1' hc1 2
    have h2 : π * (M / n) ≤ 3.1416 * (1 / 55) := mul_le_mul hπ.le hMn hMn0 (by norm_num)
    nlinarith
  have hnum0 : 0 ≤ 4 * c1 n N ^ 2 + 2 * π * betaPlus * M / n := by
    unfold betaPlus; positivity
  have hK : Kc M n N ≤ 289.72 / (1 - 0.0497871) := by
    unfold Kc; rw [← hr]
    exact div_le_div₀ (by norm_num) hnum (by norm_num) (by linarith)
  have hK0 : 0 ≤ Kc M n N := by unfold Kc; rw [← hr]; exact div_nonneg hnum0 (by linarith)
  have hfrac : r / (1 - 4 * r) ≤ 0.0497871 / (1 - 4 * 0.0497871) :=
    div_le_div₀ (by norm_num) hr1 (by norm_num) (by linarith)
  unfold C3; rw [← hr, mul_div_assoc]
  calc Kc M n N * (r / (1 - 4 * r))
      ≤ 289.72 / (1 - 0.0497871) * (0.0497871 / (1 - 4 * 0.0497871)) :=
        mul_le_mul hK hfrac (div_nonneg hr0.le (by linarith)) (by norm_num)
    _ ≤ 19 := by norm_num

end Paper2.Upper70
