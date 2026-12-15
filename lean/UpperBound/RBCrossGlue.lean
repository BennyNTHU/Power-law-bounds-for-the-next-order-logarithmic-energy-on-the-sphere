import Mathlib
import UpperBound.RBCross

/-!
# Route B, glue G8: hypotheses of the U4 bounds from the ring configuration

Paper: `tasks/active/RB-U4-notes.md` (Lemmas 2–7, §G8 Lean); assembly plan:
`tasks/active/RB-U7-notes.md` §5.2 (G8a, G8b, G8c).

`ErrorControl.RBCross` proves the abstract U4 inequalities `cross_same_le` and
`cross_opposite_le`.  This file derives their hypotheses from the ring-configuration facts
(H1) zonal heights, (H2) strain `|σ_k| ≤ 1/4`, (H4) `N ≥ 2000`, packaged in `ZonalRings`, and
combines them with an arbitrary monotone block index (H3) into the U4 theorem `cross_le`.

Rings are indexed by `k < K` (north to south) through `m : ℕ → ℕ`, `z : ℕ → ℝ`; values at
`k ≥ K` are irrelevant.  `n = N - 1`, `s₀ = π√3/2`.

* (H1) `first`, `step`, `last`: `n(1 - z₀) = m₀ + 1`, `n(z_k - z_{k+1}) = m_k + m_{k+1}`,
  `n(1 + z_{K-1}) = m_{K-1} + 1` (equivalent to `z_k = (S′_k - S_k)/n` given `Σ m = N - 2`).
* (H2) `lo`, `hi`: `9 s₀N(1 - z_k²) ≤ 16 m_k² ≤ 25 s₀N(1 - z_k²)`, i.e. `(3/4)Y_k ≤ m_k ≤ (5/4)Y_k`
  with `Y_k² = s₀N(1 - z_k²)`.  (`strain_lo_of_u`, `strain_hi_of_u` convert from the
  `u = n(1 - z)` form of `RBConstruct.GoodU`.)
* (H4) `hN`: `2000 ≤ N`.

Hemispheres: north `0 ≤ z`, south `z < 0` (strict, RB-U7 mismatch M6).

Main results:
* G8a `rho_same` : same hemisphere, `a < b`: `ρ_ab ≤ (e^{-11/8})^{b-a}`.
  Ingredients: `step_north` (instance of `RBCross.step_decay`), Lemma 2 facts `m_le`
  (`20 m ≤ n`), `north_sq` (`m² ≥ (3/2) u`), `north_three` (`m ≥ 3`), `north_u_ge`
  (`u_k ≥ 6k + 4`); the south case by the mirror `ZonalRings.mirror`.
* G8b `rho_opp` : `a` north, `b` south: `ρ_ab ≤ 1/3` and `ρ_ab ≤ x_a y_b`,
  `x_a = e^{m_a log ζ_a}`, `y_b = e^{-m_b log ζ_b}`.
* G8c `factor_north`, `factor_south` : `Σ √m x ≤ (7/4) N^{1/4} + 202` (both hemispheres).
* U4 `cross_le` : `Σ_{a<b, τa≠τb} P_ab ≤ (2/3) Σ_{t∈τ(univ)} M_t + (3/2)((7/4)N^{1/4} + 202)²`,
  and `cross_le_sqrt` : `≤ (2/3) Σ M_t + 10√N + 122500`.
-/

noncomputable section

namespace Smale7
namespace ErrorControl
namespace RBCrossGlue

open Finset

/-- `s₀ = π√3/2` (same formula as `RBConstruct.s0`). -/
def s0 : ℝ := Real.pi * Real.sqrt 3 / 2

theorem s0_ge : (272 : ℝ) / 100 ≤ s0 := by
  have hp := Real.pi_gt_d4
  have h3 : (1732 : ℝ) / 1000 ≤ Real.sqrt 3 :=
    Real.le_sqrt_of_sq_le (by norm_num)
  unfold s0
  nlinarith [Real.pi_pos]

theorem s0_le : s0 ≤ (2721 : ℝ) / 1000 := by
  have hp := Real.pi_lt_d4
  have h3 : Real.sqrt 3 ≤ (17321 : ℝ) / 10000 := by
    rw [Real.sqrt_le_left (by norm_num)]
    norm_num
  have h0 := Real.sqrt_nonneg 3
  unfold s0
  nlinarith [Real.pi_pos]

/-- The hypotheses (H1), (H2), (H4) of RB-U4 for rings `k < K` (north to south), with
`n = N - 1`. -/
structure ZonalRings (K : ℕ) (N : ℝ) (m : ℕ → ℕ) (z : ℕ → ℝ) : Prop where
  hN : 2000 ≤ N
  first : 0 < K → (N - 1) * (1 - z 0) = m 0 + 1
  last : 0 < K → (N - 1) * (1 + z (K - 1)) = m (K - 1) + 1
  step : ∀ k, k + 1 < K → (N - 1) * (z k - z (k + 1)) = m k + m (k + 1)
  lo : ∀ k, k < K → 9 * (s0 * N * (1 - z k ^ 2)) ≤ 16 * (m k : ℝ) ^ 2
  hi : ∀ k, k < K → 16 * (m k : ℝ) ^ 2 ≤ 25 * (s0 * N * (1 - z k ^ 2))

/-- (H2) lower half from the `u`-form `9 s₀N u(2n - u) ≤ 16 n² m²`, `u = n(1 - z)`. -/
theorem strain_lo_of_u {N n u z μ : ℝ} (hn : 0 < n) (hu : u = n * (1 - z))
    (h : 9 * (s0 * N * u * (2 * n - u)) ≤ 16 * (n ^ 2 * μ ^ 2)) :
    9 * (s0 * N * (1 - z ^ 2)) ≤ 16 * μ ^ 2 := by
  have e : 9 * (s0 * N * u * (2 * n - u)) = n ^ 2 * (9 * (s0 * N * (1 - z ^ 2))) := by
    rw [hu]; ring
  have e2 : 16 * (n ^ 2 * μ ^ 2) = n ^ 2 * (16 * μ ^ 2) := by ring
  rw [e, e2] at h
  exact le_of_mul_le_mul_left h (by positivity)

/-- (H2) upper half from the `u`-form `16 n² m² ≤ 25 s₀N u(2n - u)`, `u = n(1 - z)`. -/
theorem strain_hi_of_u {N n u z μ : ℝ} (hn : 0 < n) (hu : u = n * (1 - z))
    (h : 16 * (n ^ 2 * μ ^ 2) ≤ 25 * (s0 * N * u * (2 * n - u))) :
    16 * μ ^ 2 ≤ 25 * (s0 * N * (1 - z ^ 2)) := by
  have e : 25 * (s0 * N * u * (2 * n - u)) = n ^ 2 * (25 * (s0 * N * (1 - z ^ 2))) := by
    rw [hu]; ring
  have e2 : 16 * (n ^ 2 * μ ^ 2) = n ^ 2 * (16 * μ ^ 2) := by ring
  rw [e, e2] at h
  exact le_of_mul_le_mul_left h (by positivity)

/-! ### `ζ` under `z ↦ -z` -/

