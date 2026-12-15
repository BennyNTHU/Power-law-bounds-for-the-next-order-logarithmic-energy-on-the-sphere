import Foundations.Jensen
import Foundations.SphericalDesign

/-!
# An `O(N log N)`-precision lower bound for `V_N^*` (PL-M02 R3-low experiment)

Status: experiment for the R3-low feasibility note (`tasks/PL-M02-R3-low-feasibility.md`).
No claim about Smale's Seventh Problem.

Main results (`κ = 1/2 - log 2`):

* `V_ge_general`: for admissible `X` and every `M`,
  `V(X) ≥ -(log 2 / 4)(N² - N) + (N²/4) ∑_{j<M} 1/((2j+2)(2j+3)) - (N/4) H_{2M+1}`.
* `V_ge_main`: `V(X) ≥ (κ/2) N² - (1/4) N log N - (3/8) N` for `N ≥ 1`.
* `Vstar_ge_main`: the same lower bound for `V_N^*`.

Proof (series route, no integrals): on the unit sphere `‖xᵢ - xⱼ‖² = 2(1 - uᵢⱼ)` with
`uᵢⱼ = ⟨xᵢ, xⱼ⟩ < 1`, so `log (1/‖xᵢ - xⱼ‖) = -(log 2)/2 - (1/2) log (1 - uᵢⱼ)`.  For odd `K`,
`-log (1 - u) ≥ ∑_{k=1}^{K} uᵏ/k` for all `u < 1` (`logSeries_le_of_odd`, mean value theorem).
Summing over pairs, `∑_{i<j} uᵢⱼᵏ = (Sₖ - N)/2` with `Sₖ = ∑ᵢⱼ uᵢⱼᵏ`, `Sₖ ≥ 0` for all `k` and
`S_{2m} ≥ N²/(2m+1)` (`ErrorControl/LowerBound/Design.lean`).  Finally
`∑_{j<M} 1/((2j+2)(2j+3)) ≥ 1 - log 2 - 1/(2M+2)` by the even-order series bound at `u = -1`,
and `H_K ≤ 1 + log K` (Mathlib `harmonic_le_one_add_log`).  The choice `M = N - 1` gives the
constant `3/8`.
-/

open Finset

namespace Smale7.LowerBound

/-! ## Truncated logarithm series -/

/-- `logRem K v = -log (1 - v) - ∑_{k<K} v^{k+1}/(k+1)`. -/
noncomputable def logRem (K : ℕ) (v : ℝ) : ℝ :=
  -Real.log (1 - v) - ∑ k ∈ range K, v ^ (k + 1) / ((k : ℝ) + 1)

theorem logRem_zero (K : ℕ) : logRem K 0 = 0 := by
  simp [logRem]

