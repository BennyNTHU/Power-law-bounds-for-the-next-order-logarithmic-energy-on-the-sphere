import Mathlib
import UpperBound.RBConstruct

/-!
# Paper 2, `D_N ≤ 70 N^{2/3}`: block sums and strain of `X_N` (items 9–11 of `U70-lean.md`)

* `north_M_le` (item 9): `Σ_north M_t ≤ 8.2 N^{2/3} + 27.8 √N` (Lemma 8 with the sharp
  arithmetic: `s₀^{1/6} ≤ 1.1823`, `√(1/2)·2/√(3/2) ≤ 1.1548`; `RBConstruct.north_bounds` has 37).
* `blockSum_le'` (item 10): `blockSum N ≤ 16.4 N^{2/3} + 61 √N + 3`.
* `terrace_delta_sq'`, `terrace_strain'`, `north_strain'`, `strain_total'` (item 11):
  the per-terrace strain `Q(T) ≤ 0.7506 M_t` (`RBConstruct.terrace_strain` has `1`): the same
  polynomial argument with `Lδ² ≤ 0.473` instead of `121/192`; total
  `Σ_k m_k(β_k − β₀)² ≤ 1.5012 Σ_north M_t + 243 N^{1/6}`.
-/

open Finset

noncomputable section

namespace Paper2.Upper70

open Smale7.ErrorControl RBConstruct

/-- `s₀^{1/6} ≤ 1.1823`, so `Y_max^{1/3} ≤ 1.1823 N^{1/6}`. -/
theorem cbrt_Ymax_le' (N : ℕ) : cbrt (Ymax N) ≤ 1.1823 * (N : ℝ) ^ ((1 : ℝ) / 6) := by
  obtain ⟨hs1, hs2⟩ := s0_bounds
  have hs0 : (0 : ℝ) ≤ s0 := by linarith
  have hN0 : (0 : ℝ) ≤ N := Nat.cast_nonneg N
  have e : cbrt (Ymax N) = s0 ^ ((1 : ℝ) / 6) * (N : ℝ) ^ ((1 : ℝ) / 6) := by
    unfold cbrt Ymax
    rw [Real.sqrt_eq_rpow, ← Real.rpow_mul (by positivity), Real.mul_rpow hs0 hN0]; norm_num
  have hs6 : s0 ^ ((1 : ℝ) / 6) ≤ 1.1823 := by
    have h1 : s0 ≤ (1.1823 : ℝ) ^ ((6 : ℕ) : ℝ) := by
      rw [Real.rpow_natCast]; norm_num; linarith
    calc s0 ^ ((1 : ℝ) / 6) ≤ ((1.1823 : ℝ) ^ ((6 : ℕ) : ℝ)) ^ ((1 : ℝ) / 6) :=
          Real.rpow_le_rpow hs0 h1 (by norm_num)
      _ = 1.1823 := by rw [← Real.rpow_mul (by norm_num)]; norm_num
  rw [e]
  exact mul_le_mul_of_nonneg_right hs6 (Real.rpow_nonneg hN0 _)

/-- **Item 9.** `Σ_north M_t ≤ 8.2 N^{2/3} + 27.8 √N` (all `N ≥ 2`). -/
theorem north_M_le (N : ℕ) (hN : 2 ≤ N) :
    ((north N).map (fun t => (t.2.2 : ℝ))).sum ≤
      8.2 * (N : ℝ) ^ ((2 : ℝ) / 3) + 27.8 * Real.sqrt N := by
  obtain ⟨-, hM⟩ := north_sums N hN
  obtain ⟨ht1, hsq, h23⟩ := rpow_six N (by omega)
  have hc := cbrt_Ymax_le' N
  have hc0 : 0 ≤ cbrt (Ymax N) := cbrt_nonneg (Ymax_nonneg N)
  set t := (N : ℝ) ^ ((1 : ℝ) / 6)
  have hSe : (2 * Send N : ℝ) ≤ N := by exact_mod_cast Send_le N hN
  have hsqN : 0 ≤ Real.sqrt N := Real.sqrt_nonneg _
  have hSq : Real.sqrt (Send N) ≤ 0.70711 * Real.sqrt N := by
    rw [Real.sqrt_le_left]
    · rw [mul_pow, Real.sq_sqrt (Nat.cast_nonneg N)]; nlinarith
    · positivity
  have hr : (1.22474 : ℝ) ≤ Real.sqrt (3 / 2) := by
    rw [Real.le_sqrt (by norm_num) (by norm_num)]; norm_num
  have hS2 : 0 ≤ ((north N).map (fun t => (t.2.2 : ℝ))).sum :=
    List.sum_nonneg (by intro a ha; obtain ⟨b, _, rfl⟩ := List.mem_map.mp ha; positivity)
  have hsqS : 1 ≤ Real.sqrt (Send N) := by
    rw [show (1 : ℝ) = Real.sqrt 1 by simp]
    exact Real.sqrt_le_sqrt (by exact_mod_cast (sweepEnd_ge _ _ _ _ _ : 1 ≤ Send N))
  have hA : 6 * cbrt (Ymax N) + 24 ≤ 7.0938 * t + 24 := by linarith
  have h1 : ((north N).map (fun t => (t.2.2 : ℝ))).sum * 1.22474 ≤
      2 * (7.0938 * t + 24) * (0.70711 * Real.sqrt N) := by
    have := mul_le_mul_of_nonneg_left hr hS2
    have h2 : 2 * (6 * cbrt (Ymax N) + 24) * (Real.sqrt (Send N) - 1) ≤
        2 * (7.0938 * t + 24) * (0.70711 * Real.sqrt N) :=
      mul_le_mul (by linarith) (by linarith) (by linarith) (by positivity)
    linarith
  rw [h23, hsq]
  rw [hsq] at h1
  have ht0 : 0 ≤ t := by linarith
  nlinarith [pow_nonneg ht0 3, pow_nonneg ht0 4]