theorem zeta_neg (x : ℝ) : RBUpper.zeta (-x) = (RBUpper.zeta x)⁻¹ := by
  unfold RBUpper.zeta
  rw [show (1 : ℝ) - -x = 1 + x by ring, show (1 : ℝ) + -x = 1 - x by ring, ← inv_div,
    Real.sqrt_inv]

theorem log_zeta_neg (x : ℝ) : Real.log (RBUpper.zeta (-x)) = -Real.log (RBUpper.zeta x) := by
  rw [zeta_neg, Real.log_inv]

theorem ringRho_neg (za zb : ℝ) (ma mb : ℕ) :
    RBUpper.ringRho (-zb) (-za) mb ma = RBUpper.ringRho za zb ma mb := by
  unfold RBUpper.ringRho
  rw [zeta_neg, zeta_neg, inv_div_inv, Nat.lcm_comm]

theorem ringRho_nonneg (za zb : ℝ) (ma mb : ℕ) : 0 ≤ RBUpper.ringRho za zb ma mb := by
  unfold RBUpper.ringRho RBUpper.zeta
  positivity

/-- `(27/64)s₀N ≤ μ²` from `9s₀N(1 - x²) ≤ 16μ²` and `x² ≤ 1/4`. -/
theorem sq_of_quarter {N x μ : ℝ} (hlo : 9 * (s0 * N * (1 - x ^ 2)) ≤ 16 * μ ^ 2)
    (hx : x ^ 2 ≤ 1 / 4) (hN : 0 ≤ N) : 27 / 64 * s0 * N ≤ μ ^ 2 := by
  have hsN : 0 ≤ s0 * N := mul_nonneg (by linarith [s0_ge]) hN
  have := mul_le_mul_of_nonneg_left (show 3 / 4 ≤ 1 - x ^ 2 by linarith) hsN
  linarith

/-- `1.14 ≤ L` from `(27/64)s₀N ≤ μ²`, `μ ≤ n d`, `μ d ≤ L`, `0 < n ≤ N`. -/
theorem opp_case {n N μ d L : ℝ} (hn : 0 < n) (hnN : n ≤ N) (hsq : 27 / 64 * s0 * N ≤ μ ^ 2)
    (hμ0 : 0 ≤ μ) (hd : μ ≤ n * d) (hL : μ * d ≤ L) : 114 / 100 ≤ L := by
  have e1 : μ ^ 2 ≤ n * (μ * d) := by
    have := mul_le_mul_of_nonneg_left hd hμ0
    calc μ ^ 2 = μ * μ := sq μ
      _ ≤ μ * (n * d) := this
      _ = n * (μ * d) := by ring
  have e2 : n * (μ * d) ≤ n * L := mul_le_mul_of_nonneg_left hL hn.le
  have e3 : 27 / 64 * (272 / 100) * N ≤ 27 / 64 * s0 * N := by
    have := mul_le_mul_of_nonneg_right s0_ge (show 0 ≤ 27 / 64 * N by linarith)
    linarith
  have e4 : n * (114 / 100) ≤ n * L := by linarith
  exact le_of_mul_le_mul_left e4 hn

/-- `⌊y⌋₊ < ⌊x⌋₊` if `0 ≤ y` and `y + 1 ≤ x`. -/
theorem floor_lt_floor_of {x y : ℝ} (hy : 0 ≤ y) (hxy : y + 1 ≤ x) : ⌊y⌋₊ < ⌊x⌋₊ := by
  have h1 : ⌊y + 1⌋₊ = ⌊y⌋₊ + 1 := Nat.floor_add_one hy
  have h2 : ⌊y + 1⌋₊ ≤ ⌊x⌋₊ := Nat.floor_mono hxy
  omega

/-- `e^{-2} ≤ 1/7`. -/
theorem exp_neg_two_le : Real.exp (-2) ≤ 1 / 7 := by
  have h7 : (7 : ℝ) ≤ Real.exp 2 := by
    have h := Real.exp_one_gt_d9
    have e : Real.exp 2 = Real.exp 1 * Real.exp 1 := by rw [← Real.exp_add]; norm_num
    rw [e]; nlinarith
  rw [Real.exp_neg, ← one_div]
  exact one_div_le_one_div_of_le (by norm_num) h7

/-- `√√((25/16)s₀N) ≤ (3/2)√√N` (`= (3/2)N^{1/4}`). -/
theorem sqrt_sqrt_le {N : ℝ} (hN : 0 ≤ N) :
    Real.sqrt (Real.sqrt (25 / 16 * (s0 * N))) ≤ 3 / 2 * Real.sqrt (Real.sqrt N) := by
  have h1 : Real.sqrt (25 / 16 * (s0 * N)) ≤ Real.sqrt ((9 / 4) ^ 2 * N) :=
    Real.sqrt_le_sqrt (by nlinarith [mul_le_mul_of_nonneg_right s0_le hN])
  have e1 : Real.sqrt ((9 / 4) ^ 2 * N) = 9 / 4 * Real.sqrt N := by
    rw [Real.sqrt_mul (by positivity), Real.sqrt_sq (by norm_num)]
  rw [e1] at h1
  have h2 := Real.sqrt_le_sqrt h1
  have e2 : Real.sqrt (9 / 4 * Real.sqrt N) = 3 / 2 * Real.sqrt (Real.sqrt N) := by
    rw [show (9 / 4 : ℝ) = (3 / 2) ^ 2 by norm_num, Real.sqrt_mul (by positivity),
      Real.sqrt_sq (by norm_num)]
  rw [e2] at h2
  exact h2

namespace ZonalRings

variable {K : ℕ} {N : ℝ} {m : ℕ → ℕ} {z : ℕ → ℝ}


theorem n_pos (h : ZonalRings K N m z) : 0 < N - 1 := by linarith [h.hN]

/-- `u_k = n(1 - z_k) ≥ m_k + 1` (Lemma 2, from (H1)). -/
theorem u_ge (h : ZonalRings K N m z) : ∀ k, k < K → (m k : ℝ) + 1 ≤ (N - 1) * (1 - z k) := by
  intro k
  induction k with
  | zero => intro hk; exact le_of_eq (h.first hk).symm
  | succ k ih =>
    intro hk
    have h1 := ih (by omega)
    have h2 := h.step k hk
    have e : (N - 1) * (1 - z (k + 1)) = (N - 1) * (1 - z k) + (N - 1) * (z k - z (k + 1)) := by
      ring
    have : (0 : ℝ) ≤ m k := by positivity
    linarith

/-- The mirror configuration `k ↦ K - 1 - k`, `z ↦ -z`. -/
theorem mirror (h : ZonalRings K N m z) :
    ZonalRings K N (fun k => m (K - 1 - k)) (fun k => -z (K - 1 - k)) where
  hN := h.hN
  first := fun hK => by
    simp only [Nat.sub_zero]
    linear_combination h.last hK
  last := fun hK => by
    simp only [Nat.sub_self]
    linear_combination h.first hK
  step := fun k hk => by
    have hj : K - 1 - k = (K - 1 - (k + 1)) + 1 := by omega
    rw [hj]
    linear_combination h.step (K - 1 - (k + 1)) (by omega)
  lo := fun k hk => by
    simp only [neg_sq]
    exact h.lo (K - 1 - k) (by omega)
  hi := fun k hk => by
    simp only [neg_sq]
    exact h.hi (K - 1 - k) (by omega)

