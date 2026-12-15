import Mathlib
import HullGeometry.RouteARate

/-!
# Route B, node U5: the strain bound for the lattice function `ψ`

Blueprint: `tasks/active/RB-U-blueprint.md`, §1 and U5; notes: `tasks/active/RB-U35-notes.md`;
numerics: `Python/rb_u35_check.py`.

Lattice functions (K. (32)), with `x_d(β) = (-1)^d e^{-2πdβ}`:

* `b(β) = -Σ_{d≥1} log(1 - x_d(β))` (`bsum`, a `tsum` over `d = j + 1`);
* `ψ(β) = πβ/12 - ¼ log(πβ) + b(β)` (`psi`);
* `Φ = ψ - C_BHS/2` (`Phi`), with `C_BHS = RouteA.CBHS`;
* `β₀ = √3/2` (`beta0`), `β₋ = 0.487` (`betaMinus`; `|σ| ≤ 1/4` gives `β ≥ (9/16)β₀ ≥ 0.4871`).

Main results:

1. `hasDerivAt_psi`, `hasDerivAt_dpsi`: `ψ' = dpsi`, `ψ'' = d2psi` on `β > 1/3`, with
   `d2psi β = 1/(4β²) + Σ_d (2πd)² x_d/(1 - x_d)²` (termwise differentiation).
2. **U5(a)** `d2psi_le`, `neg_three_le_d2psi`, `abs_d2psi_le`: `-3 ≤ ψ'' ≤ 2`, hence `|ψ''| ≤ 7/2`,
   on `β ≥ 0.486` (so on the strained range `[0.487, 1.354]`). Numerically `-0.33 ≤ ψ'' ≤ 0.18`.
3. **U5(b′)** `abs_dpsi_beta0_le`: `|ψ'(β₀)| ≤ 1/10`. The exact value `ψ'(β₀) = 0`
   (from `E₂(e^{iπ/3}) = 2√3/π`) is a paper statement only.
4. `psi_taylor`: `ψ(β) ≤ ψ(β₀) + ψ'(β₀)(β - β₀) + (β - β₀)²` for `β > 0.486`
   (one-sided Taylor bound from `ψ'' ≤ 2`).
5. `strain_bound`: under the named hypothesis `H_CS : ψ(β₀) = C_BHS/2` (U3(c), Chowla–Selberg;
   passed as an argument, **not** an axiom),
   `m Φ(β) ≤ m ψ'(β₀)(β - β₀) + m (β - β₀)²` for `m ≥ 0`, `β ≥ β₋`.
6. `sum_psi_split` (U3(d)): `Σ_k m_k ψ(β_k) = (C_BHS/2) Σ_k m_k + Σ_k m_k Φ(β_k)` (pure algebra;
   no hypothesis).

The coefficient `1` of `(β - β₀)²` replaces the blueprint's `1.75` (which came from `|ψ''| ≤ 3.5`);
only the upper bound on `ψ''` is used.
-/

open Real Set

namespace RouteB.Strain

/-- `q(β) = e^{-2πβ}`. -/
noncomputable def qb (β : ℝ) : ℝ := exp (-(2 * π * β))
/-- `x_d(β) = (-1)^d e^{-2πdβ} = (-q(β))^d`. -/
noncomputable def xd (d : ℕ) (β : ℝ) : ℝ := (-qb β) ^ d
/-- `f_d(β) = -log(1 - x_d(β))`, the in-terrace pair term at distance `d` per unit population. -/
noncomputable def fd (d : ℕ) (β : ℝ) : ℝ := -log (1 - xd d β)
/-- `f_d'(β) = -2πd x_d/(1 - x_d)` (`hasDerivAt_fd`). -/
noncomputable def fd1 (d : ℕ) (β : ℝ) : ℝ := -(2 * π * d) * xd d β / (1 - xd d β)
/-- `f_d''(β) = (2πd)² x_d/(1 - x_d)²` (`hasDerivAt_fd1`). -/
noncomputable def fd2 (d : ℕ) (β : ℝ) : ℝ := (2 * π * d) ^ 2 * xd d β / (1 - xd d β) ^ 2

lemma qb_pos (β : ℝ) : 0 < qb β := exp_pos _

