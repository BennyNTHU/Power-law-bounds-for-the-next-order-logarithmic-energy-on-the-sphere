import Mathlib
import UpperBound.ChowlaSelberg
import UpperBound.RBUpperAssembly
import UpperBound.RBUpperSmallN
import UpperBound.Upper70Strain
import UpperBound.Upper70UStar

/-!
# Paper 2: `D_N ≤ 70 N^{2/3}` for every `N ≥ 2` (tree U, node U7, paper constant)

Notes: `tasks/E-in/U70-lean.md` (gap table and budget).

* `upper_large_of` (`HCS`, `N ≥ 12900`): U★ (`Upper70.ustar_strain'`) on the explicit
  configuration `X_N` of `RBConstruct`, with the strain `Upper70.strain_total'`
  (`≤ 1.5012 Σ_north M_t + 243 N^{1/6}`), `Σ_north M_t ≤ 8.2N^{2/3} + 27.8√N`
  (`Upper70.north_M_le`), `blockSum ≤ 16.4N^{2/3} + 61√N + 3` (`Upper70.blockSum_le'`) and
  Lemma K, `K ≤ 2.163√N` (`Upper70.card_le`):
  `D_N ≤ 23.22 N^{2/3} + 201.6 √N + 5.57 N^{1/4} + 244 N^{1/6} + 6.2 ≤ 70 N^{2/3}`
  (the bound is `67.1 N^{2/3}` at `N = 12900`).
* `quarter_le70`: `¼N log N + 0.6N ≤ 70 N^{2/3}` for `1 ≤ N < 12900`; with
  `RBUpperSmallN.upper_le_M` (deletion monotonicity from `N = 10¹²`) this covers small `N`.
* **`upper_all_70`**: `∀ N ≥ 2, V*_N ≤ A_N + 70 N^{2/3}`, no hypothesis (`HCS` is `Paper2.hcs`).
-/

open Finset

noncomputable section

namespace Paper2

namespace Upper70

open Smale7 Smale7.ErrorControl RBUpperAssembly RBConstruct