/-- `v_k = n(1 + z_k) ≥ m_k + 1`. -/
theorem v_ge (h : ZonalRings K N m z) (k : ℕ) (hk : k < K) :
    (m k : ℝ) + 1 ≤ (N - 1) * (1 + z k) := by
  have := h.mirror.u_ge (K - 1 - k) (by omega)
  simp only [show K - 1 - (K - 1 - k) = k by omega, sub_neg_eq_add] at this
  exact this

theorem z_lt_one (h : ZonalRings K N m z) (k : ℕ) (hk : k < K) : z k < 1 := by
  have h1 := h.u_ge k hk
  have h2 : (0 : ℝ) < (N - 1) * (1 - z k) := by
    have : (0 : ℝ) ≤ m k := by positivity
    linarith
  have := pos_of_mul_pos_right h2 h.n_pos.le
  linarith

theorem neg_one_lt_z (h : ZonalRings K N m z) (k : ℕ) (hk : k < K) : -1 < z k := by
  have h1 := h.v_ge k hk
  have h2 : (0 : ℝ) < (N - 1) * (1 + z k) := by
    have : (0 : ℝ) ≤ m k := by positivity
    linarith
  have := pos_of_mul_pos_right h2 h.n_pos.le
  linarith

theorem m_pos (h : ZonalRings K N m z) (k : ℕ) (hk : k < K) : 0 < m k := by
  have h1 := h.lo k hk
  have hz1 := h.z_lt_one k hk
  have hz2 := h.neg_one_lt_z k hk
  have hs := s0_ge
  have hN := h.hN
  have hq : 0 < 1 - z k ^ 2 := by nlinarith
  have : (0 : ℝ) < 9 * (s0 * N * (1 - z k ^ 2)) := by positivity
  have hm : (0 : ℝ) < (m k : ℝ) ^ 2 := by linarith
  rcases Nat.eq_zero_or_pos (m k) with h0 | h0
  · rw [h0] at hm; simp at hm
  · exact h0

theorem z_succ_lt (h : ZonalRings K N m z) (k : ℕ) (hk : k + 1 < K) : z (k + 1) < z k := by
  have h1 := h.step k hk
  have hm : (0 : ℝ) < m k := by exact_mod_cast h.m_pos k (by omega)
  have hm' : (0 : ℝ) ≤ m (k + 1) := by positivity
  have h2 : 0 < (N - 1) * (z k - z (k + 1)) := by linarith
  have := pos_of_mul_pos_right h2 h.n_pos.le
  linarith

/-- `z` is antitone on `[0, K)`. -/
theorem z_anti (h : ZonalRings K N m z) {a b : ℕ} (hab : a ≤ b) (hb : b < K) : z b ≤ z a := by
  induction b, hab using Nat.le_induction with
  | base => exact le_rfl
  | succ b hab ih => exact (h.z_succ_lt b hb).le.trans (ih (by omega))

/-- `z` is strictly antitone on `[0, K)`. -/
theorem z_strict (h : ZonalRings K N m z) {a b : ℕ} (hab : a < b) (hb : b < K) : z b < z a :=
  (h.z_anti (Nat.succ_le_of_lt hab) hb).trans_lt (h.z_succ_lt a (by omega))

/-- For `a < b`: `m_a + m_{a+1} ≤ n(z_a - z_b)`. -/
theorem gap_left (h : ZonalRings K N m z) {a b : ℕ} (hab : a < b) (hb : b < K) :
    (m a : ℝ) + m (a + 1) ≤ (N - 1) * (z a - z b) := by
  have h1 := h.step a (by omega)
  have h2 : 0 ≤ (N - 1) * (z (a + 1) - z b) :=
    mul_nonneg h.n_pos.le (by linarith [h.z_anti (Nat.succ_le_of_lt hab) hb])
  have e : (N - 1) * (z a - z b) = (N - 1) * (z a - z (a + 1)) + (N - 1) * (z (a + 1) - z b) := by
    ring
  linarith

/-- For `a < b`: `m_b ≤ n(z_a - z_b)`. -/
theorem gap_right (h : ZonalRings K N m z) {a b : ℕ} (hab : a < b) (hb : b < K) :
    (m b : ℝ) ≤ (N - 1) * (z a - z b) := by
  obtain ⟨c, rfl⟩ : ∃ c, b = c + 1 := ⟨b - 1, by omega⟩
  have h1 := h.step c hb
  have h2 : 0 ≤ (N - 1) * (z a - z c) :=
    mul_nonneg h.n_pos.le (by linarith [h.z_anti (show a ≤ c by omega) (show c < K by omega)])
  have e : (N - 1) * (z a - z (c + 1)) = (N - 1) * (z a - z c) + (N - 1) * (z c - z (c + 1)) := by
    ring
  have : (0 : ℝ) ≤ m c := by positivity
  linarith

/-- `20 m_k ≤ n` (from (H2) upper half and `N ≥ 2000`; gives `δ_N ≤ 1/10`). -/
theorem m_le (h : ZonalRings K N m z) (k : ℕ) (hk : k < K) : 20 * (m k : ℝ) ≤ N - 1 := by
  have h1 := h.hi k hk
  have hs := s0_le
  have hs0 := s0_ge
  have hN := h.hN
  have hz : 0 ≤ z k ^ 2 := sq_nonneg _
  have hsN : 0 ≤ s0 * N := by positivity
  have h2 : 16 * (m k : ℝ) ^ 2 ≤ 25 * (s0 * N) := by nlinarith [mul_nonneg hsN hz]
  have h3 : (20 * (m k : ℝ)) ^ 2 ≤ (N - 1) ^ 2 := by nlinarith
  exact (pow_le_pow_iff_left₀ (by positivity) h.n_pos.le two_ne_zero).mp h3

/-! ### Northern rings (Lemma 2(iv)) -/

/-- North (`0 ≤ z_k`): `m_k² ≥ (3/2) u_k`, `u_k = n(1 - z_k)` (`κ₀ = (9/16)s₀ ≥ 3/2`). -/
theorem north_sq (h : ZonalRings K N m z) (k : ℕ) (hk : k < K) (hz : 0 ≤ z k) :
    3 / 2 * ((N - 1) * (1 - z k)) ≤ (m k : ℝ) ^ 2 := by
  have h1 := h.lo k hk
  have hz1 := h.z_lt_one k hk
  have hs := s0_ge
  have hN := h.hN
  have a1 : 24 * ((N - 1) * (1 - z k)) ≤ 9 * (s0 * N * (1 - z k)) := by
    have : 0 ≤ (1 - z k) * (9 * s0 * N - 24 * N + 24) := by
      apply mul_nonneg (by linarith); nlinarith
    nlinarith
  have a2 : 9 * (s0 * N * (1 - z k)) ≤ 9 * (s0 * N * (1 - z k ^ 2)) := by
    have : 0 ≤ s0 * N * (z k * (1 - z k)) := by
      apply mul_nonneg (by positivity); apply mul_nonneg hz; linarith
    nlinarith
  linarith

/-- North: `m_k ≥ 3`. -/
theorem north_three (h : ZonalRings K N m z) (k : ℕ) (hk : k < K) (hz : 0 ≤ z k) : 3 ≤ m k := by
  have h1 := h.north_sq k hk hz
  have h2 := h.u_ge k hk
  by_contra hc
  have hc' : (m k : ℝ) ≤ 2 := by exact_mod_cast (show m k ≤ 2 by omega)
  have h0 : (0 : ℝ) ≤ m k := by positivity
  nlinarith [mul_nonneg h0 (show (0 : ℝ) ≤ 2 - m k by linarith)]

