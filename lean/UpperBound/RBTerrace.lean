import Mathlib
import UpperBound.RBStrain
import UpperBound.RBUpperSplit

/-!
# Route B, node U3: in-terrace lattice sums

Blueprint: `tasks/active/RB-U-blueprint.md`, U3; notes: `tasks/active/RB-U35-notes.md`;
numerics: `Python/rb_u35_check.py`. Lattice functions `fd`, `bsum`, `psi` from
`ErrorControl/RBStrain.lean` (`f_d(β) = -log(1 - (-1)^d e^{-2πdβ})`, `b = Σ_{d≥1} f_d`).

**U3(a), uniform model.**
* `sum_pairs_dist`: `Σ_{a<b<L} g(b - a) = Σ_{1≤d<L} (L - d) g(d)`.
* `uniform_model`: `Σ_{1≤d<L} (L - d) f_d(β) = L b(β) + c_seam(β) + Σ_{i≥0} i f_{L+i}(β)` (`L ≥ 1`),
  with `c_seam(β) = -Σ_d d f_d(β)` (`cseam`); `abs_tailU_le`: the tail is `≤ Q^{L+1}/(1 - Q)³` when
  `e^{-2πβ} ≤ Q < 1`.

**U3(b), zonal-spacing perturbation.** A terrace is `L` consecutive rings of equal population `M`
(local index `i < L`), at zonal heights: `u_i = u₀ + 2Mi`, `v_i = 2n - u_i`, `n = N - 1`,
`β_i = M²n²/(πN u_i v_i)`, `X_ab = (M/2)[log(u_b/u_a) + log(v_a/v_b)]` (so `ρ_ab = e^{-X_ab}`),
and the in-terrace energy under the parity stagger is
`E_in = Σ_{a<b<L} M F_{(-1)^{b-a}}(X_ab)`, `F_s(x) = -log(1 - s e^{-x})` (`Ein`).
* `XT_sandwich`: `d M²(1/u_b + 1/v_a) ≤ X_ab ≤ d M²(1/u_a + 1/v_b)`, `d = b - a`.
* `XT_ge`: `X_ab ≥ γ d`, `γ = 2πβ₋(1 - M/n)`.
* `abs_XT_sub_le`: `|X_ab - 2πdβ_k| ≤ 4c₁²d²/M + 2πβ₊d/n` for `k ∈ {a, b}`, `c₁ = 2πβ₊N/n`.
* `abs_Fs_sub_le`: `F_s` is `D(t)`-Lipschitz on `[t, ∞)`, `D(t) = e^{-t}/(1 - e^{-t})`.
* `pair_bound`: `M F_s(X_ab) ≤ (M/2)(f_d(β_a) + f_d(β_b)) + K d² r^d`, `r = e^{-γ}`.
* **`terrace_upper`**: `E_in ≤ M Σ_{i<L} b(β_i) + M c⁺ + C₃ L`, with `c⁺ = Q/(1-Q)³ ≈ 0.0583`
  (`Q = 1/20`) and `C₃ = K r/(1 - 4r)`; `C3_le`: `C₃ ≤ 1500` uniformly (`n ≥ 1`).
  Hypotheses (`TerraceHyp`): `M > 0`, `N = n + 1`, `4M ≤ n`, `u_i, v_i > 0` and
  `β_i ∈ [0.487, 1.354]` (i.e. `|σ_i| ≤ 1/4`) for `i < L`.
* Bridge to the exact split (`RBUpperSplit`): `ringRho_eq_exp` (`ρ_ab = e^{-X_ab}` at
  `z_i = 1 - u_i/n`), `multEnergy_pair_eq` (the `E_mult` pair term of two rings of a terrace at
  global indices `k₀ + a`, `k₀ + b` with the parity stagger equals `M F_{(-1)^{b-a}}(X_ab)`),
  `betaT_eq` (`β_i = M²/(πN(1 - z_i²))`, the `betaR` of `RBLedger`).

U3(c) (`ψ(β₀) = C_BHS/2`) is the named hypothesis `RouteB.Strain.HCS`; U3(d) is
`RouteB.Strain.sum_psi_split`.
-/

open Real Set Finset
open RouteB.Strain

namespace RouteB.Terrace

/-- Pair rearrangement: `Σ_{a<b<L} g(b - a) = Σ_{1≤d<L} (L - d) g(d)`. -/
theorem sum_pairs_dist (g : ℕ → ℝ) (L : ℕ) :
    ∑ b ∈ range L, ∑ a ∈ range b, g (b - a) = ∑ d ∈ Ico 1 L, ((L : ℝ) - d) * g d := by
  induction L with
  | zero => simp
  | succ L ih =>
    rw [sum_range_succ, ih]
    have hr : ∑ a ∈ range L, g (L - a) = ∑ d ∈ Ico 1 (L + 1), g d := by
      rw [← sum_range_reflect, sum_Ico_eq_sum_range]
      simp only [Nat.add_sub_cancel]
      refine sum_congr rfl fun j hj => ?_
      have := mem_range.mp hj
      congr 1; omega
    rw [hr]
    rcases Nat.eq_zero_or_pos L with h | h
    · subst h; simp
    rw [sum_Ico_succ_top (by omega : 1 ≤ L), sum_Ico_succ_top (by omega : 1 ≤ L), ← add_assoc,
      ← sum_add_distrib]
    push_cast
    congr 1
    · refine sum_congr rfl fun d _ => by ring
    · ring


/-! ## U3(b): the zonal-spacing perturbation -/

/-- `F_s(x) = -log(1 - s e^{-x})`; with `s = (-1)^d`, `f_d(β) = F_s(2πdβ)` (`fd_eq_Fs`), and the
in-terrace pair term is `M F_s(X_ab)`. -/
noncomputable def Fs (s x : ℝ) : ℝ := -log (1 - s * exp (-x))

/-- `D(t) = e^{-t}/(1 - e^{-t})`: Lipschitz constant of `F_s` on `[t, ∞)`. -/
noncomputable def Dlip (t : ℝ) : ℝ := exp (-t) / (1 - exp (-t))

lemma fd_eq_Fs (d : ℕ) (β : ℝ) : fd d β = Fs ((-1) ^ d) (2 * π * d * β) := by
  have h : xd d β = (-1) ^ d * exp (-(2 * π * d * β)) := by
    rw [xd, neg_pow, qb, ← Real.exp_nat_mul]; congr 2; ring
  rw [fd, Fs, h]

lemma one_sub_s_exp_pos {s x : ℝ} (hs : |s| = 1) (hx : 0 < x) : 0 < 1 - s * exp (-x) := by
  have h1 : exp (-x) < 1 := Real.exp_lt_one_iff.mpr (by linarith)
  have h2 : s * exp (-x) ≤ exp (-x) := by
    have := le_abs_self s; rw [hs] at this; nlinarith [exp_pos (-x)]
  linarith

lemma hasDerivAt_Fs {s x : ℝ} (hs : |s| = 1) (hx : 0 < x) :
    HasDerivAt (Fs s) (-(s * exp (-x)) / (1 - s * exp (-x))) x := by
  have h := ((((hasDerivAt_id x).neg.exp).const_mul s).const_sub 1).log
    (one_sub_s_exp_pos hs hx).ne'
  refine h.neg.congr_deriv ?_
  simp; ring