/-- **Large `N`** (`HCS`, `N ≥ 12900`): `V*_N ≤ A_N + 70 N^{2/3}`. -/
theorem upper_large_of (hCS : RouteB.Strain.HCS) (N : ℕ) (hN : 12900 ≤ N) :
    Vstar N ≤ RouteA.AN N + 70 * (N : ℝ) ^ ((2 : ℝ) / 3) := by
  have hN2 : 2 ≤ N := by omega
  have hN4 : 10000 ≤ N := by omega
  have hK := hK_pops N
  have hZR := pops_zonalRings N hN4
  have hU := ustar_strain' hCS (mN N) (zonalZ (mN N)) (stagger (mN N)) (fun _ => rfl)
    (fun _ => rfl) (fun k => tau (blocksLM N) k) (tau_monotone (blocksLM N) hK) (MB (blocksLM N))
    (pre (blocksLM N)) (lenB (blocksLM N))
    (hmM_pops N) (fun t _ => tau_isBlock (blocksLM N) hK t) (hN_pops N hN2) hZR hN
  rw [strain_eq N hN2] at hU
  -- powers of `t = N^{1/6}`
  obtain ⟨ht1, hsq, h23⟩ := rpow_six N (by omega)
  have hNr : (12900 : ℝ) ≤ N := by exact_mod_cast hN
  have hNpos : (0 : ℝ) < N := by linarith
  have hlog : 1 / 6 * Real.log N ≤ (N : ℝ) ^ ((1 : ℝ) / 6) := by
    rw [← Real.log_rpow hNpos]
    have := Real.log_le_sub_one_of_pos (Real.rpow_pos_of_pos hNpos ((1 : ℝ) / 6))
    linarith
  have ht6 : ((N : ℝ) ^ ((1 : ℝ) / 6)) ^ 6 = N := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul (Nat.cast_nonneg N)]; norm_num
  have hy2 : Real.sqrt (Real.sqrt N) ^ 2 = ((N : ℝ) ^ ((1 : ℝ) / 6)) ^ 3 := by
    rw [Real.sq_sqrt (Real.sqrt_nonneg _), hsq]
  -- strain, blocks, rings
  have hS := strain_total' N hN4
  have hnorth := north_M_le N hN2
  have hB1 := sum_image_MB_le (blocksLM N) hK
  rw [blocks_M_sum] at hB1
  have hB2 := blockSum_le' N hN2
  have hB0 : 0 ≤ ∑ t ∈ univ.image (fun k : Fin (pops N).length => tau (blocksLM N) k),
      (MB (blocksLM N) t : ℝ) := sum_nonneg fun _ _ => Nat.cast_nonneg _
  have hcB : RouteB.Terrace.cplus + 0.6066 ≤ 0.665 := by linarith [cplus_le]
  have hcB0 : 0 ≤ RouteB.Terrace.cplus + 0.6066 := by linarith [cplus_nonneg]
  have hBB := mul_le_mul hcB (hB1.trans hB2) hB0 (by norm_num)
  have hK2 := card_le hZR
  have hC := CBHS_ge
  have hy0 : 0 ≤ Real.sqrt (Real.sqrt N) := Real.sqrt_nonneg _
  -- abstract everything
  rw [hsq] at hK2 hnorth hBB
  rw [h23] at hnorth hBB ⊢
  generalize (N : ℝ) ^ ((1 : ℝ) / 6) = t at *
  generalize Real.sqrt (Real.sqrt N) = y at *
  generalize (RouteB.Terrace.cplus + 0.6066) * ∑ t ∈ univ.image
    (fun k : Fin (pops N).length => tau (blocksLM N) k), (MB (blocksLM N) t : ℝ) = BB at *
  generalize ringSum (strainRing N) 1 (pops N) = SS at *
  generalize ((north N).map (fun t => (t.2.2 : ℝ))).sum = SN at *
  generalize ((pops N).length : ℝ) = KK at *
  generalize Vstar N = V at *
  generalize RouteA.AN N = A at *
  generalize RouteA.CBHS = cb at *
  generalize Real.log N = L at *
  have ht : (4.84 : ℝ) ≤ t := by
    by_contra hc
    push Not at hc
    have := pow_lt_pow_left₀ hc (by linarith) (by norm_num : (6 : ℕ) ≠ 0)
    norm_num at this
    linarith
  have hyt : y ≤ t ^ 2 := by
    have : y ^ 2 ≤ (t ^ 2) ^ 2 := by
      rw [hy2]; have : 0 ≤ t ^ 3 := by positivity
      nlinarith only [this, ht1]
    exact (pow_le_pow_iff_left₀ hy0 (by positivity) two_ne_zero).mp this
  have hcross : 3 / 2 * (7 / 4 * y + 1.06) ^ 2 ≤ 147 / 32 * t ^ 3 + 5.565 * t ^ 2 + 1.6854 := by
    nlinarith only [hy2, hyt, hy0]
  have p1 : 4.84 * t ^ 3 ≤ t ^ 4 := by
    have h0 : 0 ≤ t ^ 3 := by positivity
    have := mul_le_mul_of_nonneg_left ht h0
    nlinarith only [this]
  have p2 : 4.84 * t ^ 2 ≤ t ^ 3 := by
    have h0 : 0 ≤ t ^ 2 := by positivity
    have := mul_le_mul_of_nonneg_left ht h0
    nlinarith only [this]
  have p3 : 4.84 * t ≤ t ^ 2 := by
    have := mul_le_mul_of_nonneg_left ht (by linarith : (0 : ℝ) ≤ t)
    nlinarith only [this]
  linarith only [hU, hS, hnorth, hBB, hK2, hcross, hC, hlog, p1, p2, p3, ht]