/-- North: `u_k = n(1 - z_k) ≥ 6k + 4`. -/
theorem north_u_ge (h : ZonalRings K N m z) :
    ∀ k, k < K → 0 ≤ z k → 6 * (k : ℝ) + 4 ≤ (N - 1) * (1 - z k) := by
  intro k
  induction k with
  | zero =>
    intro hk hz
    have h3 : (3 : ℝ) ≤ m 0 := by exact_mod_cast h.north_three 0 hk hz
    have := h.first hk
    push_cast
    linarith
  | succ k ih =>
    intro hk hz
    have hzk : 0 ≤ z k := hz.trans (h.z_succ_lt k hk).le
    have h1 := ih (by omega) hzk
    have h2 := h.step k hk
    have h3 : (3 : ℝ) ≤ m k := by exact_mod_cast h.north_three k (by omega) hzk
    have h4 : (3 : ℝ) ≤ m (k + 1) := by exact_mod_cast h.north_three (k + 1) hk hz
    have e : (N - 1) * (1 - z (k + 1)) = (N - 1) * (1 - z k) + (N - 1) * (z k - z (k + 1)) := by
      ring
    push_cast
    linarith

/-- North: `m_k² ≥ 9k + 6` (`= (3/2)(6k + 4)`). -/
theorem north_rank_sq (h : ZonalRings K N m z) (k : ℕ) (hk : k < K) (hz : 0 ≤ z k) :
    9 * (k : ℝ) + 6 ≤ (m k : ℝ) ^ 2 := by
  have h1 := h.north_sq k hk hz
  have h2 := h.north_u_ge k hk hz
  linarith

/-! ### G8a: decay of `ρ` along a hemisphere (Lemmas 3, 4) -/

/-- `κ u'v' ≤ (y/n)²` from `9 s₀N(1 - x²) ≤ 16 y²`, with `κ = (9/16)s₀N/n²`, `u' v' = (1-x)(1+x)`. -/
theorem kappa_le_sq {x y n : ℝ} (hn : 0 < n) (hxy : 9 * (s0 * N * (1 - x ^ 2)) ≤ 16 * y ^ 2) :
    9 / 16 * s0 * N / n ^ 2 * ((1 - x) * (1 + x)) ≤ (y / n) ^ 2 := by
  rw [div_pow, le_div_iff₀ (by positivity)]
  have e : 9 / 16 * s0 * N / n ^ 2 * ((1 - x) * (1 + x)) * n ^ 2 =
      9 / 16 * (s0 * N * (1 - x ^ 2)) := by
    field_simp
    ring
  rw [e]
  linarith