/-- **Lipschitz bound.** `|F_s(x) - F_s(y)| ≤ D(t)|x - y|` for `x, y ≥ t > 0`, `|s| = 1`. -/
theorem abs_Fs_sub_le {s t x y : ℝ} (hs : |s| = 1) (ht : 0 < t) (hx : t ≤ x) (hy : t ≤ y) :
    |Fs s x - Fs s y| ≤ Dlip t * |x - y| := by
  have hconv : Convex ℝ (Ici t) := convex_Ici t
  have key := hconv.norm_image_sub_le_of_norm_hasDerivWithin_le (f := Fs s)
    (f' := fun z => -(s * exp (-z)) / (1 - s * exp (-z))) (C := Dlip t)
    (fun z hz => (hasDerivAt_Fs hs (lt_of_lt_of_le ht hz)).hasDerivWithinAt)
    (fun z hz => by
      have hz' : t ≤ z := hz
      have hz0 : 0 < z := lt_of_lt_of_le ht hz'
      have hpos := one_sub_s_exp_pos hs hz0
      have he1 : exp (-z) ≤ exp (-t) := exp_le_exp.mpr (by linarith)
      have het : exp (-t) < 1 := Real.exp_lt_one_iff.mpr (by linarith)
      have hlow : 1 - exp (-z) ≤ 1 - s * exp (-z) := by
        have := le_abs_self s; rw [hs] at this
        have := neg_abs_le s; rw [hs] at this
        nlinarith [exp_pos (-z)]
      rw [Real.norm_eq_abs, abs_div, abs_neg, abs_mul, hs, one_mul, abs_of_pos (exp_pos _),
        abs_of_pos hpos, Dlip]
      exact div_le_div₀ (exp_pos _).le he1 (by linarith) (by linarith))
    (show y ∈ Ici t from hy) (show x ∈ Ici t from hx)
  rw [Real.norm_eq_abs, Real.norm_eq_abs] at key
  exact key

/-! ### Terrace data

A terrace of `L` rings `i = 0, …, L-1` (local index), population `M`, with `u_i = u₀ + 2Mi`,
`v_i = 2n - u_i` (zonal heights: `u_{i+1} - u_i = m_i + m_{i+1} = 2M`), `n = N - 1`. -/

variable (M n N u0 : ℝ)

/-- `u_i = u₀ + 2Mi`. -/
def uT (i : ℕ) : ℝ := u0 + 2 * M * i

/-- `v_i = 2n - u_i`. -/
def vT (i : ℕ) : ℝ := 2 * n - uT M u0 i

/-- `β_i = M² n² / (π N u_i v_i)`. -/
noncomputable def betaT (i : ℕ) : ℝ := M ^ 2 * n ^ 2 / (π * N * uT M u0 i * vT M n u0 i)

/-- `X_ab = M(ξ_b - ξ_a) = (M/2)[log(u_b/u_a) + log(v_a/v_b)]`, so that `ρ_ab = e^{-X_ab}`. -/
noncomputable def XT (a b : ℕ) : ℝ :=
  M / 2 * (log (uT M u0 b) - log (uT M u0 a) + log (vT M n u0 a) - log (vT M n u0 b))

variable {M n N u0}

/-- **Sandwich.** For `a < b` with `u_a, v_b > 0`, `d = b - a`:
`d M² (1/u_b + 1/v_a) ≤ X_ab ≤ d M² (1/u_a + 1/v_b)`. -/
theorem XT_sandwich (hM : 0 < M) {a b : ℕ} (hab : a < b) (hua : 0 < uT M u0 a)
    (hvb : 0 < vT M n u0 b) :
    ((b : ℝ) - a) * M ^ 2 * (1 / uT M u0 b + 1 / vT M n u0 a) ≤ XT M n u0 a b ∧
      XT M n u0 a b ≤ ((b : ℝ) - a) * M ^ 2 * (1 / uT M u0 a + 1 / vT M n u0 b) := by
  have hd : (0 : ℝ) < (b : ℝ) - a := by
    have : (a : ℝ) < b := by exact_mod_cast hab
    linarith
  set ua := uT M u0 a; set ub := uT M u0 b; set va := vT M n u0 a; set vb := vT M n u0 b
  have hw : ub - ua = 2 * M * ((b : ℝ) - a) := by simp only [ua, ub, uT]; ring
  have hw' : va - vb = 2 * M * ((b : ℝ) - a) := by simp only [va, vb, vT, uT]; ring
  have hub : 0 < ub := by nlinarith
  have hva : 0 < va := by nlinarith
  -- log bounds: 1 - 1/y ≤ log y ≤ y - 1
  have l1 : 1 - ua / ub ≤ log ub - log ua := by
    rw [← Real.log_div hub.ne' hua.ne']
    have := Real.one_sub_inv_le_log_of_pos (div_pos hub hua)
    rwa [inv_div] at this
  have l2 : log ub - log ua ≤ ub / ua - 1 := by
    rw [← Real.log_div hub.ne' hua.ne']; exact Real.log_le_sub_one_of_pos (div_pos hub hua)
  have l3 : 1 - vb / va ≤ log va - log vb := by
    rw [← Real.log_div hva.ne' hvb.ne']
    have := Real.one_sub_inv_le_log_of_pos (div_pos hva hvb)
    rwa [inv_div] at this
  have l4 : log va - log vb ≤ va / vb - 1 := by
    rw [← Real.log_div hva.ne' hvb.ne']; exact Real.log_le_sub_one_of_pos (div_pos hva hvb)
  have e1 : 1 - ua / ub = 2 * M * ((b : ℝ) - a) / ub := by field_simp; linarith
  have e2 : ub / ua - 1 = 2 * M * ((b : ℝ) - a) / ua := by field_simp; linarith
  have e3 : 1 - vb / va = 2 * M * ((b : ℝ) - a) / va := by field_simp; linarith
  have e4 : va / vb - 1 = 2 * M * ((b : ℝ) - a) / vb := by field_simp; linarith
  have hX : XT M n u0 a b = M / 2 * ((log ub - log ua) + (log va - log vb)) := by
    simp only [XT, ua, ub, va, vb]; ring
  rw [hX]
  constructor
  · have := add_le_add l1 l3
    rw [e1, e3] at this
    have := mul_le_mul_of_nonneg_left this (by linarith : (0 : ℝ) ≤ M / 2)
    refine le_trans (le_of_eq ?_) this
    field_simp
  · have := add_le_add l2 l4
    rw [e2, e4] at this
    have := mul_le_mul_of_nonneg_left this (by linarith : (0 : ℝ) ≤ M / 2)
    refine le_trans this (le_of_eq ?_)
    field_simp


/-- `X_ab` telescopes along the terrace. -/
lemma XT_succ (a b : ℕ) : XT M n u0 a (b + 1) = XT M n u0 a b + XT M n u0 b (b + 1) := by
  simp only [XT]; ring

/-- `β₊ = 1.354` (`|σ| ≤ 1/4` gives `β ≤ (25/16)β₀ ≤ 1.3532`). -/
noncomputable def betaPlus : ℝ := 1354 / 1000

/-- Strain-derived bound `M² ≤ c₁ u_i`, `M² ≤ c₁ v_i` with `c₁ = 2πβ₊N/n`. -/
lemma M_sq_le (hn : 0 < n) (hN : 0 < N) {i : ℕ} (hu : 0 < uT M u0 i) (hv : 0 < vT M n u0 i)
    (hβ : betaT M n N u0 i ≤ betaPlus) :
    M ^ 2 ≤ 2 * π * betaPlus * N / n * uT M u0 i ∧ M ^ 2 ≤ 2 * π * betaPlus * N / n * vT M n u0 i := by
  have hsum : uT M u0 i + vT M n u0 i = 2 * n := by simp only [vT]; ring
  have hD : 0 < π * N * uT M u0 i * vT M n u0 i := by positivity
  unfold betaT at hβ
  rw [div_le_iff₀ hD] at hβ
  have hb : 0 < betaPlus := by norm_num [betaPlus]
  have hπ := pi_pos
  constructor
  · rw [div_mul_eq_mul_div, le_div_iff₀ hn]
    have h1 : M ^ 2 * n ^ 2 ≤ betaPlus * (π * N * uT M u0 i) * (2 * n) := by
      have : vT M n u0 i ≤ 2 * n := by linarith
      calc M ^ 2 * n ^ 2 ≤ betaPlus * (π * N * uT M u0 i * vT M n u0 i) := hβ
        _ = betaPlus * (π * N * uT M u0 i) * vT M n u0 i := by ring
        _ ≤ betaPlus * (π * N * uT M u0 i) * (2 * n) := by gcongr
    nlinarith
  · rw [div_mul_eq_mul_div, le_div_iff₀ hn]
    have h1 : M ^ 2 * n ^ 2 ≤ betaPlus * (π * N * vT M n u0 i) * (2 * n) := by
      have : uT M u0 i ≤ 2 * n := by linarith
      calc M ^ 2 * n ^ 2 ≤ betaPlus * (π * N * uT M u0 i * vT M n u0 i) := hβ
        _ = betaPlus * (π * N * vT M n u0 i) * uT M u0 i := by ring
        _ ≤ betaPlus * (π * N * vT M n u0 i) * (2 * n) := by gcongr
    nlinarith

/-- One step of the terrace: `X_{j,j+1} ≥ γ := 2πβ₋(1 - M/n)` when `β_j, β_{j+1} ≥ β₋`, `N ≥ n`. -/
lemma XT_step_ge (hM : 0 < M) (hn : 0 < n) (hNn : n ≤ N) (hMn : M ≤ n) {j : ℕ}
    (hu : 0 < uT M u0 j) (hv : 0 < vT M n u0 (j + 1))
    (hβj : betaMinus ≤ betaT M n N u0 j) (hβj1 : betaMinus ≤ betaT M n N u0 (j + 1)) :
    2 * π * betaMinus * (1 - M / n) ≤ XT M n u0 j (j + 1) := by
  have hs := (XT_sandwich (n := n) (u0 := u0) hM (Nat.lt_succ_self j) hu hv).1
  have hN : 0 < N := lt_of_lt_of_le hn hNn
  have hu1 : 0 < uT M u0 (j + 1) := by simp only [uT] at hu ⊢; push_cast; nlinarith
  have hvj : 0 < vT M n u0 j := by simp only [vT, uT] at hv ⊢; push_cast at hv; nlinarith
  have hπ := pi_pos
  have hb : 0 < betaMinus := by norm_num [betaMinus]
  -- M²/u_{j+1} ≥ πβ₋ N v_{j+1}/n²,  M²/v_j ≥ πβ₋ N u_j/n²
  have k1 : π * betaMinus * N * vT M n u0 (j + 1) / n ^ 2 ≤ M ^ 2 / uT M u0 (j + 1) := by
    unfold betaT at hβj1
    rw [le_div_iff₀ (by positivity)] at hβj1
    rw [div_le_div_iff₀ (by positivity) hu1]; nlinarith
  have k2 : π * betaMinus * N * uT M u0 j / n ^ 2 ≤ M ^ 2 / vT M n u0 j := by
    unfold betaT at hβj
    rw [le_div_iff₀ (by positivity)] at hβj
    rw [div_le_div_iff₀ (by positivity) hvj]; nlinarith
  have hsum : vT M n u0 (j + 1) + uT M u0 j = 2 * n - 2 * M := by
    simp only [vT, uT]; push_cast; ring
  have e : ((j + 1 : ℕ) : ℝ) - j = 1 := by push_cast; ring
  rw [e, one_mul, one_div, one_div] at hs
  have k3 : π * betaMinus * N * (2 * n - 2 * M) / n ^ 2 ≤ M ^ 2 * ((uT M u0 (j + 1))⁻¹ + (vT M n u0 j)⁻¹) := by
    rw [mul_add, ← div_eq_mul_inv, ← div_eq_mul_inv, ← hsum, mul_add, add_div]; linarith
  have k4 : 2 * π * betaMinus * (1 - M / n) ≤ π * betaMinus * N * (2 * n - 2 * M) / n ^ 2 := by
    rw [le_div_iff₀ (by positivity)]
    have e2 : 2 * π * betaMinus * (1 - M / n) * n ^ 2 = 2 * π * betaMinus * n * (n - M) := by
      field_simp
    rw [e2]
    have h1 : 0 ≤ n - M := by linarith
    have h2 : 0 ≤ 2 * π * betaMinus * (n - M) := by positivity
    nlinarith [mul_le_mul_of_nonneg_left hNn h2]
  linarith

/-- Hypotheses on a terrace (local indices `0 ≤ i < L`): the U0 facts used by U3(b). -/
structure TerraceHyp (M n N u0 : ℝ) (L : ℕ) : Prop where
  hM : 0 < M
  hn : 0 < n
  hN : N = n + 1
  hMn : 4 * M ≤ n
  hu : ∀ i < L, 0 < uT M u0 i
  hv : ∀ i < L, 0 < vT M n u0 i
  hβ : ∀ i < L, betaMinus ≤ betaT M n N u0 i ∧ betaT M n N u0 i ≤ betaPlus

/-- Decay rate `γ = 2πβ₋(1 - M/n)`. -/
noncomputable def gam (M n : ℝ) : ℝ := 2 * π * betaMinus * (1 - M / n)

/-- `c₁ = 2πβ₊N/n`. -/
noncomputable def c1 (n N : ℝ) : ℝ := 2 * π * betaPlus * N / n

lemma XT_ge {L : ℕ} (h : TerraceHyp M n N u0 L) {a b : ℕ} (hab : a < b) (hb : b < L) :
    gam M n * ((b : ℝ) - a) ≤ XT M n u0 a b := by
  obtain ⟨k, rfl⟩ : ∃ k, b = a + 1 + k := ⟨b - a - 1, by omega⟩
  have hNn : n ≤ N := by rw [h.hN]; linarith
  have hMn : M ≤ n := by linarith [h.hMn, h.hM]
  induction k with
  | zero =>
    have := XT_step_ge h.hM h.hn hNn hMn (h.hu a (by omega)) (h.hv (a + 1) (by omega))
      (h.hβ a (by omega)).1 (h.hβ (a + 1) (by omega)).1
    simp only [add_zero, gam] at this ⊢; push_cast; linarith
  | succ k ih =>
    have ih' := ih (by omega) (by omega)
    have hst := XT_step_ge h.hM h.hn hNn hMn (h.hu (a + 1 + k) (by omega))
      (h.hv (a + 1 + k + 1) (by omega)) (h.hβ (a + 1 + k) (by omega)).1
      (h.hβ (a + 1 + k + 1) (by omega)).1
    rw [show a + 1 + (k + 1) = a + 1 + k + 1 by omega, XT_succ]
    simp only [gam] at ih' hst ⊢
    push_cast at ih' ⊢
    linarith

lemma width_le {ua ub va vb M d c : ℝ} (hua : 0 < ua) (hub : 0 < ub) (hva : 0 < va) (hvb : 0 < vb)
    (hM : 0 < M) (hd : 0 < d) (hc : 0 < c) (hw : ub - ua = 2 * M * d) (hw' : va - vb = 2 * M * d)
    (iua : 1 / ua ≤ c / M ^ 2) (iub : 1 / ub ≤ c / M ^ 2) (iva : 1 / va ≤ c / M ^ 2)
    (ivb : 1 / vb ≤ c / M ^ 2) :
    d * M ^ 2 * (1 / ua + 1 / vb) - d * M ^ 2 * (1 / ub + 1 / va) ≤ 4 * c ^ 2 * d ^ 2 / M := by
  have e : d * M ^ 2 * (1 / ua + 1 / vb) - d * M ^ 2 * (1 / ub + 1 / va) =
      2 * d ^ 2 * M ^ 3 * (1 / ua * (1 / ub) + 1 / va * (1 / vb)) := by
    have hub' : ub = ua + 2 * M * d := by linarith
    have hva' : va = vb + 2 * M * d := by linarith
    subst hub' hva'
    field_simp
    ring
  rw [e]
  have p1 : 1 / ua * (1 / ub) ≤ c / M ^ 2 * (c / M ^ 2) :=
    mul_le_mul iua iub (by positivity) (by positivity)
  have p2 : 1 / va * (1 / vb) ≤ c / M ^ 2 * (c / M ^ 2) :=
    mul_le_mul iva ivb (by positivity) (by positivity)
  calc 2 * d ^ 2 * M ^ 3 * (1 / ua * (1 / ub) + 1 / va * (1 / vb))
      ≤ 2 * d ^ 2 * M ^ 3 * (c / M ^ 2 * (c / M ^ 2) + c / M ^ 2 * (c / M ^ 2)) := by
        gcongr
    _ = 4 * c ^ 2 * d ^ 2 / M := by field_simp; ring

lemma Y_sub_beta {u v n M d : ℝ} (hu : 0 < u) (hv : 0 < v) (hn : 0 < n) (hsum : u + v = 2 * n) :
    d * M ^ 2 * (1 / u + 1 / v) - 2 * π * d * (M ^ 2 * n ^ 2 / (π * (n + 1) * u * v)) =
      2 * π * d * (M ^ 2 * n ^ 2 / (π * (n + 1) * u * v)) / n := by
  have hv' : v = 2 * n - u := by linarith
  subst hv'
  have hπ := pi_pos
  field_simp
  ring

/-- **Per-pair comparison.** For `a < b < L` and `k ∈ {a, b}`, `d = b - a`:
`|X_ab - 2πdβ_k| ≤ 4c₁²d²/M + 2πβ₊d/n`. -/
lemma abs_XT_sub_le {L : ℕ} (h : TerraceHyp M n N u0 L) {a b : ℕ} (hab : a < b) (hb : b < L)
    {k : ℕ} (hk : k = a ∨ k = b) :
    |XT M n u0 a b - 2 * π * ((b : ℝ) - a) * betaT M n N u0 k| ≤
      4 * c1 n N ^ 2 * ((b : ℝ) - a) ^ 2 / M + 2 * π * betaPlus * ((b : ℝ) - a) / n := by
  have hM := h.hM; have hn := h.hn
  have hN : 0 < N := by rw [h.hN]; linarith
  have hd : (0 : ℝ) < (b : ℝ) - a := by
    have : (a : ℝ) < b := by exact_mod_cast hab
    linarith
  have hua := h.hu a (by omega); have hub := h.hu b hb
  have hva := h.hv a (by omega); have hvb := h.hv b hb
  obtain ⟨slo, shi⟩ := XT_sandwich (n := n) (u0 := u0) hM hab hua hvb
  have hw : uT M u0 b - uT M u0 a = 2 * M * ((b : ℝ) - a) := by simp only [uT]; ring
  have hw' : vT M n u0 a - vT M n u0 b = 2 * M * ((b : ℝ) - a) := by simp only [vT, uT]; ring
  have hc1 : 0 < c1 n N := by unfold c1 betaPlus; positivity
  have inv_le : ∀ {w : ℝ}, 0 < w → M ^ 2 ≤ c1 n N * w → 1 / w ≤ c1 n N / M ^ 2 := by
    intro w hw hMw
    rw [div_le_div_iff₀ hw (by positivity)]; linarith
  obtain ⟨ma1, ma2⟩ := M_sq_le hn hN hua hva (h.hβ a (by omega)).2
  obtain ⟨mb1, mb2⟩ := M_sq_le hn hN hub hvb (h.hβ b hb).2
  have hW := width_le hua hub hva hvb hM hd hc1 hw hw' (inv_le hua ma1) (inv_le hub mb1)
    (inv_le hva ma2) (inv_le hvb mb2)
  have hpos : 0 < 2 * M * ((b : ℝ) - a) := by positivity
  have i1 : 1 / uT M u0 b ≤ 1 / uT M u0 a := one_div_le_one_div_of_le hua (by linarith)
  have i2 : 1 / vT M n u0 a ≤ 1 / vT M n u0 b := one_div_le_one_div_of_le hvb (by linarith)
  have hβk : betaT M n N u0 k ≤ betaPlus := by
    rcases hk with rfl | rfl
    · exact (h.hβ _ (by omega)).2
    · exact (h.hβ _ hb).2
  have hβk0 : 0 ≤ betaT M n N u0 k := by
    have := (show betaMinus ≤ betaT M n N u0 k by
      rcases hk with rfl | rfl
      · exact (h.hβ _ (by omega)).1
      · exact (h.hβ _ hb).1)
    unfold betaMinus at this; linarith
  -- Y_k := d M² (1/u_k + 1/v_k) lies in the sandwich
  have hY : ((b : ℝ) - a) * M ^ 2 * (1 / uT M u0 b + 1 / vT M n u0 a) ≤
        ((b : ℝ) - a) * M ^ 2 * (1 / uT M u0 k + 1 / vT M n u0 k) ∧
      ((b : ℝ) - a) * M ^ 2 * (1 / uT M u0 k + 1 / vT M n u0 k) ≤
        ((b : ℝ) - a) * M ^ 2 * (1 / uT M u0 a + 1 / vT M n u0 b) := by
    rcases hk with rfl | rfl
    · constructor <;> gcongr
    · constructor <;> gcongr
  have huk : 0 < uT M u0 k ∧ 0 < vT M n u0 k := by
    rcases hk with rfl | rfl
    · exact ⟨hua, hva⟩
    · exact ⟨hub, hvb⟩
  have hsum : uT M u0 k + vT M n u0 k = 2 * n := by simp only [vT]; ring
  have hYb := Y_sub_beta (M := M) (d := (b : ℝ) - a) huk.1 huk.2 hn hsum
  have hbeta : betaT M n N u0 k = M ^ 2 * n ^ 2 / (π * (n + 1) * uT M u0 k * vT M n u0 k) := by
    rw [betaT, h.hN]
  rw [← hbeta] at hYb
  have hYb2 : 2 * π * ((b : ℝ) - a) * betaT M n N u0 k / n ≤ 2 * π * betaPlus * ((b : ℝ) - a) / n := by
    have h0 : 0 ≤ 2 * π * ((b : ℝ) - a) := by positivity
    have : 2 * π * ((b : ℝ) - a) * betaT M n N u0 k ≤ 2 * π * betaPlus * ((b : ℝ) - a) := by
      nlinarith [mul_le_mul_of_nonneg_left hβk h0]
    exact div_le_div_of_nonneg_right this hn.le
  have hYb3 : 0 ≤ 2 * π * ((b : ℝ) - a) * betaT M n N u0 k / n := by positivity
  obtain ⟨hY1, hY2⟩ := hY
  rw [abs_le]
  constructor <;> linarith


lemma gam_pos {L : ℕ} (h : TerraceHyp M n N u0 L) : 3 / 4 * (2 * π * betaMinus) ≤ gam M n := by
  have hMn : M / n ≤ 1 / 4 := by rw [div_le_iff₀ h.hn]; linarith [h.hMn]
  unfold gam; have : 0 < 2 * π * betaMinus := by unfold betaMinus; positivity
  nlinarith

lemma gam_le {L : ℕ} (h : TerraceHyp M n N u0 L) : gam M n ≤ 2 * π * betaMinus := by
  have : 0 ≤ M / n := div_nonneg h.hM.le h.hn.le
  unfold gam; have : 0 < 2 * π * betaMinus := by unfold betaMinus; positivity
  nlinarith

/-- `r = e^{-γ} < 1/4`. -/
lemma exp_neg_gam_lt {L : ℕ} (h : TerraceHyp M n N u0 L) : exp (-gam M n) < 1 / 4 := by
  have hg := gam_pos h
  have hπ := pi_gt_three
  have h1 : (2 : ℝ) ≤ gam M n := by unfold betaMinus at hg; nlinarith
  have h2 := quadratic_le_exp_of_nonneg (by linarith : (0 : ℝ) ≤ gam M n)
  have h3 : (4 : ℝ) < exp (gam M n) := by nlinarith
  rw [exp_neg, inv_lt_comm₀ (exp_pos _) (by norm_num)]; norm_num; linarith

/-- `D(γd) ≤ r^d/(1 - r)`, `r = e^{-γ}`, `d ≥ 1`. -/
lemma Dlip_le {γ : ℝ} (hγ : 0 < γ) {d : ℕ} (hd : 1 ≤ d) :
    Dlip (γ * d) ≤ exp (-γ) ^ d / (1 - exp (-γ)) := by
  have hr : exp (-γ) < 1 := Real.exp_lt_one_iff.mpr (by linarith)
  have hrd : exp (-(γ * d)) = exp (-γ) ^ d := by rw [← Real.exp_nat_mul]; congr 1; ring
  have hle : exp (-γ) ^ d ≤ exp (-γ) := by
    calc exp (-γ) ^ d ≤ exp (-γ) ^ 1 := pow_le_pow_of_le_one (exp_pos _).le hr.le hd
      _ = exp (-γ) := pow_one _
  rw [Dlip, hrd]
  exact div_le_div₀ (by positivity) le_rfl (by linarith) (by linarith)

/-- Deficit at one end: `Σ_{1≤d≤r} f_d(β) ≤ b(β) + Q^{r+1}/(1 - Q)²` for `β ≥ 0.486`, `Q = 1/20`. -/
lemma partial_fd_le {β : ℝ} (hβ : 243 / 500 ≤ β) (r : ℕ) :
    ∑ d ∈ Ico 1 (r + 1), fd d β ≤ bsum β + (1 / 20) ^ (r + 1) / (1 - 1 / 20) ^ 2 := by
  have hβ0 : 0 < β := lt_of_lt_of_le (by norm_num) hβ
  have hQ := qb_le_twentieth hβ
  have hs := (summable_fd hβ0).sum_add_tsum_nat_add r
  have hfin : ∑ d ∈ Ico 1 (r + 1), fd d β = ∑ j ∈ range r, fd (j + 1) β := by
    rw [sum_Ico_eq_sum_range]; simp only [Nat.add_sub_cancel]
    exact sum_congr rfl fun j _ => by rw [add_comm]
  set Q : ℝ := 1 / 20
  have hg : HasSum (fun j : ℕ => Q ^ (r + 1) / (1 - Q) * Q ^ j) (Q ^ (r + 1) / (1 - Q) * (1 - Q)⁻¹) :=
    (hasSum_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left _
  have ht := tsum_of_norm_bounded hg (f := fun j : ℕ => fd (j + r + 1) β) (fun j => by
    rw [Real.norm_eq_abs]
    refine (abs_fd_le (by omega) hβ0 hQ (by norm_num)).trans (le_of_eq ?_)
    rw [show j + r + 1 = j + (r + 1) by omega, pow_add]; ring)
  rw [Real.norm_eq_abs] at ht
  have := neg_abs_le (∑' j : ℕ, fd (j + r + 1) β)
  rw [hfin]
  have e : Q ^ (r + 1) / (1 - Q) * (1 - Q)⁻¹ = Q ^ (r + 1) / (1 - Q) ^ 2 := by
    field_simp
  rw [bsum, ← hs]
  linarith

lemma sq_succ_le_four_pow (j : ℕ) : ((j : ℝ) + 1) ^ 2 ≤ 4 ^ j := by
  induction j with
  | zero => norm_num
  | succ k ih =>
    have h4 : (4 : ℝ) ^ (k + 1) = 4 ^ k * 4 := pow_succ 4 k
    have hk : (0 : ℝ) ≤ k := Nat.cast_nonneg k
    have : ((k : ℝ) + 1 + 1) ^ 2 ≤ 4 * ((k : ℝ) + 1) ^ 2 := by nlinarith
    push_cast; rw [h4]; linarith

/-- `Σ_{1≤d<L} d² r^d ≤ r/(1 - 4r)` for `0 ≤ r < 1/4`. -/
lemma sum_sq_geom_le {r : ℝ} (h0 : 0 ≤ r) (h1 : r < 1 / 4) (L : ℕ) :
    ∑ d ∈ Ico 1 L, ((d : ℝ)) ^ 2 * r ^ d ≤ r / (1 - 4 * r) := by
  have hb : ∀ d ∈ Finset.Ico 1 L, ((d : ℝ)) ^ 2 * r ^ d ≤ (4 * r) ^ d / 4 := by
    intro d hd
    have hd1 : 1 ≤ d := (Finset.mem_Ico.mp hd).1
    obtain ⟨j, rfl⟩ : ∃ j, d = j + 1 := ⟨d - 1, by omega⟩
    have hj := sq_succ_le_four_pow j
    push_cast
    rw [mul_pow, pow_succ 4 j]
    have : 0 ≤ r ^ (j + 1) := by positivity
    nlinarith [mul_le_mul_of_nonneg_right hj this]
  calc ∑ d ∈ Ico 1 L, ((d : ℝ)) ^ 2 * r ^ d ≤ ∑ d ∈ Ico 1 L, (4 * r) ^ d / 4 := sum_le_sum hb
    _ = (∑ d ∈ Ico 1 L, (4 * r) ^ d) / 4 := by rw [sum_div]
    _ ≤ ((4 * r) ^ 1 / (1 - 4 * r)) / 4 := by
        gcongr; exact geom_sum_Ico_le_of_lt_one (by positivity) (by linarith)
    _ = r / (1 - 4 * r) := by field_simp

/-- `K = (4c₁² + 2πβ₊M/n)/(1 - r)`, `r = e^{-γ}`. -/
noncomputable def Kc (M n N : ℝ) : ℝ :=
  (4 * c1 n N ^ 2 + 2 * π * betaPlus * M / n) / (1 - exp (-gam M n))

/-- **Pair bound.** For `a < b < L`, `d = b - a`:
`M F_s(X_ab) ≤ (M/2)(f_d(β_a) + f_d(β_b)) + K d² r^d`, `s = (-1)^d`, `r = e^{-γ}`. -/
lemma pair_bound {L : ℕ} (h : TerraceHyp M n N u0 L) {a b : ℕ} (hab : a < b) (hb : b < L) :
    M * Fs ((-1) ^ (b - a)) (XT M n u0 a b) ≤
      M / 2 * (fd (b - a) (betaT M n N u0 a) + fd (b - a) (betaT M n N u0 b)) +
        Kc M n N * ((b - a : ℕ) : ℝ) ^ 2 * exp (-gam M n) ^ (b - a) := by
  have hM := h.hM; have hn := h.hn
  have hs : |((-1 : ℝ)) ^ (b - a)| = 1 := by simp
  have hcast : ((b - a : ℕ) : ℝ) = (b : ℝ) - a := by rw [Nat.cast_sub hab.le]
  have hd1 : (1 : ℝ) ≤ ((b - a : ℕ) : ℝ) := by
    have : 1 ≤ b - a := by omega
    exact_mod_cast this
  have hg0 : 0 < gam M n := lt_of_lt_of_le (by unfold betaMinus; positivity) (gam_pos h)
  set d : ℝ := ((b - a : ℕ) : ℝ) with hd_def
  set t : ℝ := gam M n * d with ht_def
  have ht0 : 0 < t := by positivity
  have hX : t ≤ XT M n u0 a b := by rw [ht_def, hcast]; exact XT_ge h hab hb
  have hxk : ∀ k, k = a ∨ k = b → t ≤ 2 * π * d * betaT M n N u0 k := by
    intro k hk
    have hβk : betaMinus ≤ betaT M n N u0 k := by
      rcases hk with rfl | rfl
      · exact (h.hβ _ (by omega)).1
      · exact (h.hβ _ hb).1
    have hgl := gam_le h
    have hd0 : 0 ≤ d := by linarith
    rw [ht_def]
    have hπ := pi_pos
    nlinarith [mul_le_mul_of_nonneg_right hgl hd0, mul_le_mul_of_nonneg_left hβk
      (by positivity : (0 : ℝ) ≤ 2 * π * d)]
  set E : ℝ := 4 * c1 n N ^ 2 * d ^ 2 / M + 2 * π * betaPlus * d / n with hE
  have hcmp : ∀ k, k = a ∨ k = b →
      Fs ((-1) ^ (b - a)) (XT M n u0 a b) - fd (b - a) (betaT M n N u0 k) ≤ Dlip t * E := by
    intro k hk
    rw [fd_eq_Fs]
    have hL := abs_Fs_sub_le hs ht0 hX (hxk k hk)
    have hA := abs_XT_sub_le h hab hb hk
    rw [← hcast] at hA
    have hD : 0 ≤ Dlip t := by
      unfold Dlip
      have : exp (-t) < 1 := Real.exp_lt_one_iff.mpr (by linarith)
      exact div_nonneg (exp_pos _).le (by linarith)
    calc Fs ((-1) ^ (b - a)) (XT M n u0 a b) - Fs ((-1) ^ (b - a)) (2 * π * d * betaT M n N u0 k)
        ≤ |Fs ((-1) ^ (b - a)) (XT M n u0 a b) - Fs ((-1) ^ (b - a)) (2 * π * d * betaT M n N u0 k)| :=
          le_abs_self _
      _ ≤ Dlip t * |XT M n u0 a b - 2 * π * d * betaT M n N u0 k| := hL
      _ ≤ Dlip t * E := mul_le_mul_of_nonneg_left hA hD
  have h1 := hcmp a (Or.inl rfl)
  have h2 := hcmp b (Or.inr rfl)
  -- M · D(t) · E ≤ K d² r^d
  have hDl := Dlip_le hg0 (d := b - a) (by omega)
  rw [← hd_def, ← ht_def] at hDl
  have hr1 : exp (-gam M n) < 1 := Real.exp_lt_one_iff.mpr (by linarith)
  have hE' : M * E ≤ (4 * c1 n N ^ 2 + 2 * π * betaPlus * M / n) * d ^ 2 := by
    rw [hE, mul_add, add_mul]
    have hb0 : 0 ≤ 2 * π * betaPlus * M / n := by unfold betaPlus; positivity
    have : M * (2 * π * betaPlus * d / n) = 2 * π * betaPlus * M / n * d := by ring
    rw [this]
    have hdd : d ≤ d ^ 2 := by nlinarith
    have : M * (4 * c1 n N ^ 2 * d ^ 2 / M) = 4 * c1 n N ^ 2 * d ^ 2 := by field_simp
    rw [this]
    nlinarith [mul_le_mul_of_nonneg_left hdd hb0]
  have hE0 : 0 ≤ M * E := by
    rw [hE]; unfold betaPlus; have : 0 ≤ d := by linarith
    positivity
  have hfin : M * (Dlip t * E) ≤ Kc M n N * d ^ 2 * exp (-gam M n) ^ (b - a) := by
    calc M * (Dlip t * E) = Dlip t * (M * E) := by ring
      _ ≤ exp (-gam M n) ^ (b - a) / (1 - exp (-gam M n)) * (M * E) :=
          mul_le_mul_of_nonneg_right hDl hE0
      _ ≤ exp (-gam M n) ^ (b - a) / (1 - exp (-gam M n)) *
            ((4 * c1 n N ^ 2 + 2 * π * betaPlus * M / n) * d ^ 2) :=
          mul_le_mul_of_nonneg_left hE' (div_nonneg (by positivity) (by linarith))
      _ = Kc M n N * d ^ 2 * exp (-gam M n) ^ (b - a) := by unfold Kc; ring
  have : M * Fs ((-1) ^ (b - a)) (XT M n u0 a b) ≤
      M / 2 * (fd (b - a) (betaT M n N u0 a) + fd (b - a) (betaT M n N u0 b)) + M * (Dlip t * E) := by
    nlinarith
  linarith

/-- The in-terrace part of `E_mult` under the parity stagger: `Σ_{a<b<L} M F_{(-1)^{b-a}}(X_ab)`
(`= -M Σ_{a<b} log(1 - (-1)^{b-a} ρ_ab)`, `ρ_ab = e^{-X_ab}`). -/
noncomputable def Ein (M n u0 : ℝ) (L : ℕ) : ℝ :=
  ∑ b ∈ range L, ∑ a ∈ range b, M * Fs ((-1) ^ (b - a)) (XT M n u0 a b)

/-- `c⁺ = Q/(1 - Q)³` with `Q = 1/20` (`≈ 0.0583 ≤ 0.07`): end deficit of the two ends. -/
noncomputable def cplus : ℝ := (1 / 20) / (1 - 1 / 20) ^ 3

/-- `C₃ = K r/(1 - 4r)`, `r = e^{-γ}`: per-ring perturbation constant. -/
noncomputable def C3 (M n N : ℝ) : ℝ := Kc M n N * exp (-gam M n) / (1 - 4 * exp (-gam M n))

lemma sum_range_sub_eq (f : ℕ → ℝ) (b : ℕ) :
    ∑ a ∈ range b, f (b - a) = ∑ d ∈ Ico 1 (b + 1), f d := by
  rw [← sum_range_reflect, sum_Ico_eq_sum_range]
  simp only [Nat.add_sub_cancel]
  refine sum_congr rfl fun j hj => ?_
  have := mem_range.mp hj
  congr 1; omega

lemma sum_Ico_sub_eq (f : ℕ → ℝ) (a L : ℕ) :
    ∑ b ∈ Ico (a + 1) L, f (b - a) = ∑ d ∈ Ico 1 (L - a), f d := by
  rw [sum_Ico_eq_sum_range, sum_Ico_eq_sum_range]
  rw [show L - (a + 1) = L - a - 1 by omega]
  refine sum_congr rfl fun j _ => ?_
  congr 1; omega

lemma sum_pow_succ_le {Q : ℝ} (h0 : 0 ≤ Q) (h1 : Q < 1) (L : ℕ) :
    ∑ k ∈ range L, Q ^ (k + 1) ≤ Q / (1 - Q) := by
  have : ∑ k ∈ range L, Q ^ (k + 1) = ∑ d ∈ Ico 1 (L + 1), Q ^ d := by
    rw [sum_Ico_eq_sum_range]; simp only [Nat.add_sub_cancel]
    exact sum_congr rfl fun j _ => by rw [add_comm]
  rw [this]
  simpa using geom_sum_Ico_le_of_lt_one (m := 1) (n := L + 1) h0 h1

/-- **U3(b), in-terrace perturbation bound.** Under `TerraceHyp` (`|σ| ≤ 1/4` on the terrace in
the form `β_i ∈ [0.487, 1.354]`, `4M ≤ n`, zonal spacing `u_{i+1} = u_i + 2M`, parity stagger
built into `Ein`):
`E_in ≤ M Σ_{i<L} b(β_i) + M c⁺ + C₃ L`. -/
theorem terrace_upper {L : ℕ} (h : TerraceHyp M n N u0 L) :
    Ein M n u0 L ≤ M * ∑ i ∈ range L, bsum (betaT M n N u0 i) + M * cplus + C3 M n N * L := by
  have hM := h.hM
  set r : ℝ := exp (-gam M n) with hr
  have hr0 : 0 ≤ r := (exp_pos _).le
  have hr4 : r < 1 / 4 := exp_neg_gam_lt h
  have hK : 0 ≤ Kc M n N := by
    unfold Kc; have := h.hn; unfold betaPlus
    exact div_nonneg (by positivity) (by linarith)
  have hβ' : ∀ i < L, 243 / 500 ≤ betaT M n N u0 i := fun i hi => by
    have := (h.hβ i hi).1; unfold betaMinus at this; linarith
  set Q : ℝ := 1 / 20 with hQ
  -- step 1: pairwise bound
  have S1 : Ein M n u0 L ≤ ∑ b ∈ range L, ∑ a ∈ range b,
      (M / 2 * fd (b - a) (betaT M n N u0 a) + M / 2 * fd (b - a) (betaT M n N u0 b) +
        Kc M n N * ((b - a : ℕ) : ℝ) ^ 2 * r ^ (b - a)) := by
    apply sum_le_sum; intro b hb; apply sum_le_sum; intro a ha
    have := pair_bound h (mem_range.mp ha) (mem_range.mp hb)
    linarith
  simp only [sum_add_distrib] at S1
  -- error part
  have hErr : ∑ b ∈ range L, ∑ a ∈ range b, Kc M n N * ((b - a : ℕ) : ℝ) ^ 2 * r ^ (b - a) ≤
      C3 M n N * L := by
    rw [sum_pairs_dist (fun d => Kc M n N * (d : ℝ) ^ 2 * r ^ d) L]
    have hle : ∑ d ∈ Ico 1 L, ((L : ℝ) - d) * (Kc M n N * (d : ℝ) ^ 2 * r ^ d) ≤
        ∑ d ∈ Ico 1 L, (L : ℝ) * (Kc M n N * (d : ℝ) ^ 2 * r ^ d) := by
      apply sum_le_sum; intro d _
      have : 0 ≤ Kc M n N * (d : ℝ) ^ 2 * r ^ d := by positivity
      nlinarith [Nat.cast_nonneg (α := ℝ) d]
    refine hle.trans ?_
    have eK : ∑ d ∈ Ico 1 L, (L : ℝ) * (Kc M n N * (d : ℝ) ^ 2 * r ^ d) =
        (L : ℝ) * (Kc M n N * ∑ d ∈ Ico 1 L, (d : ℝ) ^ 2 * r ^ d) := by
      simp only [mul_sum]; exact sum_congr rfl fun d _ => by ring
    rw [eK]
    have hs := sum_sq_geom_le hr0 hr4 L
    have : (L : ℝ) * (Kc M n N * ∑ d ∈ Ico 1 L, (d : ℝ) ^ 2 * r ^ d) ≤
        (L : ℝ) * (Kc M n N * (r / (1 - 4 * r))) := by gcongr
    refine this.trans (le_of_eq ?_)
    unfold C3; rw [← hr]; ring
  -- part B: second ring of each pair
  have hB : ∑ b ∈ range L, ∑ a ∈ range b, M / 2 * fd (b - a) (betaT M n N u0 b) ≤
      M / 2 * (∑ b ∈ range L, bsum (betaT M n N u0 b) + Q / (1 - Q) / (1 - Q) ^ 2) := by
    have e : ∀ b ∈ range L, ∑ a ∈ range b, M / 2 * fd (b - a) (betaT M n N u0 b) =
        M / 2 * ∑ d ∈ Ico 1 (b + 1), fd d (betaT M n N u0 b) := fun b _ => by
      rw [← mul_sum, sum_range_sub_eq (fun d => fd d (betaT M n N u0 b)) b]
    rw [sum_congr rfl e, ← mul_sum]
    apply mul_le_mul_of_nonneg_left _ (by linarith)
    calc ∑ b ∈ range L, ∑ d ∈ Ico 1 (b + 1), fd d (betaT M n N u0 b)
        ≤ ∑ b ∈ range L, (bsum (betaT M n N u0 b) + Q ^ (b + 1) / (1 - Q) ^ 2) :=
          sum_le_sum fun b hb => partial_fd_le (hβ' b (mem_range.mp hb)) b
      _ = ∑ b ∈ range L, bsum (betaT M n N u0 b) + (∑ b ∈ range L, Q ^ (b + 1)) / (1 - Q) ^ 2 := by
          rw [sum_add_distrib, sum_div]
      _ ≤ _ := by
          gcongr
          exact sum_pow_succ_le (by norm_num) (by norm_num) L
  -- part A: first ring of each pair
  have hA : ∑ b ∈ range L, ∑ a ∈ range b, M / 2 * fd (b - a) (betaT M n N u0 a) ≤
      M / 2 * (∑ a ∈ range L, bsum (betaT M n N u0 a) + Q / (1 - Q) / (1 - Q) ^ 2) := by
    have hswap : ∑ b ∈ range L, ∑ a ∈ range b, M / 2 * fd (b - a) (betaT M n N u0 a) =
        ∑ a ∈ range L, ∑ b ∈ Ico (a + 1) L, M / 2 * fd (b - a) (betaT M n N u0 a) := by
      have := sum_Ico_Ico_comm' 0 L (fun a b => M / 2 * fd (b - a) (betaT M n N u0 a))
      simp only [← range_eq_Ico] at this
      exact this.symm
    rw [hswap]
    have e : ∀ a ∈ range L, ∑ b ∈ Ico (a + 1) L, M / 2 * fd (b - a) (betaT M n N u0 a) =
        M / 2 * ∑ d ∈ Ico 1 (L - a - 1 + 1), fd d (betaT M n N u0 a) := fun a ha => by
      rw [← mul_sum, sum_Ico_sub_eq (fun d => fd d (betaT M n N u0 a)) a L,
        show L - a - 1 + 1 = L - a by have := mem_range.mp ha; omega]
    rw [sum_congr rfl e, ← mul_sum]
    apply mul_le_mul_of_nonneg_left _ (by linarith)
    calc ∑ a ∈ range L, ∑ d ∈ Ico 1 (L - a - 1 + 1), fd d (betaT M n N u0 a)
        ≤ ∑ a ∈ range L, (bsum (betaT M n N u0 a) + Q ^ (L - a - 1 + 1) / (1 - Q) ^ 2) :=
          sum_le_sum fun a ha => partial_fd_le (hβ' a (mem_range.mp ha)) (L - a - 1)
      _ = ∑ a ∈ range L, bsum (betaT M n N u0 a) +
            (∑ a ∈ range L, Q ^ (L - 1 - a + 1)) / (1 - Q) ^ 2 := by
          rw [sum_add_distrib, sum_div]
          congr 1
          refine sum_congr rfl fun a _ => ?_
          rw [show L - a - 1 = L - 1 - a by omega]
      _ = ∑ a ∈ range L, bsum (betaT M n N u0 a) + (∑ a ∈ range L, Q ^ (a + 1)) / (1 - Q) ^ 2 := by
          rw [sum_range_reflect (fun a => Q ^ (a + 1)) L]
      _ ≤ _ := by
          gcongr
          exact sum_pow_succ_le (by norm_num) (by norm_num) L
  have hc : Q / (1 - Q) / (1 - Q) ^ 2 = cplus := by unfold cplus; rw [hQ]; ring
  rw [hc] at hA hB
  linarith

/-! ### Bridge to the exact split (`RBUpperSplit`) -/

section Bridge
open Smale7.ErrorControl.RBUpper

/-- Zonal height of local ring `i`: `z_i = 1 - u_i/n`. -/
noncomputable def zT (M n u0 : ℝ) (i : ℕ) : ℝ := 1 - uT M u0 i / n

lemma zeta_zT {i : ℕ} (hn : 0 < n) (hu : 0 < uT M u0 i) (hv : 0 < vT M n u0 i) :
    zeta (zT M n u0 i) = √(uT M u0 i / vT M n u0 i) := by
  unfold zeta zT
  congr 1
  have : 1 + (1 - uT M u0 i / n) = vT M n u0 i / n := by unfold vT; field_simp; ring
  rw [this, sub_sub_cancel]
  field_simp

/-- `ρ_ab = (ζ_a/ζ_b)^{lcm(M,M)} = e^{-X_ab}` for equal populations `M`. -/
theorem ringRho_eq_exp {a b : ℕ} (hn : 0 < n) (hua : 0 < uT M u0 a) (hva : 0 < vT M n u0 a)
    (hub : 0 < uT M u0 b) (hvb : 0 < vT M n u0 b) {Mn : ℕ} (hMn : (Mn : ℝ) = M) :
    ringRho (zT M n u0 a) (zT M n u0 b) Mn Mn = exp (-XT M n u0 a b) := by
  unfold ringRho
  rw [Nat.lcm_self, zeta_zT hn hua hva, zeta_zT hn hub hvb]
  have hpa : 0 < √(uT M u0 a / vT M n u0 a) := Real.sqrt_pos.mpr (div_pos hua hva)
  have hpb : 0 < √(uT M u0 b / vT M n u0 b) := Real.sqrt_pos.mpr (div_pos hub hvb)
  have hq : 0 < √(uT M u0 a / vT M n u0 a) / √(uT M u0 b / vT M n u0 b) := div_pos hpa hpb
  rw [← Real.exp_log hq, ← Real.exp_nat_mul, Real.log_div hpa.ne' hpb.ne',
    Real.log_sqrt (div_pos hua hva).le, Real.log_sqrt (div_pos hub hvb).le,
    Real.log_div hua.ne' hva.ne', Real.log_div hub.ne' hvb.ne', hMn]
  congr 1
  unfold XT; ring

lemma neg_one_pow_add_eq_sub {a b : ℕ} (hab : a ≤ b) : ((-1 : ℝ)) ^ (a + b) = (-1) ^ (b - a) := by
  obtain ⟨k, rfl⟩ : ∃ k, b = a + k := ⟨b - a, by omega⟩
  have e2 : a + (a + k) = 2 * a + k := by ring
  rw [Nat.add_sub_cancel_left, e2, pow_add, pow_mul]
  simp

/-- **Pair term of `E_mult` in a terrace.** For local rings `a < b` of a terrace at global indices
`k₀ + a`, `k₀ + b`, population `Mn = M`, parity stagger `α_k = (k mod 2)/(2M)`:
`-½ gcd(M,M) log(1 - 2ρ cos χ + ρ²) = M F_{(-1)^{b-a}}(X_ab)`. -/
theorem multEnergy_pair_eq {a b : ℕ} (hab : a < b) (hn : 0 < n) (hua : 0 < uT M u0 a)
    (hva : 0 < vT M n u0 a) (hub : 0 < uT M u0 b) (hvb : 0 < vT M n u0 b) {Mn : ℕ} (hMn0 : 0 < Mn)
    (hMn : (Mn : ℝ) = M) (k₀ : ℕ) :
    -(1 / 2) * (Nat.gcd Mn Mn : ℝ) *
        Real.log (1 - 2 * ringRho (zT M n u0 a) (zT M n u0 b) Mn Mn *
          Real.cos (ringChi Mn Mn ((((k₀ + a) % 2 : ℕ) : ℝ) / (2 * Mn))
            ((((k₀ + b) % 2 : ℕ) : ℝ) / (2 * Mn))) +
          ringRho (zT M n u0 a) (zT M n u0 b) Mn Mn ^ 2) =
      M * Fs ((-1) ^ (b - a)) (XT M n u0 a b) := by
  rw [cos_ringChi_stagger hMn0, ringRho_eq_exp hn hua hva hub hvb hMn, Nat.gcd_self, hMn]
  have hpar : ((-1 : ℝ)) ^ (k₀ + a + (k₀ + b)) = (-1) ^ (b - a) := by
    rw [show k₀ + a + (k₀ + b) = 2 * k₀ + (a + b) by ring, pow_add, pow_mul,
      neg_one_pow_add_eq_sub hab.le]
    simp
  rw [hpar]
  have hX0 : 0 < XT M n u0 a b := by
    have hM : 0 < M := by rw [← hMn]; exact_mod_cast hMn0
    have := (XT_sandwich (n := n) (u0 := u0) hM hab hua hvb).1
    have hd : (0 : ℝ) < (b : ℝ) - a := by
      have : (a : ℝ) < b := by exact_mod_cast hab
      linarith
    have : 0 < ((b : ℝ) - a) * M ^ 2 * (1 / uT M u0 b + 1 / vT M n u0 a) := by positivity
    linarith
  have hρ0 : 0 ≤ exp (-XT M n u0 a b) := (exp_pos _).le
  have hρ1 : exp (-XT M n u0 a b) < 1 := Real.exp_lt_one_iff.mpr (by linarith)
  have hs : ((-1 : ℝ) ^ (b - a)) ^ 2 = 1 := by rw [← pow_mul, mul_comm, pow_mul]; simp
  have := half_log_pair_sign hρ0 hρ1 hs
  unfold Fs
  rw [show -(1 / 2) * M * Real.log (1 - 2 * exp (-XT M n u0 a b) * (-1) ^ (b - a) +
      exp (-XT M n u0 a b) ^ 2) = -M * ((1 / 2) * Real.log (1 - 2 * exp (-XT M n u0 a b) *
      (-1) ^ (b - a) + exp (-XT M n u0 a b) ^ 2)) by ring, this]
  ring

/-- `β_i = M²/(πN(1 - z_i²))` with `z_i = 1 - u_i/n` (the `betaR` form of `RBLedger`). -/
lemma betaT_eq {i : ℕ} (hn : 0 < n) (hu : 0 < uT M u0 i) (hv : 0 < vT M n u0 i) :
    betaT M n N u0 i = M ^ 2 / (π * N * (1 - zT M n u0 i ^ 2)) := by
  have e : 1 - zT M n u0 i ^ 2 = uT M u0 i * vT M n u0 i / n ^ 2 := by
    unfold zT vT; field_simp; ring
  rw [betaT, e]
  field_simp

end Bridge

/-- `γ ≥ 2` under `TerraceHyp`. -/
lemma two_le_gam {L : ℕ} (h : TerraceHyp M n N u0 L) : 2 ≤ gam M n := by
  have hg := gam_pos h
  have hπ := pi_gt_three
  unfold betaMinus at hg; nlinarith

/-- **Uniform constant.** Under `TerraceHyp` and `n ≥ 1`: `C₃ ≤ 1500` (crude; for `N ≥ 10⁴` the
paper value is `C₃ ≤ 19`, see the notes). -/
theorem C3_le {L : ℕ} (h : TerraceHyp M n N u0 L) (hn1 : 1 ≤ n) : C3 M n N ≤ 1500 := by
  have hg := two_le_gam h
  set r := exp (-gam M n) with hr
  have hr0 : 0 < r := exp_pos _
  have hr5 : r ≤ 1 / 5 := by
    have h2 := quadratic_le_exp_of_nonneg (by linarith : (0 : ℝ) ≤ gam M n)
    have h5 : (5 : ℝ) ≤ exp (gam M n) := by nlinarith
    rw [hr, exp_neg]
    rw [inv_le_comm₀ (exp_pos _) (by norm_num)]; norm_num; linarith
  have hπ := pi_lt_d2
  have hπ0 := pi_pos
  have hN : N = n + 1 := h.hN
  have hNn : N / n ≤ 2 := by rw [div_le_iff₀ h.hn, hN]; linarith
  have hc1 : c1 n N ≤ 2 * 3.15 * (1354 / 1000) * 2 := by
    unfold c1 betaPlus
    rw [mul_div_assoc]
    have : 2 * π * (1354 / 1000) ≤ 2 * 3.15 * (1354 / 1000) := by nlinarith
    have hN0 : 0 ≤ N / n := div_nonneg (by rw [hN]; linarith) h.hn.le
    nlinarith
  have hc1' : 0 ≤ c1 n N := by
    unfold c1 betaPlus; rw [hN]; have := h.hn; positivity
  have hMn : M / n ≤ 1 / 4 := by rw [div_le_iff₀ h.hn]; linarith [h.hMn]
  have hMn0 : 0 ≤ M / n := div_nonneg h.hM.le h.hn.le
  have hnum : 4 * c1 n N ^ 2 + 2 * π * betaPlus * M / n ≤ 1170 := by
    have e : 2 * π * betaPlus * M / n = 2 * π * betaPlus * (M / n) := by ring
    rw [e]; unfold betaPlus
    have h1 : c1 n N ^ 2 ≤ (2 * 3.15 * (1354 / 1000) * 2) ^ 2 := by gcongr
    have h2 : π * (M / n) ≤ 3.15 * (1 / 4) := mul_le_mul hπ.le hMn hMn0 (by norm_num)
    nlinarith
  have hnum0 : 0 ≤ 4 * c1 n N ^ 2 + 2 * π * betaPlus * M / n := by
    unfold betaPlus; have := h.hM; have := h.hn; positivity
  have hK : Kc M n N ≤ 1170 * (5 / 4) := by
    unfold Kc; rw [← hr, div_le_iff₀ (by linarith)]; nlinarith
  have hfrac : r / (1 - 4 * r) ≤ 1 := by rw [div_le_one (by linarith)]; linarith
  have hK0 : 0 ≤ Kc M n N := by unfold Kc; rw [← hr]; exact div_nonneg hnum0 (by linarith)
  unfold C3; rw [← hr, mul_div_assoc]
  calc Kc M n N * (r / (1 - 4 * r)) ≤ Kc M n N * 1 := mul_le_mul_of_nonneg_left hfrac hK0
    _ ≤ 1500 := by linarith
/- Axiom check (run 2026-12-07; `#print axioms` on `terrace_upper`, `C3_le`, `uniform_model`,
`abs_tailU_le`, `multEnergy_pair_eq`, `betaT_eq`): `[propext, Classical.choice, Quot.sound]`. -/

end RouteB.Terrace