/-- **Item 10.** `blockSum N ≤ 16.4 N^{2/3} + 61 √N + 3`. -/
theorem blockSum_le' (N : ℕ) (hN : 2 ≤ N) :
    blockSum N ≤ 16.4 * (N : ℝ) ^ ((2 : ℝ) / 3) + 61 * Real.sqrt N + 3 := by
  obtain ⟨hs1, hs2⟩ := s0_bounds
  have hM := north_M_le N hN
  have hq := band_q_le N hN
  have hY : Ymax N ≤ 1.6523 * Real.sqrt N := by
    unfold Ymax
    rw [Real.sqrt_le_left]
    · rw [mul_pow, Real.sq_sqrt (Nat.cast_nonneg N)]
      have : (0 : ℝ) ≤ N := Nat.cast_nonneg N
      nlinarith
    · positivity
  have hsqN : 0 ≤ Real.sqrt N := Real.sqrt_nonneg _
  unfold blockSum
  linarith

/-! ## Item 11: the per-terrace strain constant `0.7506` -/

/-- `L ((M + ½)/M² + 2s(L − 1)/M)² ≤ 0.473` on an accepted terrace (`RBConstruct.terrace_delta_sq`
with `121/192` replaced by the limit value). -/
lemma terrace_delta_sq' {s L M w : ℝ} (hs0 : 0 ≤ s) (hs : s ≤ 2.75) (hL : 1 ≤ L)
    (hcase : (L = 1 ∧ 4 ≤ M) ∨ (23 ≤ M ∧ L ≤ w ^ 2 / 4 ∧ 0 ≤ w ∧ w ^ 3 = M + 1 / 2)) :
    L * ((M + 1 / 2) / M ^ 2 + 2 * s * (L - 1) / M) ^ 2 ≤ 0.473 := by
  rcases hcase with ⟨rfl, hM⟩ | ⟨hM, hLw, hw0, hw3⟩
  · have hM0 : 0 < M := by linarith
    have h1 : (M + 1 / 2) / M ^ 2 ≤ 9 / 32 := by
      rw [div_le_iff₀ (by positivity)]; nlinarith
    have h0 : 0 ≤ (M + 1 / 2) / M ^ 2 := by positivity
    simp only [sub_self, mul_zero, zero_div, add_zero, one_mul]
    nlinarith
  · have hM0 : 0 < M := by linarith
    have hw2 : 2.86 ≤ w := by
      by_contra h
      rw [not_le] at h
      have : w ^ 3 < 2.86 ^ 3 := pow_lt_pow_left₀ h hw0 (by norm_num)
      norm_num at this; linarith
    set δ := (M + 1 / 2) / M ^ 2 + 2 * s * (L - 1) / M with hδ
    have hδM : δ * M = (M + 1 / 2) / M + 2 * s * (L - 1) := by
      rw [hδ]; field_simp
    have hA : (M + 1 / 2) / M ≤ 1 + 1 / 46 := by
      rw [div_le_iff₀ hM0]; linarith
    have hB : 2 * s * (L - 1) ≤ 2.75 * (w ^ 2 / 2 - 2) := by
      have h1 : 2 * s * (L - 1) ≤ 2 * s * (w ^ 2 / 4 - 1) :=
        mul_le_mul_of_nonneg_left (by linarith) (by linarith)
      have h2 : 0 ≤ w ^ 2 / 4 - 1 := by nlinarith
      have h3 : 2 * s * (w ^ 2 / 4 - 1) ≤ 2 * 2.75 * (w ^ 2 / 4 - 1) :=
        mul_le_mul_of_nonneg_right (by linarith) h2
      linarith
    have hδ0 : 0 ≤ δ := by rw [hδ]; have : 0 ≤ L - 1 := by linarith
                           positivity
    have hD : δ * M ≤ 1.375 * w ^ 2 - 4.478 := by
      rw [hδM]; nlinarith
    have hD0 : 0 ≤ δ * M := by positivity
    have h1 : L * (δ * M) ^ 2 ≤ w ^ 2 / 4 * (1.375 * w ^ 2 - 4.478) ^ 2 := by
      have := pow_le_pow_left₀ hD0 hD 2
      have hp : 0 ≤ (δ * M) ^ 2 := sq_nonneg _
      calc L * (δ * M) ^ 2 ≤ w ^ 2 / 4 * (δ * M) ^ 2 := mul_le_mul_of_nonneg_right hLw hp
        _ ≤ w ^ 2 / 4 * (1.375 * w ^ 2 - 4.478) ^ 2 :=
          mul_le_mul_of_nonneg_left this (by positivity)
    have hMw : M = w ^ 3 - 1 / 2 := by linarith
    have h2 : w ^ 2 / 4 * (1.375 * w ^ 2 - 4.478) ^ 2 ≤ 0.473 * M ^ 2 := by
      rw [hMw]
      have hw4 : 0 ≤ w - 2.86 := by linarith
      have hw' : (2.86 : ℝ) ^ 2 ≤ w ^ 2 := pow_le_pow_left₀ (by norm_num) hw2 2
      -- `0.473(w³ − ½)² − (w²/4)(1.375w² − 4.478)² = 0.00034375 w⁶ + 3.07862 w⁴ − 0.473 w³
      --   − 5.01313 w² + 0.11825 ≥ 0`
      nlinarith [pow_nonneg hw0 6, pow_nonneg hw0 3, mul_nonneg hw4 (pow_nonneg hw0 3),
        mul_nonneg (mul_nonneg hw4 hw4) (pow_nonneg hw0 2), sq_nonneg w]
    have h3 : L * δ ^ 2 * M ^ 2 ≤ 0.473 * M ^ 2 := by
      have : L * (δ * M) ^ 2 = L * δ ^ 2 * M ^ 2 := by ring
      linarith
    exact le_of_mul_le_mul_right h3 (by positivity)