theorem hasDerivAt_logRem (K : ℕ) {u : ℝ} (hu : u < 1) :
    HasDerivAt (logRem K) (u ^ K / (1 - u)) u := by
  have hu1 : (1 : ℝ) - u ≠ 0 := (sub_pos.mpr hu).ne'
  have hu2 : u - 1 ≠ 0 := sub_ne_zero.mpr hu.ne
  have h1 : HasDerivAt (fun v : ℝ => 1 - v) (-1) u := (hasDerivAt_id' (x := u)).const_sub 1
  have h2 : HasDerivAt (fun v : ℝ => Real.log (1 - v)) (-1 / (1 - u)) u := h1.log hu1
  have h3 : HasDerivAt (fun v : ℝ => ∑ k ∈ range K, v ^ (k + 1) / ((k : ℝ) + 1))
      (∑ k ∈ range K, u ^ k) u := by
    apply HasDerivAt.fun_sum
    intro k _
    have h := (hasDerivAt_pow (k + 1) u).div_const ((k : ℝ) + 1)
    have hk : ((k : ℝ) + 1) ≠ 0 := by positivity
    refine h.congr_deriv ?_
    rw [Nat.add_sub_cancel, Nat.cast_add, Nat.cast_one, mul_div_assoc, mul_comm,
      div_mul_cancel₀ _ hk]
  have h4 := h2.fun_neg.fun_sub h3
  unfold logRem
  refine h4.congr_deriv ?_
  rw [geom_sum_eq hu.ne]
  field_simp
  ring

/-- For odd `K` and `u < 1`: `∑_{k=1}^{K} uᵏ/k ≤ -log (1 - u)`. -/
theorem logSeries_le_of_odd (K : ℕ) (hK : Odd K) {u : ℝ} (hu : u < 1) :
    ∑ k ∈ range K, u ^ (k + 1) / ((k : ℝ) + 1) ≤ -Real.log (1 - u) := by
  suffices h : 0 ≤ logRem K u by unfold logRem at h; linarith
  have hd : ∀ v : ℝ, v < 1 → HasDerivAt (logRem K) (v ^ K / (1 - v)) v :=
    fun v hv => hasDerivAt_logRem K hv
  rcases lt_trichotomy u 0 with hneg | rfl | hpos
  · obtain ⟨c, hc, hcd⟩ := exists_hasDerivAt_eq_slope (logRem K) (fun v => v ^ K / (1 - v)) hneg
      (fun v hv => (hd v (by linarith [hv.2])).continuousAt.continuousWithinAt)
      (fun v hv => hd v (by linarith [hv.2]))
    have hcd' : c ^ K / (1 - c) = (logRem K 0 - logRem K u) / (0 - u) := hcd
    rw [logRem_zero] at hcd'
    have hc1 : 0 < 1 - c := by linarith [hc.2]
    have hq : c ^ K / (1 - c) < 0 := div_neg_of_neg_of_pos (hK.pow_neg hc.2) hc1
    have hu0 : (0 : ℝ) - u ≠ 0 := sub_ne_zero.mpr (ne_of_gt hneg)
    have key : 0 - logRem K u = c ^ K / (1 - c) * (0 - u) := by
      rw [hcd', div_mul_cancel₀ _ hu0]
    have := mul_pos_of_neg_of_neg hq hneg
    linarith
  · exact (logRem_zero K).ge
  · obtain ⟨c, hc, hcd⟩ := exists_hasDerivAt_eq_slope (logRem K) (fun v => v ^ K / (1 - v)) hpos
      (fun v hv => (hd v (by linarith [hv.2])).continuousAt.continuousWithinAt)
      (fun v hv => hd v (by linarith [hv.2]))
    have hcd' : c ^ K / (1 - c) = (logRem K u - logRem K 0) / (u - 0) := hcd
    rw [logRem_zero] at hcd'
    have hc1 : 0 < 1 - c := by linarith [hc.2]
    have hq : 0 < c ^ K / (1 - c) := div_pos (pow_pos hc.1 K) hc1
    have hu0 : u - 0 ≠ 0 := sub_ne_zero.mpr (ne_of_gt hpos)
    have key : logRem K u - 0 = c ^ K / (1 - c) * (u - 0) := by
      rw [hcd', div_mul_cancel₀ _ hu0]
    have := mul_pos hq hpos
    linarith

/-- For even `K` and `u ≤ 0`: `-log (1 - u) ≤ ∑_{k=1}^{K} uᵏ/k`. -/
theorem neg_log_le_logSeries_of_even (K : ℕ) (hK : Even K) {u : ℝ} (hu : u ≤ 0) :
    -Real.log (1 - u) ≤ ∑ k ∈ range K, u ^ (k + 1) / ((k : ℝ) + 1) := by
  suffices h : logRem K u ≤ 0 by unfold logRem at h; linarith
  rcases hu.lt_or_eq with hneg | rfl
  · obtain ⟨c, hc, hcd⟩ := exists_hasDerivAt_eq_slope (logRem K) (fun v => v ^ K / (1 - v)) hneg
      (fun v hv => (hasDerivAt_logRem K (by linarith [hv.2])).continuousAt.continuousWithinAt)
      (fun v hv => hasDerivAt_logRem K (by linarith [hv.2]))
    have hcd' : c ^ K / (1 - c) = (logRem K 0 - logRem K u) / (0 - u) := hcd
    rw [logRem_zero] at hcd'
    have hc1 : 0 < 1 - c := by linarith [hc.2]
    have hq : 0 ≤ c ^ K / (1 - c) := div_nonneg (hK.pow_nonneg c) hc1.le
    have hu0 : (0 : ℝ) - u ≠ 0 := sub_ne_zero.mpr (ne_of_gt hneg)
    have key : 0 - logRem K u = c ^ K / (1 - c) * (0 - u) := by
      rw [hcd', div_mul_cancel₀ _ hu0]
    have := mul_nonpos_of_nonneg_of_nonpos hq hneg.le
    linarith
  · exact (logRem_zero K).le

/-! ## Two scalar sums -/

/-- Regrouping the alternating harmonic sum of length `2M+2`. -/
theorem alt_sum_eq (M : ℕ) :
    ∑ k ∈ range (2 * M + 2), (-1 : ℝ) ^ (k + 1) / ((k : ℝ) + 1) =
      -1 + ∑ j ∈ range M, 1 / ((2 * (j : ℝ) + 2) * (2 * j + 3)) + 1 / (2 * (M : ℝ) + 2) := by
  induction M with
  | zero => norm_num [Finset.sum_range_succ]
  | succ M ih =>
    rw [show 2 * (M + 1) + 2 = 2 * M + 2 + 1 + 1 by ring,
      Finset.sum_range_succ _ (2 * M + 2 + 1), Finset.sum_range_succ _ (2 * M + 2), ih,
      Finset.sum_range_succ _ M]
    have e1 : (-1 : ℝ) ^ (2 * M + 2 + 1) = -1 := Odd.neg_one_pow ⟨M + 1, by ring⟩
    have e2 : (-1 : ℝ) ^ (2 * M + 2 + 1 + 1) = 1 := Even.neg_one_pow ⟨M + 2, by ring⟩
    rw [e1, e2]
    push_cast
    field_simp
    ring

/-- `∑_{j<M} 1/((2j+2)(2j+3)) ≥ 1 - log 2 - 1/(2M+2)`. -/
theorem alt_partial_ge (M : ℕ) :
    1 - Real.log 2 - 1 / (2 * (M : ℝ) + 2) ≤
      ∑ j ∈ range M, 1 / ((2 * (j : ℝ) + 2) * (2 * j + 3)) := by
  have h := neg_log_le_logSeries_of_even (2 * M + 2) ⟨M + 1, by ring⟩
    (le_of_lt (by norm_num : (-1 : ℝ) < 0))
  rw [alt_sum_eq] at h
  have e : (1 : ℝ) - -1 = 2 := by norm_num
  rw [e] at h
  linarith

/-- `∑_{k<K} 1/(k+1) ≤ 1 + log K` (Mathlib's harmonic-number bound). -/
theorem sum_inv_le_one_add_log (K : ℕ) :
    ∑ k ∈ range K, 1 / ((k : ℝ) + 1) ≤ 1 + Real.log K := by
  have h := harmonic_le_one_add_log K
  have e : ((harmonic K : ℚ) : ℝ) = ∑ k ∈ range K, 1 / ((k : ℝ) + 1) := by
    simp only [harmonic, Rat.cast_sum, Rat.cast_inv, Rat.cast_add, Rat.cast_one,
      Rat.cast_natCast, Nat.cast_add, Nat.cast_one, one_div]
  rw [← e]
  exact h

/-! ## Pair sums on the sphere -/

/-- `Sₙ = ∑ᵢⱼ ⟨xᵢ, xⱼ⟩ⁿ` over all ordered pairs, diagonal included. -/
noncomputable def Ssum {N : ℕ} (X : Config N) (n : ℕ) : ℝ :=
  ∑ i, ∑ j, inner ℝ (X i) (X j) ^ n

theorem card_ltPairs_real (N : ℕ) :
    ((ErrorControl.ltPairs N).card : ℝ) = ((N : ℝ) ^ 2 - N) / 2 := by
  have h := ErrorControl.two_mul_card_ltPairs N
  have hle : N ≤ N * N := Nat.le_mul_self N
  have h' : ((2 * (ErrorControl.ltPairs N).card : ℕ) : ℝ) = ((N * N - N : ℕ) : ℝ) := by rw [h]
  rw [Nat.cast_sub hle] at h'
  push_cast at h'
  linarith

/-- `∑_{i<j} ⟨xᵢ, xⱼ⟩ⁿ = (Sₙ - N)/2` for unit vectors. -/
theorem sum_ltPairs_inner_pow {N : ℕ} {X : Config N} (hn : ∀ i, ‖X i‖ = 1) (n : ℕ) :
    ∑ p ∈ ErrorControl.ltPairs N, inner ℝ (X p.1) (X p.2) ^ n = (Ssum X n - N) / 2 := by
  have h := ErrorControl.sum_all_eq_two_mul
    (fun p : Fin N × Fin N => inner ℝ (X p.1) (X p.2) ^ n - 1)
    (fun p => by simp only [Prod.fst_swap, Prod.snd_swap]; rw [real_inner_comm])
    (fun i => by simp [hn i])
  rw [Fintype.sum_prod_type] at h
  simp only [Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
    nsmul_eq_mul, mul_one] at h
  have hcard := card_ltPairs_real N
  unfold Ssum
  linarith

/-- One pair: `log (1/‖x - y‖) ≥ -(log 2)/2 + (1/2) ∑_{k=1}^{K} ⟨x, y⟩ᵏ/k` (odd `K`). -/
theorem log_inv_dist_ge {x y : R3} (hx : ‖x‖ = 1) (hy : ‖y‖ = 1) (hxy : x ≠ y) (K : ℕ)
    (hK : Odd K) :
    -(Real.log 2) / 2 + 1 / 2 * ∑ k ∈ range K, inner ℝ x y ^ (k + 1) / ((k : ℝ) + 1) ≤
      Real.log (1 / ‖x - y‖) := by
  have hd : 0 < ‖x - y‖ := norm_pos_iff.2 (sub_ne_zero.2 hxy)
  have hd2 : ‖x - y‖ ^ 2 = 2 - 2 * inner ℝ x y := by
    rw [norm_sub_sq_real, hx, hy]; ring
  have hu1 : inner ℝ x y < 1 := by nlinarith [pow_pos hd 2]
  have hlog : Real.log (1 - inner ℝ x y) = 2 * Real.log ‖x - y‖ - Real.log 2 := by
    have e : 1 - inner ℝ x y = ‖x - y‖ ^ 2 / 2 := by linarith
    rw [e, Real.log_div (pow_pos hd 2).ne' (by norm_num), Real.log_pow]
    push_cast
    ring
  have hser := logSeries_le_of_odd K hK hu1
  rw [one_div (‖x - y‖), Real.log_inv]
  linarith

/-! ## The lower bound -/

theorem V_ge_general {N : ℕ} {X : Config N} (hX : Adm N X) (M : ℕ) :
    -(Real.log 2) / 4 * ((N : ℝ) ^ 2 - N) +
        (N : ℝ) ^ 2 / 4 * ∑ j ∈ range M, 1 / ((2 * (j : ℝ) + 2) * (2 * j + 3)) -
        (N : ℝ) / 4 * ∑ k ∈ range (2 * M + 1), 1 / ((k : ℝ) + 1) ≤ V N X := by
  obtain ⟨hn, hinj⟩ := hX
  have hK : Odd (2 * M + 1) := ⟨M, rfl⟩
  have hB : ∑ p ∈ ErrorControl.ltPairs N, (-(Real.log 2) / 2 + 1 / 2 *
      ∑ k ∈ range (2 * M + 1), inner ℝ (X p.1) (X p.2) ^ (k + 1) / ((k : ℝ) + 1)) ≤ V N X := by
    unfold V
    refine Finset.sum_le_sum fun p hp => ?_
    have hne : p.1 ≠ p.2 := (Finset.mem_filter.1 hp).2.ne
    exact log_inv_dist_ge (hn _) (hn _) (fun h => hne (hinj h)) _ hK
  have hcard := card_ltPairs_real N
  have hpair := sum_ltPairs_inner_pow hn
  have hL : ∑ p ∈ ErrorControl.ltPairs N, (-(Real.log 2) / 2 + 1 / 2 *
      ∑ k ∈ range (2 * M + 1), inner ℝ (X p.1) (X p.2) ^ (k + 1) / ((k : ℝ) + 1)) =
      -(Real.log 2) / 2 * (((N : ℝ) ^ 2 - N) / 2) +
        1 / 2 * ∑ k ∈ range (2 * M + 1), ((Ssum X (k + 1) - N) / 2) / ((k : ℝ) + 1) := by
    rw [Finset.sum_add_distrib, Finset.sum_const, nsmul_eq_mul, hcard, ← Finset.mul_sum,
      Finset.sum_comm]
    simp only [← Finset.sum_div, hpair]
    ring
  have hsplit : ∑ k ∈ range (2 * M + 1), ((Ssum X (k + 1) - N) / 2) / ((k : ℝ) + 1) =
      1 / 2 * ∑ k ∈ range (2 * M + 1), Ssum X (k + 1) / ((k : ℝ) + 1) -
        (N : ℝ) / 2 * ∑ k ∈ range (2 * M + 1), 1 / ((k : ℝ) + 1) := by
    rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun k _ => ?_
    ring
  have hinj2 : Set.InjOn (fun j : ℕ => 2 * j + 1) (range M) := fun x _ y _ h => by
    have h' : 2 * x + 1 = 2 * y + 1 := h
    omega
  have hF : ∀ k : ℕ, 0 ≤ Ssum X (k + 1) / ((k : ℝ) + 1) := fun k =>
    div_nonneg (sum_inner_pow_nonneg X (k + 1)) (by positivity)
  have hsel : (N : ℝ) ^ 2 * ∑ j ∈ range M, 1 / ((2 * (j : ℝ) + 2) * (2 * j + 3)) ≤
      ∑ k ∈ range (2 * M + 1), Ssum X (k + 1) / ((k : ℝ) + 1) := by
    calc (N : ℝ) ^ 2 * ∑ j ∈ range M, 1 / ((2 * (j : ℝ) + 2) * (2 * j + 3))
        = ∑ j ∈ range M, (N : ℝ) ^ 2 * (1 / ((2 * (j : ℝ) + 2) * (2 * j + 3))) := by
          rw [Finset.mul_sum]
      _ ≤ ∑ j ∈ range M, Ssum X (2 * j + 1 + 1) / (((2 * j + 1 : ℕ) : ℝ) + 1) := by
          refine Finset.sum_le_sum fun j _ => ?_
          have h1 := sq_card_div_le_sum_inner_pow X hn (j + 1)
          have e : 2 * j + 1 + 1 = 2 * (j + 1) := by ring
          rw [e]
          have hpos : (0 : ℝ) < ((2 * j + 1 : ℕ) : ℝ) + 1 := by positivity
          rw [le_div_iff₀ hpos]
          unfold Ssum
          calc (N : ℝ) ^ 2 * (1 / ((2 * (j : ℝ) + 2) * (2 * j + 3))) *
                (((2 * j + 1 : ℕ) : ℝ) + 1)
              = (N : ℝ) ^ 2 / (2 * ((j + 1 : ℕ) : ℝ) + 1) := by
                push_cast
                field_simp
                ring
            _ ≤ _ := h1
      _ = ∑ k ∈ (range M).image (fun j => 2 * j + 1), Ssum X (k + 1) / ((k : ℝ) + 1) :=
          (Finset.sum_image (f := fun k => Ssum X (k + 1) / ((k : ℝ) + 1)) hinj2).symm
      _ ≤ ∑ k ∈ range (2 * M + 1), Ssum X (k + 1) / ((k : ℝ) + 1) := by
          apply Finset.sum_le_sum_of_subset_of_nonneg
          · intro k hk
            rw [Finset.mem_image] at hk
            obtain ⟨j, hj, rfl⟩ := hk
            rw [Finset.mem_range] at hj ⊢
            omega
          · intro k _ _
            exact hF k
  rw [hL, hsplit] at hB
  linarith

/-- **Lower bound**: `V(X) ≥ (κ/2) N² - (1/4) N log N - (3/8) N` with `κ = 1/2 - log 2`,
for every admissible `X` and `N ≥ 1`. -/
theorem V_ge_main {N : ℕ} (hN : 1 ≤ N) {X : Config N} (hX : Adm N X) :
    (1 / 2 - Real.log 2) / 2 * (N : ℝ) ^ 2 - 1 / 4 * N * Real.log N - 3 / 8 * N ≤ V N X := by
  have h := V_ge_general hX (N - 1)
  have hB := alt_partial_ge (N - 1)
  have hH := sum_inv_le_one_add_log (2 * (N - 1) + 1)
  have hN' : (1 : ℝ) ≤ N := by exact_mod_cast hN
  have hNpos : (0 : ℝ) < N := by linarith
  have hN1 : ((N - 1 : ℕ) : ℝ) = (N : ℝ) - 1 := by rw [Nat.cast_sub hN]; simp
  have e0 : 2 * ((N : ℝ) - 1) + 2 = 2 * N := by ring
  rw [hN1, e0] at hB
  have hK : ((2 * (N - 1) + 1 : ℕ) : ℝ) = 2 * (N : ℝ) - 1 := by
    push_cast [hN1]; ring
  rw [hK] at hH
  have hlog : Real.log (2 * (N : ℝ) - 1) ≤ Real.log 2 + Real.log N := by
    rw [← Real.log_mul (by norm_num) hNpos.ne']
    exact Real.log_le_log (by linarith) (by linarith)
  have hB' := mul_le_mul_of_nonneg_left hB (by positivity : (0 : ℝ) ≤ (N : ℝ) ^ 2 / 4)
  have hBexp : (N : ℝ) ^ 2 / 4 * (1 - Real.log 2 - 1 / (2 * N)) =
      (N : ℝ) ^ 2 / 4 * (1 - Real.log 2) - N / 8 := by
    field_simp
    ring
  have hH' := mul_le_mul_of_nonneg_left (hH.trans (by linarith [hlog]) :
      ∑ k ∈ range (2 * (N - 1) + 1), 1 / ((k : ℝ) + 1) ≤ 1 + (Real.log 2 + Real.log N))
    (by positivity : (0 : ℝ) ≤ (N : ℝ) / 4)
  linarith

/-- **Lower bound for `V_N^*`**: `V_N^* ≥ (κ/2) N² - (1/4) N log N - (3/8) N`, `N ≥ 1`. -/
theorem Vstar_ge_main {N : ℕ} (hN : 1 ≤ N) :
    (1 / 2 - Real.log 2) / 2 * (N : ℝ) ^ 2 - 1 / 4 * N * Real.log N - 3 / 8 * N ≤ Vstar N := by
  obtain ⟨Y, hY⟩ := ErrorControl.adm_nonempty N
  refine le_csInf ⟨V N Y, Y, hY, rfl⟩ ?_
  rintro _ ⟨Z, hZ, rfl⟩
  exact V_ge_main hN hZ

end Smale7.LowerBound