lemma hasDerivAt_qb (β : ℝ) : HasDerivAt qb (-(2 * π) * qb β) β := by
  have := ((hasDerivAt_id β).const_mul (2 * π)).neg.exp
  refine this.congr_deriv ?_
  simp [qb]; ring

lemma hasDerivAt_xd (d : ℕ) (β : ℝ) : HasDerivAt (xd d) (-(2 * π * d) * xd d β) β := by
  have := ((hasDerivAt_qb β).neg).pow d
  refine this.congr_deriv ?_
  rcases d with _ | d
  · simp
  · simp only [xd, Pi.neg_apply, Nat.add_sub_cancel]; push_cast; rw [pow_succ]; ring

lemma abs_xd (d : ℕ) (β : ℝ) : |xd d β| = qb β ^ d := by
  simp [xd, abs_pow, abs_of_pos (qb_pos β)]

lemma qb_lt_one {β : ℝ} (hβ : 0 < β) : qb β < 1 := by
  unfold qb; rw [Real.exp_lt_one_iff]; have := pi_pos; nlinarith

lemma abs_xd_lt_one {d : ℕ} (hd : d ≠ 0) {β : ℝ} (hβ : 0 < β) : |xd d β| < 1 := by
  rw [abs_xd]; exact pow_lt_one₀ (qb_pos β).le (qb_lt_one hβ) hd

lemma one_sub_xd_pos {d : ℕ} (hd : d ≠ 0) {β : ℝ} (hβ : 0 < β) : 0 < 1 - xd d β := by
  have := abs_xd_lt_one hd hβ; have := le_abs_self (xd d β); linarith

lemma hasDerivAt_fd {d : ℕ} (hd : d ≠ 0) {β : ℝ} (hβ : 0 < β) :
    HasDerivAt (fd d) (fd1 d β) β := by
  have h1 := ((hasDerivAt_xd d β).const_sub 1).log (one_sub_xd_pos hd hβ).ne'
  have := h1.neg
  refine this.congr_deriv ?_
  simp [fd1]; ring

lemma hasDerivAt_fd1 {d : ℕ} (hd : d ≠ 0) {β : ℝ} (hβ : 0 < β) :
    HasDerivAt (fd1 d) (fd2 d β) β := by
  have hne := (one_sub_xd_pos hd hβ).ne'
  have h1 := (((hasDerivAt_xd d β).const_mul (-(2 * π * d)))).div
    ((hasDerivAt_xd d β).const_sub 1) hne
  refine h1.congr_deriv ?_
  simp only [fd2]
  field_simp
  ring

lemma qb_le_of_le {β β' : ℝ} (h : β' ≤ β) : qb β ≤ qb β' := by
  unfold qb; apply exp_le_exp.mpr; have := pi_pos; nlinarith

lemma abs_log_one_sub_le {x : ℝ} (hx : |x| < 1) : |log (1 - x)| ≤ |x| / (1 - |x|) := by
  have := Real.abs_log_sub_add_sum_range_le hx 0
  simpa using this

/-- Common bounds: `|x_d| ≤ Q^d ≤ Q` once `qb β ≤ Q ≤ 1`, `d ≥ 1`. -/
lemma xd_bounds {d : ℕ} (hd : d ≠ 0) {β Q : ℝ} (hQ : qb β ≤ Q) (hQ1 : Q ≤ 1) :
    |xd d β| ≤ Q ^ d ∧ Q ^ d ≤ Q := by
  refine ⟨?_, ?_⟩
  · rw [abs_xd]; exact pow_le_pow_left₀ (qb_pos β).le hQ d
  · have hQ0 : 0 ≤ Q := (qb_pos β).le.trans hQ
    calc Q ^ d ≤ Q ^ 1 := pow_le_pow_of_le_one hQ0 hQ1 (Nat.one_le_iff_ne_zero.mpr hd)
      _ = Q := pow_one Q

