import Mathlib
import Foundations.Smale7Problem
import HullGeometry.RouteASphere
import Foundations.CoarseLowerBound

/-!
# Route B: the covering bound without H1

`cov_weak` (`RouteASphere`) assumes `V*_N ≥ A_N − C` with a constant `C`; in the RSZ paper this
came from Proposition A1, hence from H1. The proof only needs an `O(N)` deficit: in `gap_bound`
the deficit enters divided by `N − 1`. The unconditional bound
`V*_N ≥ (κ/2) N² − ¼ N log N − (3/8) N` (`LowerBound.Vstar_ge_main`) gives
`V*_N ≥ A_N − (3/8 + |C_BHS|/2) N`, so the covering bound holds with no hypothesis.

Notes: `tasks/active/RB-cov-H1free.md`.
-/

open Real Filter

namespace Smale7
namespace ErrorControl
namespace RBCov

open RouteASphere

/-- `gap_bound` with a linear deficit: from `V ≥ A_N − C N`,
`N κ − 2V/(N − 1) ≤ ½ log N + c'`. -/
theorem gap_bound_lin {N : ℕ} (hN : 2 ≤ N) {C v : ℝ} (hC : 0 ≤ C)
    (hv : -(C * N) ≤ v - RouteA.AN N) :
    N * RouteA.kappa - 2 * v / ((N : ℝ) - 1)
      ≤ Real.log N / 2 + 2 * (|RouteA.kappa| + |RouteA.CBHS| + 2 * C + 1) := by
  have hN' : (2 : ℝ) ≤ N := by exact_mod_cast hN
  have hN0 : (0 : ℝ) ≤ N := by linarith
  have hN1 : (0 : ℝ) < N - 1 := by linarith
  have hlog : Real.log N ≤ N := (Real.log_le_sub_one_of_pos (by linarith)).trans (by linarith)
  have hlog0 : 0 ≤ Real.log N := Real.log_nonneg (by linarith)
  set c' := 2 * (|RouteA.kappa| + |RouteA.CBHS| + 2 * C + 1) with hc'
  unfold RouteA.AN at hv
  have h1 : -|RouteA.kappa| * N ≤ RouteA.kappa * N :=
    mul_le_mul_of_nonneg_right (neg_abs_le _) hN0
  have h2 : -|RouteA.CBHS| * N ≤ RouteA.CBHS * N := mul_le_mul_of_nonneg_right (neg_abs_le _) hN0
  have h4 : (|RouteA.kappa| + |RouteA.CBHS| + 2 * C + 1) * N ≤ c' * (N - 1) := by
    have : 0 ≤ |RouteA.kappa| + |RouteA.CBHS| + 2 * C + 1 := by positivity
    rw [hc']; nlinarith
  have key : (N * RouteA.kappa - (Real.log N / 2 + c')) * ((N : ℝ) - 1) ≤ 2 * v := by
    nlinarith
  rw [sub_le_iff_le_add, ← sub_le_iff_le_add']
  rwa [le_div_iff₀ hN1]

/-- The unconditional lower bound in the form `V*_N − A_N ≥ −C N`. -/
theorem Vstar_sub_AN_ge {N : ℕ} (hN : 1 ≤ N) :
    -((3 / 8 + |RouteA.CBHS| / 2) * N) ≤ Vstar N - RouteA.AN N := by
  have h := LowerBound.Vstar_ge_main hN
  have hN0 : (0 : ℝ) ≤ N := Nat.cast_nonneg N
  have h2 : RouteA.CBHS * N ≤ |RouteA.CBHS| * N := mul_le_mul_of_nonneg_right (le_abs_self _) hN0
  unfold RouteA.AN RouteA.kappa
  have e : Vstar N - ((1 / 2 - Real.log 2) / 2 * (N : ℝ) ^ 2 - 1 / 4 * N * Real.log N
      + RouteA.CBHS / 2 * N) = (Vstar N - ((1 / 2 - Real.log 2) / 2 * (N : ℝ) ^ 2
      - 1 / 4 * N * Real.log N - 3 / 8 * N)) - 3 / 8 * N - RouteA.CBHS * N / 2 := by ring
  have e2 : -((3 / 8 + |RouteA.CBHS| / 2) * (N : ℝ)) = -(3 / 8 * N) - |RouteA.CBHS| * N / 2 := by
    ring
  rw [e, e2]
  linarith


end RBCov
end ErrorControl
end Smale7