/-- **Item 11 per terrace** (`N ≥ 200`): `Σ_{j<L} m_j(β_j − β₀)² ≤ 0.7506 M`. -/
theorem terrace_strain' (N S : ℕ) (hN : 200 ≤ N) (hS : 1 ≤ S)
    (hacc : S - 1 + Lrule N S * Mrule N S ≤ Hroom N) :
    ∑ j ∈ range (Lrule N S), strainRing N (S + j * Mrule N S) (Mrule N S) ≤
      0.7506 * Mrule N S := by
  obtain ⟨hs1, hs2⟩ := s0_bounds
  have hNr : (200 : ℝ) ≤ N := by exact_mod_cast hN
  have hn : (0 : ℝ) < (N : ℝ) - 1 := by linarith
  have hsn : s0 * N ≤ 2.75 * ((N : ℝ) - 1) := by nlinarith
  have hM1 : (1 : ℝ) ≤ Mrule N S := by exact_mod_cast (le_max_left _ _ : 1 ≤ Mrule N S)
  have hL1 : (1 : ℝ) ≤ Lrule N S := by exact_mod_cast (le_max_left _ _ : 1 ≤ Lrule N S)
  set n : ℝ := (N : ℝ) - 1 with hndef
  set M : ℝ := (Mrule N S : ℝ) with hMdef
  set L : ℝ := (Lrule N S : ℝ) with hLdef
  set s : ℝ := s0 * N / n with hsdef
  have hs0 : 0 ≤ s := by rw [hsdef]; have : 0 < s0 := by linarith
                         positivity
  have hs275 : s ≤ 2.75 := by rw [hsdef, div_le_iff₀ hn]; linarith
  set δ : ℝ := (M + 1 / 2) / M ^ 2 + 2 * s * (L - 1) / M with hδ
  have hδ0 : 0 ≤ δ := by
    rw [hδ]; have : 0 ≤ L - 1 := by linarith
    have : 0 < M := by linarith
    positivity
  have hLδ : L * δ ^ 2 ≤ 0.473 := by
    apply terrace_delta_sq' hs0 hs275 hL1
    rcases terrace_case N S hN hS hacc with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · exact Or.inl ⟨h1, h2⟩
    · exact Or.inr ⟨h1, h2, cbrt_nonneg (by linarith), cbrt_cube (by linarith)⟩
  have hring : ∀ j < Lrule N S, strainRing N (S + j * Mrule N S) (Mrule N S) ≤
      M * (192 / 121 * δ ^ 2) := by
    intro j hj
    obtain ⟨e1, e2⟩ := terrace_envelope N S hN hS hacc j hj
    have hu : 2 * ((S + j * Mrule N S : ℕ) : ℝ) + (Mrule N S : ℝ) - 1 =
        2 * S - 1 + (2 * j + 1) * (Mrule N S : ℝ) := by push_cast; ring
    unfold strainRing
    rw [hu]
    set P := s0 * N * (2 * S - 1 + (2 * j + 1) * (Mrule N S : ℝ)) *
      (2 * ((N : ℝ) - 1) - (2 * S - 1 + (2 * j + 1) * (Mrule N S : ℝ))) with hP
    have hnM : 0 < n ^ 2 * M ^ 2 := by have : 0 < M := by linarith
                                       positivity
    obtain ⟨_, e2b⟩ := abs_le.mp e2
    have hPlo : 11 / 16 * (n ^ 2 * M ^ 2) ≤ P := by linarith
    have hP0 : 0 < P := by linarith
    have hE : ((N : ℝ) - 1) ^ 2 * ((Mrule N S : ℝ) + 1 / 2) +
        2 * s0 * N * ((N : ℝ) - 1) * (Mrule N S : ℝ) * ((Lrule N S : ℝ) - 1) =
        δ * (n ^ 2 * M ^ 2) := by
      rw [hδ, hsdef]
      have : 0 < M := by linarith
      field_simp
      ring
    rw [hE] at e1
    have hc : |n ^ 2 * M ^ 2 - P| ≤ (16 / 11 * δ) * P := by
      refine e1.trans ?_
      have := mul_le_mul_of_nonneg_left hPlo hδ0
      nlinarith
    have hdev := betaU_dev_sq (N := N) (u := 2 * S - 1 + (2 * j + 1) * (Mrule N S : ℝ))
      (m := (Mrule N S : ℝ)) (c := 16 / 11 * δ) hP0 hc
    have : 3 / 4 * (16 / 11 * δ) ^ 2 = 192 / 121 * δ ^ 2 := by ring
    rw [this] at hdev
    exact mul_le_mul_of_nonneg_left hdev (by linarith)
  calc ∑ j ∈ range (Lrule N S), strainRing N (S + j * Mrule N S) (Mrule N S)
      ≤ ∑ j ∈ range (Lrule N S), M * (192 / 121 * δ ^ 2) :=
        Finset.sum_le_sum (fun j hj => hring j (Finset.mem_range.mp hj))
    _ = M * (192 / 121 * (L * δ ^ 2)) := by rw [Finset.sum_const, Finset.card_range]; simp; ring
    _ ≤ M * 0.7506 := by
        apply mul_le_mul_of_nonneg_left _ (by linarith)
        linarith
    _ = 0.7506 * Mrule N S := by ring