lemma abs_fd_le {d : ℕ} (hd : d ≠ 0) {β Q : ℝ} (hβ : 0 < β) (hQ : qb β ≤ Q) (hQ1 : Q < 1) :
    |fd d β| ≤ Q ^ d / (1 - Q) := by
  obtain ⟨h1, h2⟩ := xd_bounds hd hQ hQ1.le
  have hx := abs_xd_lt_one hd hβ
  rw [fd, abs_neg]
  calc |log (1 - xd d β)| ≤ |xd d β| / (1 - |xd d β|) := abs_log_one_sub_le hx
    _ ≤ Q ^ d / (1 - Q) := by
      apply div_le_div₀ (pow_nonneg ((qb_pos β).le.trans hQ) d) h1 (by linarith) (by linarith)

lemma abs_fd1_le {d : ℕ} (hd : d ≠ 0) {β Q : ℝ} (hβ : 0 < β) (hQ : qb β ≤ Q) (hQ1 : Q < 1) :
    |fd1 d β| ≤ 2 * π * d * Q ^ d / (1 - Q) := by
  obtain ⟨h1, h2⟩ := xd_bounds hd hQ hQ1.le
  have hpos := one_sub_xd_pos hd hβ
  have hle : 1 - Q ≤ 1 - xd d β := by have := le_abs_self (xd d β); linarith
  have hc : 0 ≤ 2 * π * d := by positivity
  rw [fd1, abs_div, abs_mul, abs_neg, abs_of_nonneg hc, abs_of_pos hpos, mul_div_assoc,
    mul_div_assoc]
  apply mul_le_mul_of_nonneg_left _ hc
  exact div_le_div₀ (pow_nonneg ((qb_pos β).le.trans hQ) d) h1 (by linarith) hle

lemma abs_fd2_le {d : ℕ} (hd : d ≠ 0) {β Q : ℝ} (hβ : 0 < β) (hQ : qb β ≤ Q) (hQ1 : Q < 1) :
    |fd2 d β| ≤ (2 * π * d) ^ 2 * Q ^ d / (1 - Q) ^ 2 := by
  obtain ⟨h1, h2⟩ := xd_bounds hd hQ hQ1.le
  have hpos := one_sub_xd_pos hd hβ
  have hle : 1 - Q ≤ 1 - xd d β := by have := le_abs_self (xd d β); linarith
  have hc : 0 ≤ (2 * π * d) ^ 2 := by positivity
  rw [fd2, abs_div, abs_mul, abs_of_nonneg hc, abs_of_pos (pow_pos hpos 2), mul_div_assoc,
    mul_div_assoc]
  apply mul_le_mul_of_nonneg_left _ hc
  exact div_le_div₀ (pow_nonneg ((qb_pos β).le.trans hQ) d) h1 (by nlinarith) (pow_le_pow_left₀ (by linarith) hle 2)

lemma summable_shift_pow_geom (k : ℕ) {Q : ℝ} (h0 : 0 ≤ Q) (h1 : Q < 1) :
    Summable (fun j : ℕ => ((j + 1 : ℕ) : ℝ) ^ k * Q ^ (j + 1)) := by
  have := summable_pow_mul_geometric_of_norm_lt_one (R := ℝ) k
    (by rwa [Real.norm_eq_abs, abs_of_nonneg h0])
  exact (summable_nat_add_iff 1).mpr this

/-- `R₃ = qb (1/3) = e^{-2π/3}`: the ratio used for the derivative bounds on `β > 1/3`. -/
noncomputable def R3 : ℝ := qb (1 / 3)

lemma R3_pos : 0 < R3 := qb_pos _
lemma R3_lt_one : R3 < 1 := qb_lt_one (by norm_num)

lemma summable_fd {β : ℝ} (hβ : 0 < β) : Summable (fun j : ℕ => fd (j + 1) β) := by
  have hQ1 := qb_lt_one hβ
  refine Summable.of_norm_bounded (g := fun j : ℕ => qb β ^ (j + 1) / (1 - qb β)) ?_ ?_
  · have := (summable_shift_pow_geom 0 (qb_pos β).le hQ1).div_const (1 - qb β)
    simpa using this
  · intro j; rw [Real.norm_eq_abs]
    exact abs_fd_le (Nat.succ_ne_zero j) hβ le_rfl hQ1