/-- `¼ N log N + 0.6 N ≤ 70 N^{2/3}` for `1 ≤ N < 12900`. -/
theorem quarter_le70 (N : ℕ) (h1 : 1 ≤ N) (hN : N < 12900) :
    (1 / 4) * (N : ℝ) * Real.log N + 0.6 * N ≤ 70 * (N : ℝ) ^ ((2 : ℝ) / 3) := by
  have hN0 : (0 : ℝ) ≤ N := Nat.cast_nonneg N
  set x := (N : ℝ) ^ ((1 : ℝ) / 3) with hx
  have hx3 : x ^ 3 = N := by
    rw [hx, ← Real.rpow_natCast, ← Real.rpow_mul hN0]; norm_num
  have hx2 : (N : ℝ) ^ ((2 : ℝ) / 3) = x ^ 2 := by
    rw [hx, ← Real.rpow_natCast, ← Real.rpow_mul hN0]; norm_num
  have hx1 : 1 ≤ x := Real.one_le_rpow (by exact_mod_cast h1) (by norm_num)
  have hlog : Real.log N = 3 * Real.log x := by
    rw [← hx3, Real.log_pow]; norm_num
  have hxlt : x ≤ 23.46 := by
    by_contra h
    replace h := not_le.mp h
    have : (23.46 : ℝ) ^ 3 < x ^ 3 := by gcongr
    have : (N : ℝ) < 12900 := by exact_mod_cast hN
    nlinarith
  have hexp : (23.46 : ℝ) ≤ Real.exp 3.16 := by
    have e : Real.exp 3.16 = Real.exp 1 * Real.exp 1 * Real.exp 1 * Real.exp 0.16 := by
      rw [← Real.exp_add, ← Real.exp_add, ← Real.exp_add]; norm_num
    have he := Real.exp_one_gt_d9
    have h8 := Real.quadratic_le_exp_of_nonneg (show (0 : ℝ) ≤ 0.16 by norm_num)
    rw [e]
    have hp : (2.7182818283 : ℝ) ^ 3 ≤ Real.exp 1 * Real.exp 1 * Real.exp 1 := by
      have := pow_le_pow_left₀ (by norm_num) he.le 3
      nlinarith
    nlinarith [Real.exp_pos 1]
  have hlx : Real.log x ≤ 3.16 :=
    (Real.log_le_iff_le_exp (by linarith)).2 (hxlt.trans hexp)
  have hl0 : 0 ≤ Real.log x := Real.log_nonneg hx1
  rw [hx2, hlog, ← hx3]
  have hm : x * Real.log x ≤ 23.46 * 3.16 := mul_le_mul hxlt hlx hl0 (by norm_num)
  have hx0 : 0 ≤ x ^ 2 := sq_nonneg x
  have : (3 / 4) * (x * Real.log x) + 0.6 * x ≤ 70 := by nlinarith
  nlinarith [mul_le_mul_of_nonneg_left this hx0]

/-- **All `N ≥ 2`** (`HCS`): `V*_N ≤ A_N + 70 N^{2/3}`. -/
theorem upper_all_70_of (hCS : RouteB.Strain.HCS) :
    ∀ N : ℕ, 2 ≤ N → Vstar N ≤ RouteA.AN N + 70 * (N : ℝ) ^ ((2 : ℝ) / 3) := by
  intro N hN
  rcases lt_or_ge N 12900 with h | h
  · have h1 := RBUpperSmallN.upper_le_M hCS N hN (by omega)
    have h2 := quarter_le70 N (by omega) h
    linarith
  · exact upper_large_of hCS N h

end Upper70

/-- **U7 with the paper constant 70, all `N ≥ 2`, no hypothesis.**
`V*_N ≤ A_N + 70·N^{2/3}`, i.e. `D_N ≤ 70 N^{2/3}`. -/
theorem upper_all_70 :
    ∀ N : ℕ, 2 ≤ N → Smale7.Vstar N ≤ Smale7.ErrorControl.RouteA.AN N + 70 * (N : ℝ) ^ ((2 : ℝ) / 3) :=
  Upper70.upper_all_70_of hcs

end Paper2