/-- **One step (Lemma 3(N)).** For `a ≤ j < b < K` with `z_b ≥ 0` (all of `[a, b]` north):
`lcm(m_a, m_b) · (log ζ_{j+1} - log ζ_j) ≥ 11/8`.  Instance of `RBCross.step_decay` with
`(u, u', v, v') = (1 - z_j, 1 - z_{j+1}, 1 + z_j, 1 + z_{j+1})`, `δ = 1/10`, `μ = lcm/n`,
`μ' = m_{j+1}/n`, `κ = (9/16)s₀N/n²`; the constant is `(81/160)s₀ N/n ≥ 1.377`. -/
theorem step_north (h : ZonalRings K N m z) {a b j : ℕ} (hb : b < K) (hzb : 0 ≤ z b)
    (haj : a ≤ j) (hjb : j < b) :
    (11 : ℝ) / 8 ≤ (Nat.lcm (m a) (m b) : ℝ) *
      (Real.log (RBUpper.zeta (z (j + 1))) - Real.log (RBUpper.zeta (z j))) := by
  have hn := h.n_pos
  have hj1 : j + 1 < K := by omega
  have hz1 : z b ≤ z (j + 1) := h.z_anti (by omega) hb
  have hzj : z (j + 1) < z j := h.z_succ_lt j hj1
  have hzj0 : 0 ≤ z (j + 1) := hzb.trans hz1
  have hlt1 := h.z_lt_one j (by omega)
  have hlt1' := h.z_lt_one (j + 1) hj1
  have hgt := h.neg_one_lt_z j (by omega)
  have hgt' := h.neg_one_lt_z (j + 1) hj1
  have hst := h.step j hj1
  have hmj := h.m_le j (by omega)
  have hmj1 := h.m_le (j + 1) hj1
  have hma : 0 < m a := h.m_pos a (by omega)
  have hmb : 0 < m b := h.m_pos b hb
  set Λ : ℝ := (Nat.lcm (m a) (m b) : ℝ) with hΛ
  have hΛb : (m b : ℝ) ≤ Λ := by
    rw [hΛ]
    exact_mod_cast Nat.le_of_dvd (Nat.lcm_pos hma hmb) (Nat.dvd_lcm_right _ _)
  have hmb0 : (0 : ℝ) ≤ m b := by positivity
  have hs := s0_ge
  have hN := h.hN
  -- the hypotheses of `step_decay`
  have hΔ10 : z j - z (j + 1) ≤ 1 / 10 := by
    have : (N - 1) * (z j - z (j + 1)) ≤ (N - 1) * (1 / 10) := by linarith
    exact le_of_mul_le_mul_left this hn
  have hΔδ : z j - z (j + 1) ≤ 1 / 10 * (1 + z j) := by nlinarith
  have hμ'Δ : (m (j + 1) : ℝ) / (N - 1) ≤ z j - z (j + 1) := by
    rw [div_le_iff₀ hn]
    have : (0 : ℝ) ≤ m j := by positivity
    linarith
  have hk1 : 9 / 16 * s0 * N / (N - 1) ^ 2 * ((1 - z (j + 1)) * (1 + z (j + 1))) ≤
      ((m (j + 1) : ℝ) / (N - 1)) ^ 2 := kappa_le_sq hn (h.lo (j + 1) hj1)
  have hk2 : 9 / 16 * s0 * N / (N - 1) ^ 2 * ((1 - z (j + 1)) * (1 + z (j + 1))) ≤
      (Λ / (N - 1)) ^ 2 := by
    apply kappa_le_sq hn
    have e1 := h.lo b hb
    have e2 : z b ^ 2 ≤ z (j + 1) ^ 2 := pow_le_pow_left₀ hzb hz1 2
    have e3 : (m b : ℝ) ^ 2 ≤ Λ ^ 2 := pow_le_pow_left₀ hmb0 hΛb 2
    have e4 : 0 ≤ s0 * N := by positivity
    nlinarith [mul_le_mul_of_nonneg_left e2 e4]
  have key := RBCross.step_decay (u := 1 - z j) (u' := 1 - z (j + 1)) (v := 1 + z j)
    (v' := 1 + z (j + 1)) (Δ := z j - z (j + 1)) (μ := Λ / (N - 1))
    (μ' := (m (j + 1) : ℝ) / (N - 1)) (κ := 9 / 16 * s0 * N / (N - 1) ^ 2) (δ := 1 / 10)
    (by linarith) (by linarith) (by ring) (by ring) (by linarith) hΔδ (by norm_num) hμ'Δ
    (by positivity) (by positivity) (by positivity) hk1 hk2
  -- identify the logarithms
  have hlog : (Real.log ((1 - z (j + 1)) / (1 - z j)) + Real.log ((1 + z j) / (1 + z (j + 1)))) / 2
      = Real.log (RBUpper.zeta (z (j + 1))) - Real.log (RBUpper.zeta (z j)) := by
    rw [RBCross.log_zeta hgt hlt1, RBCross.log_zeta hgt' hlt1',
      Real.log_div (by linarith) (by linarith), Real.log_div (by linarith) (by linarith)]
    ring
  rw [hlog] at key
  set D := Real.log (RBUpper.zeta (z (j + 1))) - Real.log (RBUpper.zeta (z j))
  have e1 : 9 / 16 * s0 * N / (N - 1) ^ 2 * (1 - 1 / 10) * ((1 - z (j + 1) + (1 + z (j + 1))) / 2)
      = 81 / 160 * s0 * N / (N - 1) ^ 2 := by ring
  have e2 : Λ / (N - 1) * D = Λ * D / (N - 1) := by ring
  rw [e1, e2, div_le_div_iff₀ (by positivity) hn] at key
  -- key : 81/160 s₀ N (N-1) ≤ Λ D (N-1)²
  have h3 : 81 / 160 * s0 * N ≤ Λ * D * (N - 1) := by
    have e3 : Λ * D * (N - 1) ^ 2 = (Λ * D * (N - 1)) * (N - 1) := by ring
    rw [e3] at key
    exact le_of_mul_le_mul_right key hn
  have h4 : 11 / 8 * (N - 1) ≤ 81 / 160 * s0 * N := by nlinarith
  have h5 : 11 / 8 * (N - 1) ≤ (Λ * D) * (N - 1) := by linarith
  exact le_of_mul_le_mul_right h5 hn

/-- **Decay, north (Lemma 4).** For `a < b < K` with `z_b ≥ 0`: `ρ_ab ≤ (e^{-11/8})^{b-a}`. -/
theorem rho_north (h : ZonalRings K N m z) {a b : ℕ} (hab : a < b) (hb : b < K)
    (hzb : 0 ≤ z b) :
    RBUpper.ringRho (z a) (z b) (m a) (m b) ≤ Real.exp (-(11 / 8)) ^ (b - a) := by
  rw [RBCross.ringRho_eq_exp (h.neg_one_lt_z a (by omega)) (h.z_lt_one a (by omega))
    (h.neg_one_lt_z b hb) (h.z_lt_one b hb)]
  exact RBCross.exp_neg_le_pow (fun j => Real.log (RBUpper.zeta (z j))) _ _ hab.le
    (fun j h1 h2 => h.step_north hb hzb h1 h2)

/-- **G8a: decay along a hemisphere (Lemma 4).** For `a < b < K` in the same hemisphere
(`0 ≤ z_a ↔ 0 ≤ z_b`): `ρ_ab ≤ (e^{-11/8})^{b-a}`.  The south case is `rho_north` for the
mirror configuration. -/
theorem rho_same (h : ZonalRings K N m z) {a b : ℕ} (hab : a < b) (hb : b < K)
    (hs : 0 ≤ z a ↔ 0 ≤ z b) :
    RBUpper.ringRho (z a) (z b) (m a) (m b) ≤ Real.exp (-(11 / 8)) ^ (b - a) := by
  by_cases hzb : 0 ≤ z b
  · exact h.rho_north hab hb hzb
  · have hza : z a < 0 := lt_of_not_ge (fun h' => hzb (hs.mp h'))
    have := h.mirror.rho_north (a := K - 1 - b) (b := K - 1 - a) (by omega) (by omega)
      (by
        show 0 ≤ -z (K - 1 - (K - 1 - a))
        rw [show K - 1 - (K - 1 - a) = a by omega]
        linarith)
    simp only [show K - 1 - (K - 1 - b) = b by omega, show K - 1 - (K - 1 - a) = a by omega,
      show K - 1 - a - (K - 1 - b) = b - a by omega, ringRho_neg] at this
    exact this

/-! ### G8b: opposite hemispheres (§4.1, Lemma 6) -/

/-- `log 3 ≤ 1.14`. -/
theorem log_three_le : Real.log 3 ≤ 114 / 100 := by
  rw [Real.log_le_iff_le_exp (by norm_num)]
  have h1 := Real.exp_one_gt_d9
  have h2 := Real.add_one_le_exp (14 / 100 : ℝ)
  have e : Real.exp (114 / 100) = Real.exp 1 * Real.exp (14 / 100) := by
    rw [← Real.exp_add]; norm_num
  rw [e]
  nlinarith [Real.exp_pos 1]

/-- `1 < log 3`. -/
theorem one_lt_log_three : 1 < Real.log 3 := by
  rw [Real.lt_log_iff_exp_lt (by norm_num)]
  have := Real.exp_one_lt_d9
  linarith

/-- **G8b (Lemma 6, Lean variant; §4.1).** For `a` north (`0 ≤ z_a`) and `b` south (`z_b < 0`):
`ρ_ab ≤ 1/3` and `ρ_ab ≤ x_a y_b` with `x_a = exp(m_a log ζ_a)` (`= ζ_a^{m_a}`) and
`y_b = exp(-m_b log ζ_b)` (`= ζ_b^{-m_b}`).

Proof of `lcm · (log ζ_b - log ζ_a) ≥ log 3`: if `z_a < ½`, then `lcm ≥ m_a`,
`log ζ_b - log ζ_a ≥ z_a - z_b ≥ m_a/n` and `m_a² ≥ (27/64)s₀N`; symmetrically if `z_b > -½`;
otherwise both `|log ζ| ≥ ½ log 3` and `lcm ≥ 1`. -/
theorem rho_opp (h : ZonalRings K N m z) {a b : ℕ} (ha : a < K) (hb : b < K) (hza : 0 ≤ z a)
    (hzb : z b < 0) :
    RBUpper.ringRho (z a) (z b) (m a) (m b) ≤ 1 / 3 ∧
      RBUpper.ringRho (z a) (z b) (m a) (m b) ≤
        Real.exp ((m a : ℝ) * Real.log (RBUpper.zeta (z a))) *
          Real.exp (-((m b : ℝ) * Real.log (RBUpper.zeta (z b)))) := by
  have hab : a < b := by
    by_contra hc
    have := h.z_anti (show b ≤ a by omega) ha
    linarith
  have hn := h.n_pos
  have hN := h.hN
  have hs := s0_ge
  have hza1 := h.z_lt_one a ha
  have hzb1 := h.neg_one_lt_z b hb
  have hma : 0 < m a := h.m_pos a ha
  have hmb : 0 < m b := h.m_pos b hb
  set Λ : ℝ := (Nat.lcm (m a) (m b) : ℝ) with hΛ
  have hΛa : (m a : ℝ) ≤ Λ := by
    rw [hΛ]; exact_mod_cast Nat.le_of_dvd (Nat.lcm_pos hma hmb) (Nat.dvd_lcm_left _ _)
  have hΛb : (m b : ℝ) ≤ Λ := by
    rw [hΛ]; exact_mod_cast Nat.le_of_dvd (Nat.lcm_pos hma hmb) (Nat.dvd_lcm_right _ _)
  have hΛ1 : (1 : ℝ) ≤ Λ := by
    rw [hΛ]; exact_mod_cast Nat.lcm_pos hma hmb
  set A := -Real.log (RBUpper.zeta (z a)) with hA
  set B := Real.log (RBUpper.zeta (z b)) with hB
  have hAz : z a ≤ A := RBCross.le_neg_log_zeta hza hza1
  have hBz : -z b ≤ B := by
    have := RBCross.le_neg_log_zeta (z := -z b) (by linarith) (by linarith)
    rw [log_zeta_neg] at this
    linarith
  have hρ : RBUpper.ringRho (z a) (z b) (m a) (m b) = Real.exp (-(Λ * (B + A))) := by
    rw [RBCross.ringRho_eq_exp (by linarith) hza1 hzb1 (by linarith)]
    have e : Λ * (Real.log (RBUpper.zeta (z b)) - Real.log (RBUpper.zeta (z a))) = Λ * (B + A) := by
      rw [hA, hB]; ring
    rw [e]
  rw [hρ]
  have hA0 : 0 ≤ A := hza.trans hAz
  have hB0 : 0 ≤ B := by linarith
  refine ⟨?_, ?_⟩
  · -- `log 3 ≤ Λ (B + A)`
    have hL : Real.log 3 ≤ Λ * (B + A) := by
      have hl3 := log_three_le
      have hdz : z a - z b ≤ B + A := by linarith
      have hdz0 : 0 ≤ z a - z b := by linarith
      by_cases hca : z a < 1 / 2
      · have g := h.gap_left hab hb
        have hm1 : (0 : ℝ) ≤ m (a + 1) := by positivity
        have hsq := sq_of_quarter (h.lo a ha) (by nlinarith) (by linarith)
        have := opp_case hn (by linarith) hsq (by positivity) (by linarith)
          (mul_le_mul hΛa hdz hdz0 (by linarith))
        linarith
      by_cases hcb : -(1 / 2) < z b
      · have g := h.gap_right hab hb
        have hsq := sq_of_quarter (h.lo b hb) (by nlinarith) (by linarith)
        have := opp_case hn (by linarith) hsq (by positivity) g
          (mul_le_mul hΛb hdz hdz0 (by linarith))
        linarith
      · push Not at hca hcb
        have h1 : Real.log 3 / 2 ≤ A := RBCross.half_log_three_le_neg_log_zeta hca hza1
        have h2 : Real.log 3 / 2 ≤ B := by
          have := RBCross.half_log_three_le_neg_log_zeta (z := -z b) (by linarith) (by linarith)
          rw [log_zeta_neg] at this
          linarith
        have h3 : 0 ≤ B + A := by linarith
        nlinarith [mul_le_mul_of_nonneg_right hΛ1 h3]
    calc Real.exp (-(Λ * (B + A))) ≤ Real.exp (-Real.log 3) := Real.exp_le_exp.mpr (by linarith)
      _ = 1 / 3 := by rw [Real.exp_neg, Real.exp_log (by norm_num)]; norm_num
  · rw [← Real.exp_add]
    apply Real.exp_le_exp.mpr
    have e1 : (m a : ℝ) * Real.log (RBUpper.zeta (z a)) = -((m a : ℝ) * A) := by rw [hA]; ring
    rw [e1]
    nlinarith [mul_le_mul_of_nonneg_right hΛa hA0, mul_le_mul_of_nonneg_right hΛb hB0]

/-! ### G8c: the factor sums (Lemma 7) -/

/-- `m_k ≤ √((25/16)s₀N)` (`= (5/4)Y_max`). -/
theorem m_le_sqrt (h : ZonalRings K N m z) (k : ℕ) (hk : k < K) :
    (m k : ℝ) ≤ Real.sqrt (25 / 16 * (s0 * N)) := by
  apply Real.le_sqrt_of_sq_le
  have h1 := h.hi k hk
  have hsN : 0 ≤ s0 * N := mul_nonneg (by linarith [s0_ge]) (by linarith [h.hN])
  nlinarith [mul_nonneg hsN (sq_nonneg (z k))]

/-- **Near-equator part of `F_𝒩` (Lemma 7, `𝒬`).** Rings with `0 ≤ z_a < ½`:
`Σ √m_a e^{m_a log ζ_a} ≤ (7/4) N^{1/4}`.  Rank `rk(a) = ⌊n z_a/(2w)⌋`, `w = √((27/64)s₀N)`;
consecutive such rings are `≥ 2w/n` apart in `z`, and `m_a(-log ζ_a) ≥ w z_a ≥ 2 rk(a)`. -/
theorem factor_equator (h : ZonalRings K N m z) :
    ∑ a ∈ univ.filter (fun a : Fin K => 0 ≤ z a ∧ z a < 1 / 2),
        Real.sqrt (m a) * Real.exp ((m a : ℝ) * Real.log (RBUpper.zeta (z a))) ≤
      7 / 4 * Real.sqrt (Real.sqrt N) := by
  have hn := h.n_pos
  have hN := h.hN
  have hs := s0_ge
  set w := Real.sqrt (27 / 64 * s0 * N) with hwdef
  have hw0 : 0 < w := Real.sqrt_pos.mpr (by nlinarith)
  have hw2 : w ^ 2 = 27 / 64 * s0 * N := Real.sq_sqrt (by nlinarith)
  have hmw : ∀ k, k < K → 0 ≤ z k → z k < 1 / 2 → w ≤ m k := by
    intro k hk h0 h1
    have hsq := sq_of_quarter (h.lo k hk) (by nlinarith) (by linarith)
    calc w ≤ Real.sqrt ((m k : ℝ) ^ 2) := Real.sqrt_le_sqrt hsq
      _ = m k := Real.sqrt_sq (by positivity)
  set rk : Fin K → ℕ := fun a => ⌊(N - 1) * z a / (2 * w)⌋₊ with hrk
  have hlt : ∀ a a' : Fin K, a < a' → (0 ≤ z a ∧ z a < 1 / 2) → (0 ≤ z a' ∧ z a' < 1 / 2) →
      rk a' < rk a := by
    intro a a' haa' ha ha'
    have hlt' : (a : ℕ) < a' := haa'
    have g := h.gap_left hlt' a'.isLt
    have hz1 : z a' ≤ z ((a : ℕ) + 1) := h.z_anti (by omega) a'.isLt
    have hz2 : z ((a : ℕ) + 1) ≤ z a := (h.z_succ_lt a (by omega)).le
    have w1 := hmw a a.isLt ha.1 ha.2
    have w2 := hmw ((a : ℕ) + 1) (by omega) (ha'.1.trans hz1) (by linarith [ha.2])
    apply floor_lt_floor_of (div_nonneg (mul_nonneg hn.le ha'.1) (by positivity))
    rw [div_add_one (by positivity), div_le_div_iff_of_pos_right (by positivity)]
    nlinarith
  have hinj : Set.InjOn rk (univ.filter (fun a : Fin K => 0 ≤ z a ∧ z a < 1 / 2) : Finset (Fin K)) := by
    intro a ha a' ha' heq
    simp only [coe_filter, mem_univ, true_and, Set.mem_setOf_eq] at ha ha'
    rcases lt_trichotomy a a' with h1 | h1 | h1
    · exact absurd heq (hlt a a' h1 ha ha').ne'
    · exact h1
    · exact absurd heq (hlt a' a h1 ha' ha).ne
  set W := Real.sqrt (Real.sqrt (25 / 16 * (s0 * N))) with hW
  have hterm : ∀ a ∈ univ.filter (fun a : Fin K => 0 ≤ z a ∧ z a < 1 / 2),
      Real.sqrt (m a) * Real.exp ((m a : ℝ) * Real.log (RBUpper.zeta (z a))) ≤
        W * Real.exp (-2) ^ rk a := by
    intro a ha
    simp only [mem_filter, mem_univ, true_and] at ha
    have hsq : Real.sqrt (m a) ≤ W := Real.sqrt_le_sqrt (h.m_le_sqrt a a.isLt)
    have hA := RBCross.le_neg_log_zeta ha.1 (h.z_lt_one a a.isLt)
    have hr : (rk a : ℝ) ≤ (N - 1) * z a / (2 * w) :=
      Nat.floor_le (div_nonneg (mul_nonneg hn.le ha.1) (by positivity))
    have hwa := hmw a a.isLt ha.1 ha.2
    have e1 : 2 * (rk a : ℝ) ≤ w * z a := by
      have : 2 * (rk a : ℝ) ≤ (N - 1) * z a / w := by
        rw [le_div_iff₀ hw0]
        rw [le_div_iff₀ (by positivity)] at hr
        linarith
      refine this.trans ?_
      rw [div_le_iff₀ hw0]
      have : N - 1 ≤ w * w := by rw [← sq, hw2]; nlinarith
      nlinarith [mul_le_mul_of_nonneg_right this ha.1]
    have e2 : w * z a ≤ (m a : ℝ) * -Real.log (RBUpper.zeta (z a)) :=
      mul_le_mul hwa hA ha.1 (by positivity)
    have hexp : Real.exp ((m a : ℝ) * Real.log (RBUpper.zeta (z a))) ≤ Real.exp (-2) ^ rk a := by
      rw [← Real.exp_nat_mul]
      apply Real.exp_le_exp.mpr
      linarith
    exact mul_le_mul hsq hexp (Real.exp_pos _).le (by positivity)
  have hq := exp_neg_two_le
  have hsum := RBCross.sum_le_of_rank _ _ rk hinj (by positivity) (Real.exp_pos _).le
    (by linarith) hterm
  have hW0 : 0 ≤ W := by positivity
  calc _ ≤ W / (1 - Real.exp (-2)) := hsum
    _ ≤ W / (6 / 7) := div_le_div_of_nonneg_left hW0 (by norm_num) (by linarith)
    _ = 7 / 6 * W := by ring
    _ ≤ 7 / 6 * (3 / 2 * Real.sqrt (Real.sqrt N)) :=
        mul_le_mul_of_nonneg_left (sqrt_sqrt_le (by linarith)) (by norm_num)
    _ = 7 / 4 * Real.sqrt (Real.sqrt N) := by ring

/-- **Polar part of `F_𝒩` (Lemma 7, `𝒫`).** Rings with `z_a ≥ ½`:
`Σ √m_a e^{m_a log ζ_a} ≤ 202`, via `RBCross.polar_sum_le` with `λ = ½ log 3`, rank `a`,
`m_a² ≥ 9a + 6` (`north_rank_sq`). -/
theorem factor_polar (h : ZonalRings K N m z) :
    ∑ a ∈ univ.filter (fun a : Fin K => 0 ≤ z a ∧ ¬ z a < 1 / 2),
        Real.sqrt (m a) * Real.exp ((m a : ℝ) * Real.log (RBUpper.zeta (z a))) ≤ 202 := by
  set lam := Real.log 3 / 2 with hlam
  have hl1 : 1 / 2 < lam := by have := one_lt_log_three; rw [hlam]; linarith
  have hl0 : 0 < lam := by linarith
  set s := univ.filter (fun a : Fin K => 0 ≤ z a ∧ ¬ z a < 1 / 2)
  have hmem : ∀ a ∈ s, 0 ≤ z a ∧ 1 / 2 ≤ z a := by
    intro a ha
    simp only [s, mem_filter, mem_univ, true_and, not_lt] at ha
    exact ha
  calc ∑ a ∈ s, Real.sqrt (m a) * Real.exp ((m a : ℝ) * Real.log (RBUpper.zeta (z a)))
      ≤ ∑ a ∈ s, Real.sqrt (m a) * Real.exp (-(lam * m a)) := by
        apply sum_le_sum
        intro a ha
        obtain ⟨h0, h1⟩ := hmem a ha
        have hL := RBCross.half_log_three_le_neg_log_zeta h1 (h.z_lt_one a a.isLt)
        have hm0 : (0 : ℝ) ≤ m a := by positivity
        apply mul_le_mul_of_nonneg_left _ (Real.sqrt_nonneg _)
        apply Real.exp_le_exp.mpr
        nlinarith [mul_le_mul_of_nonneg_left hL hm0]
    _ ≤ 120 / lam ^ 5 * (1 / 6 ^ 2 + 2 / 9 ^ 2) := by
        apply RBCross.polar_sum_le s (fun a => (m a : ℝ)) (fun a => (a : ℕ))
          Fin.val_injective.injOn (by norm_num) (by norm_num) hl0
        · intro a ha
          have := h.north_three a a.isLt (hmem a ha).1
          exact_mod_cast (show 1 ≤ m a by omega)
        · intro a ha
          exact h.north_rank_sq a a.isLt (hmem a ha).1
    _ ≤ 3840 * (1 / 6 ^ 2 + 2 / 9 ^ 2) := by
        apply mul_le_mul_of_nonneg_right _ (by norm_num)
        rw [div_le_iff₀ (by positivity)]
        have : (1 / 2 : ℝ) ^ 5 ≤ lam ^ 5 := pow_le_pow_left₀ (by norm_num) hl1.le 5
        nlinarith
    _ ≤ 202 := by norm_num

/-- **G8c, north (Lemma 7).** `F_𝒩 = Σ_{0 ≤ z_a} √m_a e^{m_a log ζ_a} ≤ (7/4)N^{1/4} + 202`. -/
theorem factor_north (h : ZonalRings K N m z) :
    ∑ a ∈ univ.filter (fun a : Fin K => 0 ≤ z a),
        Real.sqrt (m a) * Real.exp ((m a : ℝ) * Real.log (RBUpper.zeta (z a))) ≤
      7 / 4 * Real.sqrt (Real.sqrt N) + 202 := by
  rw [← sum_filter_add_sum_filter_not (univ.filter (fun a : Fin K => 0 ≤ z a))
    (fun a => z a < 1 / 2), filter_filter, filter_filter]
  linarith [h.factor_equator, h.factor_polar]

/-- **G8c, south (Lemma 7, mirror).** `F_𝒮 = Σ_{z_b < 0} √m_b e^{-m_b log ζ_b} ≤ (7/4)N^{1/4} + 202`. -/
theorem factor_south (h : ZonalRings K N m z) :
    ∑ b ∈ univ.filter (fun b : Fin K => z b < 0),
        Real.sqrt (m b) * Real.exp (-((m b : ℝ) * Real.log (RBUpper.zeta (z b)))) ≤
      7 / 4 * Real.sqrt (Real.sqrt N) + 202 := by
  refine le_trans ?_ h.mirror.factor_north
  rw [sum_filter, sum_filter, ← Equiv.sum_comp Fin.revPerm]
  apply sum_le_sum
  intro a _
  simp only [Fin.revPerm_apply, Fin.val_rev]
  rw [show K - ((a : ℕ) + 1) = K - 1 - a by omega]
  split_ifs with h1 h2 h2
  · rw [log_zeta_neg, mul_neg]
  · exact absurd (by linarith) h2
  · positivity
  · exact le_rfl

/-! ### The U4 theorem for a general ring configuration -/

/-- `r₀/(1 - r₀)³ ≤ 2/3` for `r₀ = e^{-11/8}` (`r₀ ≤ 0.26`). -/
theorem r0_bound : Real.exp (-(11 / 8)) / (1 - Real.exp (-(11 / 8))) ^ 3 ≤ 2 / 3 := by
  have hr : Real.exp (-(11 / 8)) ≤ 26 / 100 := by
    have h1 := Real.exp_one_gt_d9
    have h2 := Real.quadratic_le_exp_of_nonneg (show (0 : ℝ) ≤ 3 / 8 by norm_num)
    have e : Real.exp (11 / 8) = Real.exp 1 * Real.exp (3 / 8) := by
      rw [← Real.exp_add]; norm_num
    have h3 : 100 / 26 ≤ Real.exp (11 / 8) := by rw [e]; nlinarith [Real.exp_pos 1]
    rw [Real.exp_neg, ← one_div]
    calc 1 / Real.exp (11 / 8) ≤ 1 / (100 / 26) := one_div_le_one_div_of_le (by norm_num) h3
      _ = 26 / 100 := by norm_num
  have hr0 := Real.exp_pos (-(11 / 8))
  set r := Real.exp (-(11 / 8))
  have h1r : (74 / 100 : ℝ) ≤ 1 - r := by linarith
  have hp : (74 / 100 : ℝ) ^ 3 ≤ (1 - r) ^ 3 := pow_le_pow_left₀ (by norm_num) h1r 3
  rw [div_le_iff₀ (by positivity)]
  nlinarith

/-- **Theorem U4 (Lean form).** Ring configuration with (H1), (H2), (H4) (`ZonalRings`), an
arbitrary monotone block index `τ` with `m_a = M(τ a)` (H3), and arbitrary phases `χ`.  The
cross-block pair terms of `RBUpper.multEnergy` satisfy
`Σ_{a<b, τa≠τb} -½ g_ab log(1 - 2ρ_ab cos χ_ab + ρ_ab²) ≤ (2/3) Σ_{t∈τ(univ)} M_t + (3/2)((7/4)N^{1/4} + 202)²`.

Same-hemisphere pairs: `RBCross.cross_same_le` with `r = e^{-11/8}` (`rho_same`, `r0_bound`).
Opposite pairs: `RBCross.cross_opposite_le` with `r = 1/3` (`rho_opp`) and the factor bounds
`factor_north`, `factor_south`. -/
theorem cross_le (h : ZonalRings K N m z) (τ : Fin K → ℕ) (hτ : Monotone τ) (M : ℕ → ℝ)
    (hmM : ∀ a : Fin K, (m a : ℝ) = M (τ a)) (χ : Fin K → Fin K → ℝ) :
    ∑ q ∈ univ.filter (fun q : Fin K × Fin K => q.1 < q.2 ∧ τ q.1 ≠ τ q.2),
        -(1 / 2) * ((Nat.gcd (m q.1) (m q.2) : ℝ) *
          Real.log (1 - 2 * RBUpper.ringRho (z q.1) (z q.2) (m q.1) (m q.2) * Real.cos (χ q.1 q.2) +
            RBUpper.ringRho (z q.1) (z q.2) (m q.1) (m q.2) ^ 2)) ≤
      2 / 3 * ∑ t ∈ univ.image τ, M t + 3 / 2 * (7 / 4 * Real.sqrt (Real.sqrt N) + 202) ^ 2 := by
  have hmpos : ∀ a : Fin K, 0 < m a := fun a => h.m_pos a a.isLt
  have hr0 : Real.exp (-(11 / 8)) < 1 := by
    rw [Real.exp_lt_one_iff]; norm_num
  have hsame := RBCross.cross_same_le (fun a : Fin K => m a) hmpos τ hτ
    (fun a b : Fin K => (0 ≤ z a ↔ 0 ≤ z b)) M hmM
    (fun a b : Fin K => RBUpper.ringRho (z a) (z b) (m a) (m b)) χ (Real.exp_pos _).le hr0
    (fun a b _ _ _ => ringRho_nonneg _ _ _ _) (fun a b hab _ hP => h.rho_same hab b.isLt hP)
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
    (fun a b _ _ => ringRho_nonneg _ _ _ _)
    (fun a b ha hb => (h.rho_opp a.isLt b.isLt ha (lt_of_not_ge hb)).1)
    (fun a b ha hb => (h.rho_opp a.isLt b.isLt ha (lt_of_not_ge hb)).2)
  beta_reduce at hsame hopp
  simp only [not_le] at hopp
  have hFN := h.factor_north
  have hFS := h.factor_south
  set A := 7 / 4 * Real.sqrt (Real.sqrt N) + 202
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
  have hsame' := hsame.trans (mul_le_mul_of_nonneg_right r0_bound hM0)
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

/-- **Theorem U4, `√N` form.** Under the hypotheses of `cross_le`:
`Σ_{a<b, τa≠τb} P_ab ≤ (2/3) Σ_{t∈τ(univ)} M_t + 10√N + 122500`. -/
theorem cross_le_sqrt (h : ZonalRings K N m z) (τ : Fin K → ℕ) (hτ : Monotone τ) (M : ℕ → ℝ)
    (hmM : ∀ a : Fin K, (m a : ℝ) = M (τ a)) (χ : Fin K → Fin K → ℝ) :
    ∑ q ∈ univ.filter (fun q : Fin K × Fin K => q.1 < q.2 ∧ τ q.1 ≠ τ q.2),
        -(1 / 2) * ((Nat.gcd (m q.1) (m q.2) : ℝ) *
          Real.log (1 - 2 * RBUpper.ringRho (z q.1) (z q.2) (m q.1) (m q.2) * Real.cos (χ q.1 q.2) +
            RBUpper.ringRho (z q.1) (z q.2) (m q.1) (m q.2) ^ 2)) ≤
      2 / 3 * ∑ t ∈ univ.image τ, M t + 10 * Real.sqrt N + 122500 := by
  have h1 := h.cross_le τ hτ M hmM χ
  have hs : Real.sqrt (Real.sqrt N) ^ 2 = Real.sqrt N := Real.sq_sqrt (Real.sqrt_nonneg _)
  have hs0 := Real.sqrt_nonneg N
  set x := Real.sqrt (Real.sqrt N)
  have h2 : 3 / 2 * (7 / 4 * x + 202) ^ 2 ≤ 10 * Real.sqrt N + 122500 := by
    nlinarith [sq_nonneg (7 / 4 * x - 202)]
  linarith

end ZonalRings

end RBCrossGlue
end ErrorControl
end Smale7