lemma summable_fd1 {β : ℝ} (hβ : 0 < β) : Summable (fun j : ℕ => fd1 (j + 1) β) := by
  have hQ1 := qb_lt_one hβ
  refine Summable.of_norm_bounded
    (g := fun j : ℕ => 2 * π / (1 - qb β) * (((j + 1 : ℕ) : ℝ) ^ 1 * qb β ^ (j + 1))) ?_ ?_
  · exact (summable_shift_pow_geom 1 (qb_pos β).le hQ1).mul_left _
  · intro j; rw [Real.norm_eq_abs]
    refine (abs_fd1_le (Nat.succ_ne_zero j) hβ le_rfl hQ1).trans (le_of_eq ?_)
    rw [pow_one]; field_simp

lemma summable_fd2 {β : ℝ} (hβ : 0 < β) : Summable (fun j : ℕ => fd2 (j + 1) β) := by
  have hQ1 := qb_lt_one hβ
  refine Summable.of_norm_bounded
    (g := fun j : ℕ => (2 * π) ^ 2 / (1 - qb β) ^ 2 * (((j + 1 : ℕ) : ℝ) ^ 2 * qb β ^ (j + 1))) ?_ ?_
  · exact (summable_shift_pow_geom 2 (qb_pos β).le hQ1).mul_left _
  · intro j; rw [Real.norm_eq_abs]
    refine (abs_fd2_le (Nat.succ_ne_zero j) hβ le_rfl hQ1).trans (le_of_eq ?_)
    field_simp

lemma hasDerivAt_tsum_fd {β : ℝ} (hβ : 1 / 3 < β) :
    HasDerivAt (fun y => ∑' j : ℕ, fd (j + 1) y) (∑' j : ℕ, fd1 (j + 1) β) β := by
  have hR := R3_lt_one
  refine hasDerivAt_tsum_of_isPreconnected
    (u := fun j : ℕ => 2 * π / (1 - R3) * (((j + 1 : ℕ) : ℝ) ^ 1 * R3 ^ (j + 1)))
    ((summable_shift_pow_geom 1 R3_pos.le hR).mul_left _) isOpen_Ioi isPreconnected_Ioi
    (fun j y hy => hasDerivAt_fd (Nat.succ_ne_zero j) (lt_trans (by norm_num) hy))
    (fun j y hy => ?_) (mem_Ioi.mpr hβ) (summable_fd (lt_trans (by norm_num) hβ)) (mem_Ioi.mpr hβ)
  rw [Real.norm_eq_abs]
  refine (abs_fd1_le (Nat.succ_ne_zero j) (lt_trans (by norm_num) hy)
    (show qb y ≤ R3 from qb_le_of_le (le_of_lt hy)) hR).trans (le_of_eq ?_)
  rw [pow_one]; field_simp

lemma hasDerivAt_tsum_fd1 {β : ℝ} (hβ : 1 / 3 < β) :
    HasDerivAt (fun y => ∑' j : ℕ, fd1 (j + 1) y) (∑' j : ℕ, fd2 (j + 1) β) β := by
  have hR := R3_lt_one
  refine hasDerivAt_tsum_of_isPreconnected
    (u := fun j : ℕ => (2 * π) ^ 2 / (1 - R3) ^ 2 * (((j + 1 : ℕ) : ℝ) ^ 2 * R3 ^ (j + 1)))
    ((summable_shift_pow_geom 2 R3_pos.le hR).mul_left _) isOpen_Ioi isPreconnected_Ioi
    (fun j y hy => hasDerivAt_fd1 (Nat.succ_ne_zero j) (lt_trans (by norm_num) hy))
    (fun j y hy => ?_) (mem_Ioi.mpr hβ) (summable_fd1 (lt_trans (by norm_num) hβ)) (mem_Ioi.mpr hβ)
  rw [Real.norm_eq_abs]
  refine (abs_fd2_le (Nat.succ_ne_zero j) (lt_trans (by norm_num) hy)
    (show qb y ≤ R3 from qb_le_of_le (le_of_lt hy)) hR).trans (le_of_eq ?_)
  field_simp

