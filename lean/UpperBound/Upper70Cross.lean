import Mathlib
import UpperBound.RBCrossGlue

/-!
# Paper 2, `D_N ≤ 70 N^{2/3}`: ring count and cross-block pairs (items 3–5 of `U70-lean.md`)

For a ring configuration with the U4 hypotheses (`RBCrossGlue.ZonalRings K N m z`):

* **Lemma K** (`card_le`): `K ≤ 2.163 √N`.  For a northern ring `k` put
  `T_k = (u_k + m_k + 1)/2` (`= S_{k+1}`, `u_k = n(1 − z_k)`).  Then `T_k = T_{k−1} + m_k`,
  `T_{−1} = 1`, and `north_sq` (`m² ≥ (3/2)u`) with `m ≥ 3` gives `T_k ≤ (5/9)m_k²`, so
  `√T_k − √T_{k−1} ≥ m_k/(2√T_k) ≥ 3/(2√5) ≥ 0.67`.  At the last northern ring
  `T_k ≤ (n + n/20 + 1)/2 ≤ 0.525N`.  The south is the mirror image.
  (`RBConstruct.rings_le` has `2.7√N`, for `X_N` only.)
* **Polar factor** (`factor_polar'`): `Σ_{z_a ≥ ½} √m_a e^{m_a log ζ_a} ≤ 1.06`
  (`RBCrossGlue.factor_polar` has 202).  On such rings `e^{m log ζ} ≤ e^{−λm}`, `λ = ½ log 3`,
  and `√m e^{−λm} = √(m/3^m) =: gg m` for `m ∈ ℕ`; `gg` is antitone, `m_a ≥ μ(a)` from
  `m_a² ≥ 9a + 6` (`μ` tabulated for `a < 25`), and `gg m ≤ 41/m⁴` for `m ≥ 16` gives the tail
  `41 Σ_{a≥25} (9a + 6)^{−2} ≤ 41/1998`.
* **Same hemisphere** (`r0_bound'`): `r₀/(1 − r₀)³ ≤ 0.6066` for `r₀ = e^{−11/8}`
  (`RBCrossGlue.r0_bound` has `2/3`).
* **U4** (`cross_le'`): `Σ_{a<b, τa≠τb} P_ab ≤ 0.6066 Σ_{t∈τ(univ)} M_t + (3/2)((7/4)N^{1/4} + 1.06)²`.
-/

noncomputable section

namespace Paper2.Upper70

open Finset Smale7.ErrorControl

/-! ## Lemma K -/