theorem north_strain' (N : ℕ) (hN : 200 ≤ N) :
    ringSum (strainRing N) 1 (terracePops (north N)) ≤
      0.7506 * ((north N).map (fun t => (t.2.2 : ℝ))).sum :=
  ringSum_sweep (strainRing N) (Lrule N) (Mrule N) (Hroom N) 0.7506
    (fun S hS hacc => terrace_strain' N S hN hS hacc) N 1 le_rfl

/-- **Item 11, total** (`N ≥ 10⁴`):
`Σ_k m_k(β_k − β₀)² ≤ 1.5012 Σ_north M_t + 243 N^{1/6}`. -/
theorem strain_total' (N : ℕ) (hN : 10000 ≤ N) :
    ringSum (strainRing N) 1 (pops N) ≤
      1.5012 * ((north N).map (fun t => (t.2.2 : ℝ))).sum + 243 * (N : ℝ) ^ ((1 : ℝ) / 6) := by
  have hN2 : 2 ≤ N := by omega
  have hns := north_sum N
  have hReq := Rb_eq N hN2
  have hS1 : 1 ≤ Send N := sweepEnd_ge _ _ _ _ _
  have hn := north_strain' N (by omega)
  rw [pops_eq, ringSum_append, ringSum_append]
  have hb := band_strain N hN
  have e1 : 1 + (terracePops (north N)).sum = Send N := by omega
  rw [e1]
  have hs := ringSum_reverse (strainRing N) N (strainRing_mirror N) 1 (terracePops (north N))
    (by omega)
  have e2 : 1 + ((terracePops (north N) ++ bandPops (Rb N) (Leq N)).sum) =
      N - 1 - (terracePops (north N)).sum := by
    rw [List.sum_append, bandPops_sum']; omega
  rw [e2, hs]
  linarith

end Paper2.Upper70