/-- `b(β) = -Σ_{d≥1} log(1 - (-1)^d e^{-2πdβ})`. -/
noncomputable def bsum (β : ℝ) : ℝ := ∑' j : ℕ, fd (j + 1) β
/-- `ψ(β) = πβ/12 - ¼ log(πβ) + b(β)` (K. (32)). -/
noncomputable def psi (β : ℝ) : ℝ := π * β / 12 - log (π * β) / 4 + bsum β
/-- `ψ'(β)` as an explicit series (`hasDerivAt_psi`). -/
noncomputable def dpsi (β : ℝ) : ℝ := π / 12 - 1 / (4 * β) + ∑' j : ℕ, fd1 (j + 1) β
/-- `ψ''(β) = 1/(4β²) + Σ_d (2πd)² x_d/(1 - x_d)²` (`hasDerivAt_dpsi`). -/
noncomputable def d2psi (β : ℝ) : ℝ := 1 / (4 * β ^ 2) + ∑' j : ℕ, fd2 (j + 1) β

/-- `ψ' = dpsi` on `β > 1/3` (termwise differentiation, `hasDerivAt_tsum_of_isPreconnected`). -/
theorem hasDerivAt_psi {β : ℝ} (hβ : 1 / 3 < β) : HasDerivAt psi (dpsi β) β := by
  have hβ0 : 0 < β := lt_trans (by norm_num) hβ
  have hl : HasDerivAt (fun y => log (π * y)) (1 / β) β := by
    have := ((hasDerivAt_id β).const_mul π).log (by positivity)
    refine this.congr_deriv ?_
    simp only [id]; field_simp
  have := ((((hasDerivAt_id β).const_mul π).div_const 12).sub (hl.div_const 4)).add
    (hasDerivAt_tsum_fd hβ)
  refine this.congr_deriv ?_
  simp [dpsi]; ring

/-- `ψ'' = d2psi` on `β > 1/3`. -/
theorem hasDerivAt_dpsi {β : ℝ} (hβ : 1 / 3 < β) : HasDerivAt dpsi (d2psi β) β := by
  have hβ0 : 0 < β := lt_trans (by norm_num) hβ
  have hi : HasDerivAt (fun y => 1 / (4 * y)) (-(1 / (4 * β ^ 2))) β := by
    have := ((hasDerivAt_id β).const_mul 4).inv (by positivity)
    simp only [one_div]
    refine this.congr_deriv ?_
    simp only [id]; field_simp
  have := ((hasDerivAt_const β (π / 12)).sub hi).add (hasDerivAt_tsum_fd1 hβ)
  refine this.congr_deriv ?_
  simp [d2psi]

lemma exp_three_ge : (20 : ℝ) ≤ exp 3 := by
  have h : exp 1 ^ 3 = exp 3 := by rw [← Real.exp_nat_mul]; norm_num
  have := Real.exp_one_gt_d9
  rw [← h]; nlinarith [sq_nonneg (exp 1)]


lemma qb_le_of_three_le {β : ℝ} {c : ℝ} (h : c ≤ 2 * π * β) : qb β ≤ exp (-c) := by
  unfold qb; exact exp_le_exp.mpr (by linarith)

lemma qb_le_twentieth {β : ℝ} (hβ : 243 / 500 ≤ β) : qb β ≤ 1 / 20 := by
  have hπ := Real.pi_gt_d2
  have h1 : qb β ≤ exp (-3) := qb_le_of_three_le (by nlinarith)
  have h2 : exp (-3) ≤ 1 / 20 := by
    rw [Real.exp_neg, inv_eq_one_div]
    exact one_div_le_one_div_of_le (by norm_num) exp_three_ge
  linarith

lemma sq_add_two_le (j : ℕ) : ((j : ℝ) + 2) ^ 2 ≤ 4 * 4 ^ j := by
  induction j with
  | zero => norm_num
  | succ k ih =>
    have h4 : (4 : ℝ) ^ (k + 1) = 4 ^ k * 4 := pow_succ 4 k
    have hk : (0 : ℝ) ≤ k := Nat.cast_nonneg k
    have : ((k : ℝ) + 1 + 2) ^ 2 ≤ 4 * ((k : ℝ) + 2) ^ 2 := by nlinarith
    push_cast; rw [h4]; linarith