/-- One step of the count: `T' = T + μ ≤ (5/9)μ²`, `T ≥ 1` give `√T + 0.67 ≤ √T'`. -/
theorem sqrt_step_K {T T' μ : ℝ} (hT : 1 ≤ T) (hμ : 0 ≤ μ) (hT' : T' = T + μ)
    (h59 : T' ≤ 5 / 9 * μ ^ 2) : Real.sqrt T + 0.67 ≤ Real.sqrt T' := by
  set a := Real.sqrt T
  set b := Real.sqrt T'
  have ha2 : a ^ 2 = T := Real.sq_sqrt (by linarith)
  have hb2 : b ^ 2 = T' := Real.sq_sqrt (by linarith)
  have ha0 : 0 ≤ a := Real.sqrt_nonneg _
  have hab : a ≤ b := Real.sqrt_le_sqrt (by linarith)
  have ha1 : 1 ≤ a := by rw [show (1 : ℝ) = Real.sqrt 1 by simp]; exact Real.sqrt_le_sqrt hT
  by_contra hc
  push Not at hc
  -- μ = (b − a)(b + a) < 0.67·2b, so μ² < 1.7956 b² ≤ 1.7956·(5/9) μ² < μ²
  have h1 : μ = (b - a) * (b + a) := by nlinarith
  have hμ0 : 0 < μ := by
    by_contra h0
    have : μ = 0 := by linarith
    have : T' ≤ 0 := by rw [this] at h59; linarith
    linarith
  have h2 : μ < 1.34 * b := by
    rw [h1]
    have : (b - a) * (b + a) ≤ (b - a) * (2 * b) :=
      mul_le_mul_of_nonneg_left (by linarith) (by linarith)
    nlinarith
  have h3 : μ ^ 2 < 1.7956 * b ^ 2 := by nlinarith
  nlinarith

section LemmaK

variable {K : ℕ} {N : ℝ} {m : ℕ → ℕ} {z : ℕ → ℝ}

/-- `T_k = (u_k + m_k + 1)/2 = S_{k+1}`. -/
def Tk (N : ℝ) (m : ℕ → ℕ) (z : ℕ → ℝ) (k : ℕ) : ℝ := ((N - 1) * (1 - z k) + m k + 1) / 2

theorem Tk_ge_one (h : RBCrossGlue.ZonalRings K N m z) {k : ℕ} (hk : k < K) : 1 ≤ Tk N m z k := by
  have := h.u_ge k hk
  have : (0 : ℝ) ≤ m k := by positivity
  unfold Tk; linarith

theorem Tk_le_north (h : RBCrossGlue.ZonalRings K N m z) {k : ℕ} (hk : k < K) (hz : 0 ≤ z k) :
    Tk N m z k ≤ 5 / 9 * (m k : ℝ) ^ 2 := by
  have h1 := h.north_sq k hk hz
  have h3 : (3 : ℝ) ≤ m k := by exact_mod_cast h.north_three k hk hz
  unfold Tk; nlinarith

theorem Tk_le_end (h : RBCrossGlue.ZonalRings K N m z) {k : ℕ} (hk : k < K) (hz : 0 ≤ z k) :
    Tk N m z k ≤ 0.525 * N := by
  have h1 := h.m_le k hk
  have hn := h.n_pos
  have h2 : (N - 1) * (1 - z k) ≤ N - 1 := by nlinarith
  unfold Tk; linarith

theorem north_sqrt_ge (h : RBCrossGlue.ZonalRings K N m z) :
    ∀ k, k < K → 0 ≤ z k → 1 + 0.67 * ((k : ℝ) + 1) ≤ Real.sqrt (Tk N m z k) := by
  intro k
  induction k with
  | zero =>
    intro hK hz
    have hf := h.first hK
    have hT : Tk N m z 0 = 1 + m 0 := by unfold Tk; rw [hf]; ring
    have := sqrt_step_K (T := 1) (T' := Tk N m z 0) (μ := m 0) le_rfl (by positivity) hT
      (Tk_le_north h hK hz)
    simp only [Real.sqrt_one] at this
    push_cast; linarith
  | succ k ih =>
    intro hk hz
    have hzk : 0 ≤ z k := hz.trans (h.z_succ_lt k hk).le
    have h1 := ih (by omega) hzk
    have hs := h.step k hk
    have hT : Tk N m z (k + 1) = Tk N m z k + m (k + 1) := by unfold Tk; linarith
    have := sqrt_step_K (Tk_ge_one h (by omega : k < K)) (by positivity) hT
      (Tk_le_north h hk hz)
    push_cast; linarith

/-- Number of northern rings: `≤ (√(0.525N) − 1)/0.67`. -/
theorem north_card_le (h : RBCrossGlue.ZonalRings K N m z) :
    (((range K).filter (fun k => 0 ≤ z k)).card : ℝ) ≤ (Real.sqrt (0.525 * N) - 1) / 0.67 := by
  set B := (Real.sqrt (0.525 * N) - 1) / 0.67 with hB
  have hN := h.hN
  have hB0 : 0 ≤ B := by
    have : (1 : ℝ) ≤ Real.sqrt (0.525 * N) := by
      rw [show (1 : ℝ) = Real.sqrt 1 by simp]; exact Real.sqrt_le_sqrt (by linarith)
    rw [hB]; apply div_nonneg (by linarith) (by norm_num)
  have hsub : (range K).filter (fun k => 0 ≤ z k) ⊆ range ⌊B⌋₊ := by
    intro k hk
    rw [mem_filter, mem_range] at hk
    rw [mem_range]
    have h1 := north_sqrt_ge h k hk.1 hk.2
    have h2 : Real.sqrt (Tk N m z k) ≤ Real.sqrt (0.525 * N) :=
      Real.sqrt_le_sqrt (Tk_le_end h hk.1 hk.2)
    have h3 : ((k + 1 : ℕ) : ℝ) ≤ B := by
      rw [hB, le_div_iff₀ (by norm_num)]; push_cast; linarith
    have := Nat.le_floor h3
    omega
  calc (((range K).filter (fun k => 0 ≤ z k)).card : ℝ) ≤ ((range ⌊B⌋₊).card : ℝ) := by
        exact_mod_cast card_le_card hsub
    _ = (⌊B⌋₊ : ℝ) := by rw [card_range]
    _ ≤ B := Nat.floor_le hB0

/-- **Lemma K.** `K ≤ 2.163 √N`. -/
theorem card_le (h : RBCrossGlue.ZonalRings K N m z) : (K : ℝ) ≤ 2.163 * Real.sqrt N := by
  have hN := h.hN
  have hn := north_card_le h
  have hs := north_card_le h.mirror
  -- the southern rings inject into the northern rings of the mirror
  have hinj : ((range K).filter (fun k => ¬ 0 ≤ z k)).card ≤
      ((range K).filter (fun k => 0 ≤ -z (K - 1 - k))).card := by
    apply card_le_card_of_injOn (fun k => K - 1 - k)
    · intro k hk
      simp only [coe_filter, mem_range, Set.mem_setOf_eq] at hk ⊢
      refine ⟨by omega, ?_⟩
      rw [show K - 1 - (K - 1 - k) = k by omega]
      linarith [not_le.mp hk.2]
    · intro a ha b hb hab
      simp only [coe_filter, mem_range, Set.mem_setOf_eq] at ha hb
      simp only at hab
      omega
  have hK : ((range K).filter (fun k => 0 ≤ z k)).card +
      ((range K).filter (fun k => ¬ 0 ≤ z k)).card = K := by
    rw [card_filter_add_card_filter_not, card_range]
  have hKr : (K : ℝ) ≤ 2 * ((Real.sqrt (0.525 * N) - 1) / 0.67) := by
    have hinj' : (((range K).filter (fun k => ¬ 0 ≤ z k)).card : ℝ) ≤
        (((range K).filter (fun k => 0 ≤ -z (K - 1 - k))).card : ℝ) := by exact_mod_cast hinj
    have : (K : ℝ) = (((range K).filter (fun k => 0 ≤ z k)).card : ℝ) +
        (((range K).filter (fun k => ¬ 0 ≤ z k)).card : ℝ) := by exact_mod_cast hK.symm
    linarith
  have hsq : Real.sqrt (0.525 * N) ≤ 0.72458 * Real.sqrt N := by
    rw [Real.sqrt_mul (by norm_num)]
    have : Real.sqrt 0.525 ≤ 0.72458 := by
      rw [Real.sqrt_le_iff]; constructor <;> norm_num
    exact mul_le_mul_of_nonneg_right this (Real.sqrt_nonneg _)
  have hs0 := Real.sqrt_nonneg N
  have h2 : 2 * ((Real.sqrt (0.525 * N) - 1) / 0.67) ≤ 2.163 * Real.sqrt N := by
    rw [mul_div_assoc', div_le_iff₀ (by norm_num)]; linarith
  linarith

end LemmaK

/-! ## The polar factor -/

/-- `gg μ = √μ · e^{−(½ log 3) μ} = √(μ/3^μ)`. -/
def gg (μ : ℝ) : ℝ := Real.sqrt μ * Real.exp (-(Real.log 3 / 2 * μ))

theorem gg_nonneg (μ : ℝ) : 0 ≤ gg μ := by unfold gg; positivity

theorem gg_sq (μ : ℕ) : gg μ ^ 2 = (μ : ℝ) / 3 ^ μ := by
  unfold gg
  rw [mul_pow, Real.sq_sqrt (Nat.cast_nonneg _), ← Real.exp_nat_mul]
  have e : ((2 : ℕ) : ℝ) * -(Real.log 3 / 2 * μ) = -((μ : ℝ) * Real.log 3) := by push_cast; ring
  rw [e, Real.exp_neg, Real.exp_nat_mul, Real.exp_log (by norm_num), div_eq_mul_inv]

theorem gg_le_of_sq {μ : ℕ} {c : ℝ} (hc : 0 ≤ c) (h : (μ : ℝ) / 3 ^ μ ≤ c ^ 2) :
    gg μ ≤ c := by
  rw [← gg_sq] at h
  exact (pow_le_pow_iff_left₀ (gg_nonneg _) hc two_ne_zero).mp h

theorem gg_succ_le {μ : ℕ} (hpos : 1 ≤ μ) : gg ((μ + 1 : ℕ) : ℝ) ≤ gg (μ : ℝ) := by
  have h1 := gg_sq (μ + 1)
  have h2 := gg_sq μ
  have hμ : (1 : ℝ) ≤ μ := by exact_mod_cast hpos
  have h3 : ((μ + 1 : ℕ) : ℝ) / 3 ^ (μ + 1) ≤ (μ : ℝ) / 3 ^ μ := by
    rw [pow_succ, div_le_div_iff₀ (by positivity) (by positivity)]
    push_cast
    have : (0 : ℝ) < 3 ^ μ := by positivity
    nlinarith
  rw [← h1, ← h2] at h3
  exact (pow_le_pow_iff_left₀ (gg_nonneg _) (gg_nonneg _) two_ne_zero).mp h3

theorem gg_anti {a b : ℕ} (ha : 1 ≤ a) (hab : a ≤ b) : gg (b : ℝ) ≤ gg (a : ℝ) := by
  induction b, hab using Nat.le_induction with
  | base => exact le_rfl
  | succ b hab ih => exact (gg_succ_le (by omega)).trans ih

/-- `μ⁹ ≤ 1681·3^μ` for `μ ≥ 16`. -/
theorem pow_nine_le (μ : ℕ) (hμ : 16 ≤ μ) : (μ : ℝ) ^ 9 ≤ 1681 * 3 ^ μ := by
  induction μ, hμ using Nat.le_induction with
  | base => norm_num
  | succ μ hμ ih =>
    have h16 : (16 : ℝ) ≤ μ := by exact_mod_cast hμ
    have h1 : ((μ + 1 : ℕ) : ℝ) ≤ 17 / 16 * μ := by push_cast; linarith
    have h2 : ((μ + 1 : ℕ) : ℝ) ^ 9 ≤ (17 / 16 * μ) ^ 9 :=
      pow_le_pow_left₀ (by positivity) h1 9
    have h3 : (17 / 16 * (μ : ℝ)) ^ 9 ≤ 3 * (μ : ℝ) ^ 9 := by
      rw [mul_pow]
      have : (17 / 16 : ℝ) ^ 9 ≤ 3 := by norm_num
      exact mul_le_mul_of_nonneg_right this (by positivity)
    rw [pow_succ (3 : ℝ) μ]
    linarith

/-- `gg μ ≤ 41/μ⁴` for `μ ≥ 16`. -/
theorem gg_tail {μ : ℕ} (hμ : 16 ≤ μ) : gg (μ : ℝ) ≤ 41 / (μ : ℝ) ^ 4 := by
  have h16 : (16 : ℝ) ≤ μ := by exact_mod_cast hμ
  apply gg_le_of_sq (by positivity)
  rw [div_pow, div_le_div_iff₀ (by positivity) (by positivity)]
  have := pow_nine_le μ hμ
  have e : (μ : ℝ) * ((μ : ℝ) ^ 4) ^ 2 = (μ : ℝ) ^ 9 := by ring
  rw [e]; norm_num; linarith

/-- Lower bounds `μ(a) ≤ m` for `m² ≥ 9a + 6`, `a < 25`. -/
def μtab (a : ℕ) : ℕ :=
  [3, 4, 5, 6, 7, 8, 8, 9, 9, 10, 10, 11, 11, 12, 12, 12, 13, 13, 13, 14, 14, 14, 15, 15, 15].getD a 16

theorem μtab_spec : ∀ a < 25, (μtab a - 1) ^ 2 < 9 * a + 6 := by decide

theorem μtab_pos : ∀ a < 25, 1 ≤ μtab a := by decide

theorem μtab_le {a m : ℕ} (ha : a < 25) (hm : 9 * a + 6 ≤ m ^ 2) : μtab a ≤ m := by
  by_contra hc
  push Not at hc
  have h1 : m ≤ μtab a - 1 := by omega
  have h2 : m ^ 2 ≤ (μtab a - 1) ^ 2 := Nat.pow_le_pow_left h1 2
  have := μtab_spec a ha
  omega

theorem head_sum : ∑ j ∈ range 25, gg (μtab j : ℝ) ≤ 1.034 := by
  have e : ∑ j ∈ range 25, gg (μtab j : ℝ) = gg (3 : ℕ) + gg (4 : ℕ) + gg (5 : ℕ) + gg (6 : ℕ)
      + gg (7 : ℕ) + 2 * gg (8 : ℕ) + 2 * gg (9 : ℕ) + 2 * gg (10 : ℕ) + 2 * gg (11 : ℕ)
      + 3 * gg (12 : ℕ) + 3 * gg (13 : ℕ) + 3 * gg (14 : ℕ) + 3 * gg (15 : ℕ) := by
    simp only [Finset.sum_range_succ, Finset.sum_range_zero]
    simp only [μtab, List.getD_cons_succ, List.getD_cons_zero]
    push_cast
    ring
  rw [e]
  have b3 : gg (3 : ℕ) ≤ 0.33334 := gg_le_of_sq (by norm_num) (by norm_num)
  have b4 : gg (4 : ℕ) ≤ 0.22223 := gg_le_of_sq (by norm_num) (by norm_num)
  have b5 : gg (5 : ℕ) ≤ 0.1435 := gg_le_of_sq (by norm_num) (by norm_num)
  have b6 : gg (6 : ℕ) ≤ 0.0908 := gg_le_of_sq (by norm_num) (by norm_num)
  have b7 : gg (7 : ℕ) ≤ 0.0566 := gg_le_of_sq (by norm_num) (by norm_num)
  have b8 : gg (8 : ℕ) ≤ 0.035 := gg_le_of_sq (by norm_num) (by norm_num)
  have b9 : gg (9 : ℕ) ≤ 0.0214 := gg_le_of_sq (by norm_num) (by norm_num)
  have b10 : gg (10 : ℕ) ≤ 0.0131 := gg_le_of_sq (by norm_num) (by norm_num)
  have b11 : gg (11 : ℕ) ≤ 0.0079 := gg_le_of_sq (by norm_num) (by norm_num)
  have b12 : gg (12 : ℕ) ≤ 0.0048 := gg_le_of_sq (by norm_num) (by norm_num)
  have b13 : gg (13 : ℕ) ≤ 0.0029 := gg_le_of_sq (by norm_num) (by norm_num)
  have b14 : gg (14 : ℕ) ≤ 0.0018 := gg_le_of_sq (by norm_num) (by norm_num)
  have b15 : gg (15 : ℕ) ≤ 0.0011 := gg_le_of_sq (by norm_num) (by norm_num)
  linarith

/-- Telescoping tail: `Σ_{25 ≤ j < B} (9j + 6)^{−2} ≤ 1/1998 − 1/(9(9B − 3))`. -/
theorem tail_sum (B : ℕ) (hB : 25 ≤ B) :
    ∑ j ∈ Ico 25 B, 1 / (9 * (j : ℝ) + 6) ^ 2 ≤ 1 / 1998 - 1 / (9 * (9 * (B : ℝ) - 3)) := by
  induction B, hB using Nat.le_induction with
  | base => norm_num
  | succ B hB ih =>
    rw [Finset.sum_Ico_succ_top hB]
    have h25 : (25 : ℝ) ≤ B := by exact_mod_cast hB
    have key : 1 / (9 * (B : ℝ) + 6) ^ 2 ≤
        1 / (9 * (9 * (B : ℝ) - 3)) - 1 / (9 * (9 * ((B + 1 : ℕ) : ℝ) - 3)) := by
      push_cast
      have h1 : (0 : ℝ) < 9 * B - 3 := by linarith
      have h2 : (0 : ℝ) < 9 * B + 6 := by linarith
      have e : 1 / (9 * (9 * (B : ℝ) - 3)) - 1 / (9 * (9 * ((B : ℝ) + 1) - 3)) =
          1 / ((9 * B - 3) * (9 * B + 6)) := by
        rw [show 9 * (9 * ((B : ℝ) + 1) - 3) = 9 * (9 * B + 6) by ring]
        field_simp; ring
      rw [e, sq]
      exact one_div_le_one_div_of_le (by positivity)
        (mul_le_mul_of_nonneg_right (by linarith) h2.le)
    linarith

section Polar

variable {K : ℕ} {N : ℝ} {m : ℕ → ℕ} {z : ℕ → ℝ}

/-- `φ a`: the bound for the polar ring of index `a`. -/
def phiP (a : ℕ) : ℝ := if a < 25 then gg (μtab a : ℝ) else 41 / (9 * (a : ℝ) + 6) ^ 2

theorem phiP_nonneg (a : ℕ) : 0 ≤ phiP a := by
  unfold phiP; split_ifs
  · exact gg_nonneg _
  · positivity

theorem sum_phiP_le (B : ℕ) : ∑ j ∈ range B, phiP j ≤ 1.06 := by
  have h1 : ∑ j ∈ range B, phiP j ≤ ∑ j ∈ range (max B 25), phiP j :=
    sum_le_sum_of_subset_of_nonneg (range_subset_range.mpr (le_max_left _ _))
      (fun j _ _ => phiP_nonneg j)
  rw [← Finset.sum_range_add_sum_Ico _ (le_max_right B 25)] at h1
  have h2 : ∑ j ∈ range 25, phiP j = ∑ j ∈ range 25, gg (μtab j : ℝ) :=
    sum_congr rfl fun j hj => by unfold phiP; rw [if_pos (mem_range.mp hj)]
  have h3 : ∑ j ∈ Ico 25 (max B 25), phiP j = 41 * ∑ j ∈ Ico 25 (max B 25), 1 / (9 * (j : ℝ) + 6) ^ 2 := by
    rw [mul_sum]
    refine sum_congr rfl fun j hj => ?_
    unfold phiP; rw [if_neg (by have := (mem_Ico.mp hj).1; omega)]; ring
  have h4 := tail_sum (max B 25) (le_max_right _ _)
  have h5 : 0 ≤ 1 / (9 * (9 * ((max B 25 : ℕ) : ℝ) - 3)) := by
    have : (25 : ℝ) ≤ ((max B 25 : ℕ) : ℝ) := by exact_mod_cast le_max_right B 25
    apply div_nonneg (by norm_num); nlinarith
  have h6 := head_sum
  rw [h2, h3] at h1
  linarith

/-- **Polar part of `F_𝒩`, sharp form.** `Σ_{z_a ≥ ½} √m_a e^{m_a log ζ_a} ≤ 1.06`. -/
theorem factor_polar' (h : RBCrossGlue.ZonalRings K N m z) :
    ∑ a ∈ univ.filter (fun a : Fin K => 0 ≤ z a ∧ ¬ z a < 1 / 2),
        Real.sqrt (m a) * Real.exp ((m a : ℝ) * Real.log (RBUpper.zeta (z a))) ≤ 1.06 := by
  set s := univ.filter (fun a : Fin K => 0 ≤ z a ∧ ¬ z a < 1 / 2)
  have hterm : ∀ a ∈ s, Real.sqrt (m a) * Real.exp ((m a : ℝ) * Real.log (RBUpper.zeta (z a))) ≤
      phiP a := by
    intro a ha
    simp only [s, mem_filter, mem_univ, true_and, not_lt] at ha
    have hL := RBCross.half_log_three_le_neg_log_zeta ha.2 (h.z_lt_one a a.isLt)
    have hm0 : (0 : ℝ) ≤ m a := by positivity
    have h1 : Real.sqrt (m a) * Real.exp ((m a : ℝ) * Real.log (RBUpper.zeta (z a))) ≤
        gg (m a : ℝ) := by
      unfold gg
      apply mul_le_mul_of_nonneg_left _ (Real.sqrt_nonneg _)
      apply Real.exp_le_exp.mpr
      nlinarith [mul_le_mul_of_nonneg_left hL hm0]
    have hsq := h.north_rank_sq a a.isLt ha.1
    have hsqN : 9 * (a : ℕ) + 6 ≤ m a ^ 2 := by exact_mod_cast hsq
    have h3 : 3 ≤ m a := h.north_three a a.isLt ha.1
    refine h1.trans ?_
    unfold phiP
    split_ifs with h25
    · exact gg_anti (μtab_pos _ h25) (μtab_le h25 hsqN)
    · push Not at h25
      have h16 : 16 ≤ m a := by
        by_contra hc; push Not at hc
        have : m a ^ 2 ≤ 15 ^ 2 := Nat.pow_le_pow_left (by omega) 2
        omega
      refine (gg_tail h16).trans ?_
      have hpos : (0 : ℝ) < 9 * (a : ℕ) + 6 := by positivity
      rw [div_le_div_iff_of_pos_left (by norm_num) (by positivity) (by positivity)]
      have : ((9 * (a : ℕ) + 6 : ℕ) : ℝ) ≤ ((m a ^ 2 : ℕ) : ℝ) := by exact_mod_cast hsqN
      push_cast at this
      have e : (m a : ℝ) ^ 4 = ((m a : ℝ) ^ 2) ^ 2 := by ring
      rw [e]
      exact pow_le_pow_left₀ hpos.le this 2
  calc ∑ a ∈ s, Real.sqrt (m a) * Real.exp ((m a : ℝ) * Real.log (RBUpper.zeta (z a)))
      ≤ ∑ a ∈ s, phiP a := sum_le_sum hterm
    _ = ∑ j ∈ s.map Fin.valEmbedding, phiP j := by rw [sum_map]; rfl
    _ ≤ ∑ j ∈ range K, phiP j := by
        apply sum_le_sum_of_subset_of_nonneg _ (fun j _ _ => phiP_nonneg j)
        intro j hj
        obtain ⟨a, -, rfl⟩ := mem_map.mp hj
        exact mem_range.mpr a.isLt
    _ ≤ 1.06 := sum_phiP_le K

end Polar

/-! ## U4 with the new constants -/

section Cross

variable {K : ℕ} {N : ℝ} {m : ℕ → ℕ} {z : ℕ → ℝ}

/-- **G8c, north, sharp polar part.** `F_𝒩 ≤ (7/4) N^{1/4} + 1.06`. -/
theorem factor_north' (h : RBCrossGlue.ZonalRings K N m z) :
    ∑ a ∈ univ.filter (fun a : Fin K => 0 ≤ z a),
        Real.sqrt (m a) * Real.exp ((m a : ℝ) * Real.log (RBUpper.zeta (z a))) ≤
      7 / 4 * Real.sqrt (Real.sqrt N) + 1.06 := by
  rw [← sum_filter_add_sum_filter_not (univ.filter (fun a : Fin K => 0 ≤ z a))
    (fun a => z a < 1 / 2), filter_filter, filter_filter]
  linarith [h.factor_equator, factor_polar' h]

/-- **G8c, south (mirror).** -/
theorem factor_south' (h : RBCrossGlue.ZonalRings K N m z) :
    ∑ b ∈ univ.filter (fun b : Fin K => z b < 0),
        Real.sqrt (m b) * Real.exp (-((m b : ℝ) * Real.log (RBUpper.zeta (z b)))) ≤
      7 / 4 * Real.sqrt (Real.sqrt N) + 1.06 := by
  refine le_trans ?_ (factor_north' h.mirror)
  rw [sum_filter, sum_filter, ← Equiv.sum_comp Fin.revPerm]
  apply sum_le_sum
  intro a _
  simp only [Fin.revPerm_apply, Fin.val_rev]
  rw [show K - ((a : ℕ) + 1) = K - 1 - a by omega]
  split_ifs with h1 h2 h2
  · rw [RBCrossGlue.log_zeta_neg, mul_neg]
  · exact absurd (by linarith) h2
  · positivity
  · exact le_rfl

/-- `e^{−11/8} ≤ 0.25291` (`e^{11/8} = e·(e^{1/16})⁶`). -/
theorem exp_neg_11_8_le : Real.exp (-(11 / 8)) ≤ 0.25291 := by
  have h1 := Real.exp_one_gt_d9
  have h2 := Real.quadratic_le_exp_of_nonneg (show (0 : ℝ) ≤ 1 / 16 by norm_num)
  have e : Real.exp (11 / 8) = Real.exp 1 * Real.exp (1 / 16) ^ 6 := by
    rw [← Real.exp_nat_mul, ← Real.exp_add]; norm_num
  have h3 : (1 + 1 / 16 + (1 / 16) ^ 2 / 2 : ℝ) ^ 6 ≤ Real.exp (1 / 16) ^ 6 :=
    pow_le_pow_left₀ (by norm_num) h2 6
  have h4 : (1 / 0.25291 : ℝ) ≤ Real.exp (11 / 8) := by
    rw [e]
    have h5 : (0 : ℝ) ≤ Real.exp (1 / 16) ^ 6 := by positivity
    have h6 := mul_le_mul h1.le h3 (by norm_num) (Real.exp_pos 1).le
    norm_num at h6 ⊢
    linarith
  rw [Real.exp_neg, ← one_div, one_div_le (Real.exp_pos _) (by norm_num)]
  exact h4

/-- `r₀/(1 − r₀)³ ≤ 0.6066` for `r₀ = e^{−11/8}`. -/
theorem r0_bound' : Real.exp (-(11 / 8)) / (1 - Real.exp (-(11 / 8))) ^ 3 ≤ 0.6066 := by
  have hr := exp_neg_11_8_le
  have hr0 := Real.exp_pos (-(11 / 8))
  set r := Real.exp (-(11 / 8))
  have h1r : (0.74709 : ℝ) ≤ 1 - r := by linarith
  have hp : (0.74709 : ℝ) ^ 3 ≤ (1 - r) ^ 3 := pow_le_pow_left₀ (by norm_num) h1r 3
  rw [div_le_iff₀ (by positivity)]
  nlinarith

/-- **Theorem U4 (sharp Lean form).**
`Σ_{a<b, τa≠τb} P_ab ≤ 0.6066 Σ_{t∈τ(univ)} M_t + (3/2)((7/4)N^{1/4} + 1.06)²`. -/
theorem cross_le' (h : RBCrossGlue.ZonalRings K N m z) (τ : Fin K → ℕ) (hτ : Monotone τ)
    (M : ℕ → ℝ) (hmM : ∀ a : Fin K, (m a : ℝ) = M (τ a)) (χ : Fin K → Fin K → ℝ) :
    ∑ q ∈ univ.filter (fun q : Fin K × Fin K => q.1 < q.2 ∧ τ q.1 ≠ τ q.2),
        -(1 / 2) * ((Nat.gcd (m q.1) (m q.2) : ℝ) *
          Real.log (1 - 2 * RBUpper.ringRho (z q.1) (z q.2) (m q.1) (m q.2) * Real.cos (χ q.1 q.2) +
            RBUpper.ringRho (z q.1) (z q.2) (m q.1) (m q.2) ^ 2)) ≤
      0.6066 * ∑ t ∈ univ.image τ, M t + 3 / 2 * (7 / 4 * Real.sqrt (Real.sqrt N) + 1.06) ^ 2 := by
  have hmpos : ∀ a : Fin K, 0 < m a := fun a => h.m_pos a a.isLt
  have hr0 : Real.exp (-(11 / 8)) < 1 := by
    rw [Real.exp_lt_one_iff]; norm_num
  have hsame := RBCross.cross_same_le (fun a : Fin K => m a) hmpos τ hτ
    (fun a b : Fin K => (0 ≤ z a ↔ 0 ≤ z b)) M hmM
    (fun a b : Fin K => RBUpper.ringRho (z a) (z b) (m a) (m b)) χ (Real.exp_pos _).le hr0
    (fun a b _ _ _ => RBCrossGlue.ringRho_nonneg _ _ _ _)
    (fun a b hab _ hP => h.rho_same hab b.isLt hP)
  have hQ : ∀ a b : Fin K, (a < b ∧ τ a ≠ τ b ∧ ¬ (0 ≤ z a ↔ 0 ≤ z b)) → 0 ≤ z a ∧ ¬ 0 ≤ z b := by
    rintro a b ⟨hab, _, hP⟩
    have hz : z b < z a := h.z_strict hab b.isLt
    refine ⟨?_, ?_⟩
    · by_contra ha
      exact hP (iff_of_false ha (fun hb => ha (hb.trans hz.le)))
    · intro hb
      exact hP (iff_of_true (hb.trans hz.le) hb)
  have hopp := RBCross.cross_opposite_le (fun a : Fin K => m a) hmpos (fun a : Fin K => 0 ≤ z a)
    (fun a b : Fin K => a < b ∧ τ a ≠ τ b ∧ ¬ (0 ≤ z a ↔ 0 ≤ z b)) hQ
    (fun a b : Fin K => RBUpper.ringRho (z a) (z b) (m a) (m b)) χ
    (fun a : Fin K => Real.exp ((m a : ℝ) * Real.log (RBUpper.zeta (z a))))
    (fun b : Fin K => Real.exp (-((m b : ℝ) * Real.log (RBUpper.zeta (z b)))))
    (r := 1 / 3) (by norm_num)
    (fun a b _ _ => RBCrossGlue.ringRho_nonneg _ _ _ _)
    (fun a b ha hb => (h.rho_opp a.isLt b.isLt ha (lt_of_not_ge hb)).1)
    (fun a b ha hb => (h.rho_opp a.isLt b.isLt ha (lt_of_not_ge hb)).2)
  beta_reduce at hsame hopp
  simp only [not_le] at hopp
  have hFN := factor_north' h
  have hFS := factor_south' h
  set A := 7 / 4 * Real.sqrt (Real.sqrt N) + 1.06
  have hFN0 : 0 ≤ ∑ a ∈ univ.filter (fun a : Fin K => 0 ≤ z a),
      Real.sqrt (m a) * Real.exp ((m a : ℝ) * Real.log (RBUpper.zeta (z a))) :=
    sum_nonneg (fun _ _ => by positivity)
  have hFS0 : 0 ≤ ∑ b ∈ univ.filter (fun b : Fin K => z b < 0),
      Real.sqrt (m b) * Real.exp (-((m b : ℝ) * Real.log (RBUpper.zeta (z b)))) :=
    sum_nonneg (fun _ _ => by positivity)
  have hprod := mul_le_mul hFN hFS hFS0 (by positivity)
  have hM0 : 0 ≤ ∑ t ∈ univ.image τ, M t := by
    apply sum_nonneg
    intro t ht
    obtain ⟨a, _, rfl⟩ := mem_image.mp ht
    rw [← hmM]; positivity
  have hsame' := hsame.trans (mul_le_mul_of_nonneg_right r0_bound' hM0)
  rw [← sum_filter_add_sum_filter_not _ (fun q : Fin K × Fin K => (0 ≤ z q.1 ↔ 0 ≤ z q.2)),
    filter_filter, filter_filter]
  have e1 : univ.filter (fun q : Fin K × Fin K => (q.1 < q.2 ∧ τ q.1 ≠ τ q.2) ∧
      (0 ≤ z q.1 ↔ 0 ≤ z q.2)) =
      univ.filter (fun q : Fin K × Fin K => q.1 < q.2 ∧ τ q.1 ≠ τ q.2 ∧
        (0 ≤ z q.1 ↔ 0 ≤ z q.2)) := by
    ext q; simp only [mem_filter, mem_univ, true_and, and_assoc]
  have e2 : univ.filter (fun q : Fin K × Fin K => (q.1 < q.2 ∧ τ q.1 ≠ τ q.2) ∧
      ¬ (0 ≤ z q.1 ↔ 0 ≤ z q.2)) =
      univ.filter (fun q : Fin K × Fin K => q.1 < q.2 ∧ τ q.1 ≠ τ q.2 ∧
        ¬ (0 ≤ z q.1 ↔ 0 ≤ z q.2)) := by
    ext q; simp only [mem_filter, mem_univ, true_and, and_assoc]
  rw [e1, e2]
  have hopp' := hopp.trans (div_le_div_of_nonneg_right hprod (by norm_num))
  have e3 : A * A / (1 - 1 / 3) = 3 / 2 * A ^ 2 := by ring
  rw [e3] at hopp'
  linarith

end Cross

end Paper2.Upper70