/-- Tail of the second-derivative series, `d ≥ 2`. -/
lemma abs_tsum_fd2_tail_le {β : ℝ} (hβ : 243 / 500 ≤ β) :
    |∑' j : ℕ, fd2 (j + 2) β| ≤ (2 * π) ^ 2 * (4 * (1 / 20) ^ 2) / ((1 - 1 / 20) ^ 2 * (1 - 4 * (1 / 20))) := by
  have hβ0 : 0 < β := lt_of_lt_of_le (by norm_num) hβ
  have hQ := qb_le_twentieth hβ
  set Q : ℝ := 1 / 20
  have hg : HasSum (fun j : ℕ => (2 * π) ^ 2 * (4 * Q ^ 2) / (1 - Q) ^ 2 * (4 * Q) ^ j)
      ((2 * π) ^ 2 * (4 * Q ^ 2) / (1 - Q) ^ 2 * (1 - 4 * Q)⁻¹) :=
    (hasSum_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left _
  have := tsum_of_norm_bounded hg (f := fun j : ℕ => fd2 (j + 2) β) (fun j => by
    rw [Real.norm_eq_abs]
    refine (abs_fd2_le (by omega : j + 2 ≠ 0) hβ0 hQ (by norm_num)).trans ?_
    have hj := sq_add_two_le j
    have hc : ((j + 2 : ℕ) : ℝ) = (j : ℝ) + 2 := by push_cast; ring
    rw [hc]
    calc (2 * π * ((j : ℝ) + 2)) ^ 2 * Q ^ (j + 2) / (1 - Q) ^ 2
        = ((2 * π) ^ 2 * Q ^ (j + 2)) * ((j : ℝ) + 2) ^ 2 / (1 - Q) ^ 2 := by ring
      _ ≤ ((2 * π) ^ 2 * Q ^ (j + 2)) * (4 * 4 ^ j) / (1 - Q) ^ 2 := by gcongr
      _ = (2 * π) ^ 2 * (4 * Q ^ 2) / (1 - Q) ^ 2 * (4 * Q) ^ j := by ring_nf)
  rw [Real.norm_eq_abs] at this
  refine this.trans (le_of_eq ?_)
  field_simp

lemma tsum_fd2_split {β : ℝ} (hβ : 0 < β) :
    ∑' j : ℕ, fd2 (j + 1) β = fd2 1 β + ∑' j : ℕ, fd2 (j + 2) β := by
  rw [(summable_fd2 hβ).tsum_eq_zero_add]

lemma fd2_one_bounds (β : ℝ) :
    -((2 * π) ^ 2 * qb β) ≤ fd2 1 β ∧ fd2 1 β ≤ 0 := by
  have hq := qb_pos β
  have hx : xd 1 β = -qb β := by simp [xd]
  simp only [fd2, hx, Nat.cast_one, mul_one, sub_neg_eq_add]
  have hc : 0 < (2 * π) ^ 2 := by positivity
  have hd : 1 ≤ (1 + qb β) ^ 2 := by nlinarith
  constructor
  · rw [le_div_iff₀ (by positivity)]
    nlinarith [mul_le_mul_of_nonneg_left hd (mul_nonneg hc.le hq.le)]
  · apply div_nonpos_of_nonpos_of_nonneg _ (by positivity)
    nlinarith

/-- **U5(a), upper half.** `ψ''(β) ≤ 2` for `β ≥ 0.486`. -/
theorem d2psi_le {β : ℝ} (hβ : 243 / 500 ≤ β) : d2psi β ≤ 2 := by
  have hβ0 : 0 < β := lt_of_lt_of_le (by norm_num) hβ
  have ht := abs_tsum_fd2_tail_le hβ
  have h1 := (fd2_one_bounds β).2
  have hπ := Real.pi_lt_d2
  have hπ0 := Real.pi_pos
  have hloc : 1 / (4 * β ^ 2) ≤ 1 / (4 * (243 / 500) ^ 2) :=
    one_div_le_one_div_of_le (by norm_num) (by nlinarith)
  have hR : (2 * π) ^ 2 * (4 * (1 / 20) ^ 2) / ((1 - 1 / 20) ^ 2 * (1 - 4 * (1 / 20)))
      ≤ (2 * 3.15) ^ 2 * (4 * (1 / 20) ^ 2) / ((1 - 1 / 20) ^ 2 * (1 - 4 * (1 / 20))) := by
    gcongr
  rw [d2psi, tsum_fd2_split hβ0]
  have hT := (le_abs_self (∑' j : ℕ, fd2 (j + 2) β)).trans (ht.trans hR)
  norm_num at hloc hT ⊢
  linarith


/-- Second-order Taylor upper bound from a one-sided bound `f'' ≤ C` on `(a, ∞)`. -/
theorem taylor_upper_of_deriv2_le {f f' f'' : ℝ → ℝ} {a C : ℝ}
    (hf : ∀ y, a < y → HasDerivAt f (f' y) y) (hf' : ∀ y, a < y → HasDerivAt f' (f'' y) y)
    (hC : ∀ y, a < y → f'' y ≤ C) {x₀ x : ℝ} (hx₀ : a < x₀) (hx : a < x) :
    f x ≤ f x₀ + f' x₀ * (x - x₀) + C / 2 * (x - x₀) ^ 2 := by
  set h : ℝ → ℝ := fun y => f y - f x₀ - f' x₀ * (y - x₀) - C / 2 * (y - x₀) ^ 2 with hh
  set h' : ℝ → ℝ := fun y => f' y - f' x₀ - C * (y - x₀) with hh'
  have hd : ∀ y, a < y → HasDerivAt h (h' y) y := by
    intro y hy
    have := ((((hf y hy).sub_const (f x₀)).sub (((hasDerivAt_id y).sub_const x₀).const_mul (f' x₀))).sub
      ((((hasDerivAt_id y).sub_const x₀).pow 2).const_mul (C / 2)))
    refine this.congr_deriv ?_
    simp; ring
  have hd' : ∀ y, a < y → HasDerivAt h' (f'' y - C) y := by
    intro y hy
    have := ((hf' y hy).sub_const (f' x₀)).sub (((hasDerivAt_id y).sub_const x₀).const_mul C)
    refine this.congr_deriv ?_
    simp
  -- h' is antitone on (a, ∞)
  have hanti : AntitoneOn h' (Ioi a) := by
    apply antitoneOn_of_hasDerivWithinAt_nonpos (convex_Ioi a)
    · intro y hy; exact (hd' y hy).continuousAt.continuousWithinAt
    · intro y hy; rw [interior_Ioi] at hy ⊢; exact (hd' y hy).hasDerivWithinAt
    · intro y hy; rw [interior_Ioi] at hy; linarith [hC y hy]
  have h'0 : h' x₀ = 0 := by simp [hh']
  have h0 : h x₀ = 0 := by simp [hh]
  have key : h x ≤ 0 := by
    rcases le_total x₀ x with hle | hle
    · have hA : AntitoneOn h (Icc x₀ x) := by
        apply antitoneOn_of_hasDerivWithinAt_nonpos (convex_Icc x₀ x)
        · intro y hy; exact (hd y (by linarith [hy.1])).continuousAt.continuousWithinAt
        · intro y hy; rw [interior_Icc] at hy
          exact (hd y (by linarith [hy.1])).hasDerivWithinAt
        · intro y hy; rw [interior_Icc] at hy
          have := hanti (show x₀ ∈ Ioi a from hx₀) (show y ∈ Ioi a by simp; linarith [hy.1]) hy.1.le
          linarith
      have := hA ⟨le_refl x₀, hle⟩ ⟨hle, le_refl x⟩ hle
      linarith
    · have hM : MonotoneOn h (Icc x x₀) := by
        apply monotoneOn_of_hasDerivWithinAt_nonneg (convex_Icc x x₀)
        · intro y hy; exact (hd y (by linarith [hy.1])).continuousAt.continuousWithinAt
        · intro y hy; rw [interior_Icc] at hy
          exact (hd y (by linarith [hy.1])).hasDerivWithinAt
        · intro y hy; rw [interior_Icc] at hy
          have := hanti (show y ∈ Ioi a by simp; linarith [hy.1]) (show x₀ ∈ Ioi a from hx₀) hy.2.le
          linarith
      have := hM ⟨le_refl x, hle⟩ ⟨hle, le_refl x₀⟩ hle
      linarith
  simp only [hh] at key
  linarith

/-- `β₀ = √3/2`: the aspect of the unit-density triangular lattice. -/
noncomputable def beta0 : ℝ := √3 / 2

lemma sqrt3_bounds : (1.732 : ℝ) < √3 ∧ √3 < 1.7321 := by
  constructor
  · rw [Real.lt_sqrt (by norm_num)]; norm_num
  · rw [Real.sqrt_lt' (by norm_num)]; norm_num

lemma beta0_bounds : (0.866 : ℝ) < beta0 ∧ beta0 < 0.86605 := by
  obtain ⟨h1, h2⟩ := sqrt3_bounds
  unfold beta0; constructor <;> linarith


/-- `β₋ = 0.487`. -/
noncomputable def betaMinus : ℝ := 487 / 1000

/-- `Φ = ψ - C_BHS/2`. -/
noncomputable def Phi (β : ℝ) : ℝ := psi β - Smale7.ErrorControl.RouteA.CBHS / 2

/-- U3(c) as a named proposition: `ψ(β₀) = C_BHS/2` (Chowla–Selberg at `e^{iπ/3}`; classical,
not formalized; numerically `|ψ(β₀) - C_BHS/2| < 10⁻⁶⁰`). Used only as a hypothesis. -/
def HCS : Prop := psi beta0 = Smale7.ErrorControl.RouteA.CBHS / 2

/-- **U5, Taylor form.** `ψ(β) ≤ ψ(β₀) + ψ'(β₀)(β - β₀) + (β - β₀)²` for `β > 0.486`. -/
theorem psi_taylor {β : ℝ} (hβ : 243 / 500 < β) :
    psi β ≤ psi beta0 + dpsi beta0 * (β - beta0) + (β - beta0) ^ 2 := by
  have hb0 : (243 / 500 : ℝ) < beta0 := lt_trans (by norm_num) beta0_bounds.1
  have := taylor_upper_of_deriv2_le (f := psi) (f' := dpsi) (f'' := d2psi) (a := 243 / 500) (C := 2)
    (fun y hy => hasDerivAt_psi (lt_trans (by norm_num) hy))
    (fun y hy => hasDerivAt_dpsi (lt_trans (by norm_num) hy))
    (fun y hy => d2psi_le hy.le) hb0 hβ
  linarith

/-- **U5 strain bound** (route (b′)). Under `H_CS : ψ(β₀) = C_BHS/2`, for `m ≥ 0` and `β ≥ β₋`:
`m Φ(β) ≤ m ψ'(β₀)(β - β₀) + m (β - β₀)²`, with `|ψ'(β₀)| ≤ 1/10` (`abs_dpsi_beta0_le`). -/
theorem strain_bound (hCS : HCS) {β : ℝ} (hβ : betaMinus ≤ β) {m : ℝ} (hm : 0 ≤ m) :
    m * Phi β ≤ m * dpsi beta0 * (β - beta0) + m * (β - beta0) ^ 2 := by
  have hβ' : (243 / 500 : ℝ) < β := lt_of_lt_of_le (by norm_num [betaMinus]) hβ
  have h := psi_taylor hβ'
  have hP : Phi β ≤ dpsi beta0 * (β - beta0) + (β - beta0) ^ 2 := by
    unfold Phi; unfold HCS at hCS; linarith
  have := mul_le_mul_of_nonneg_left hP hm
  linarith

/-- **U3(d), ring-by-ring assembly.** `Σ_k m_k ψ(β_k) = (C_BHS/2) Σ_k m_k + Σ_k m_k Φ(β_k)`;
with `Σ_k m_k = N - 2` the first term is `½ C_BHS (N - 2)`. Pure algebra (`Φ := ψ - C_BHS/2`). -/
theorem sum_psi_split {ι : Type*} (s : Finset ι) (m β : ι → ℝ) :
    ∑ k ∈ s, m k * psi (β k) =
      Smale7.ErrorControl.RouteA.CBHS / 2 * ∑ k ∈ s, m k + ∑ k ∈ s, m k * Phi (β k) := by
  rw [Finset.mul_sum, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun k _ => ?_
  unfold Phi; ring

/- Axiom check (run 2026-12-07; `#print axioms` on `strain_bound`, `abs_d2psi_le`,
`abs_dpsi_beta0_le`, `sum_psi_split`, `hasDerivAt_dpsi`): `[propext, Classical.choice, Quot.sound]`. -/

end RouteB.Strain
