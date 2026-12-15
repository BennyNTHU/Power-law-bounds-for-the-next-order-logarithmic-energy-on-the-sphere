import Mathlib
import LowerBound.S3Statements

/-!
# N2 `S3Sph`: spherical vs chord angles of a hull triangle

Tree L3-lean, wave 1 (`tasks/E-in/S3-lean-blueprint.md` §2 N2, §3 S-B; notes `tasks/E-in/W1-sph-lean.md`).
Replaces Lemma 1.2 (Voronoi areas) of L-Eg. Discharges the interface statements of `S3Statements`:

* `excessNonneg_holds : ExcessNonnegStatement` — every triangle of `T` has spherical excess `≥ 0`.
  Polar triangle: with `P₁ = x₂ × x₃`, `P₂ = x₃ × x₁`, `P₃ = x₁ × x₂` (unnormalised), the spherical angle
  at `x₁` is `π − ∠(P₂, P₃)` (`sphAngle_eq_pi_sub`, valid for all unit vectors, degenerate ones included,
  since Mathlib's angle with a zero vector is `π/2`), and three vectors have pairwise angles summing to
  `≤ 2π` (`angle_le_angle_add_angle` with `−P₁`).
* `sphChordGood_holds : SphChordGoodStatement (3/50) (1/5)` — on a good triangle (`|ε_t| ≤ η₁`,
  `ρ₀ ≤ 1/100`) each vertex has `(3/50)ρ₀² ≤ A_t(v) − α_t(v) ≤ (1/5)ρ₀²`.
  Route: exact formulas `cos α = (b² + c² − a²)/(2bc)` and
  `cos A = ((b² + c² − a²)/2 − b²c²/4)/(‖u'‖‖w'‖)` with `‖u'‖²‖w'‖² = b²(1 − b²/4)c²(1 − c²/4)`
  (`b, c` the sides at the vertex, `a` the opposite side), then the box bounds
  `(3/40)ρ² ≤ cos α − cos A ≤ (3/20)ρ²`, `0 ≤ cos α ≤ 3/5` (`cos_gap`), converted into angle bounds by
  monotonicity of `cos` (`angle_gap`).

Also: `excess_good` (`excess ≥ 3·(3/50)ρ₀²` on good triangles), `sphAngleAt_sub_chordAngleAt_abs_le`
(`|A − α| ≤ π`, trivial), `sphAngle_eq_pi_sub` (polar identity), `cr` (cross product on `Space`).
Standard axioms only.
-/

noncomputable section

open Finset Real
open scoped RealInnerProductSpace EuclideanGeometry

namespace SphericalLogEnergy.Strain

open Smale7.ErrorControl.RouteAGL (triAt MemT region)

/-! ## Cross product on `Space` -/

/-- Cross product on `Space = EuclideanSpace ℝ (Fin 3)` (Mathlib's `crossProduct` through `ofLp`). -/
def cr (a b : Space) : Space := WithLp.toLp 2 (crossProduct (WithLp.ofLp a) (WithLp.ofLp b))

theorem inner_eq_dot (a b : Space) : ⟪a, b⟫ = WithLp.ofLp a ⬝ᵥ WithLp.ofLp b := by
  rw [EuclideanSpace.inner_eq_star_dotProduct, star_trivial, dotProduct_comm]

/-- Binet–Cauchy: `⟪a × b, c × d⟫ = ⟪a,c⟫⟪b,d⟫ − ⟪a,d⟫⟪b,c⟫`. -/
theorem inner_cr (a b c d : Space) :
    ⟪cr a b, cr c d⟫ = ⟪a, c⟫ * ⟪b, d⟫ - ⟪a, d⟫ * ⟪b, c⟫ := by
  rw [inner_eq_dot, inner_eq_dot, inner_eq_dot, inner_eq_dot, inner_eq_dot]
  unfold cr
  exact cross_dot_cross _ _ _ _

/-! ## Tangent projections and the polar identity -/

theorem inner_tp {x : Space} (hx : ‖x‖ = 1) (u w : Space) :
    ⟪u - ⟪u, x⟫ • x, w - ⟪w, x⟫ • x⟫ = ⟪u, w⟫ - ⟪u, x⟫ * ⟪w, x⟫ := by
  have hxx : ⟪x, x⟫ = 1 := by rw [real_inner_self_eq_norm_sq, hx]; norm_num
  simp only [inner_sub_left, inner_sub_right, inner_smul_left, inner_smul_right, hxx,
    real_inner_comm x u, real_inner_comm x w, conj_trivial]
  ring

theorem norm_eq_of_sq_eq {a b : Space} (h : ‖a‖ ^ 2 = ‖b‖ ^ 2) : ‖a‖ = ‖b‖ := by
  have := norm_nonneg a; have := norm_nonneg b
  nlinarith [sq_nonneg (‖a‖ - ‖b‖), sq_nonneg (‖a‖ + ‖b‖)]

/-- **Polar identity.** For unit vectors, the spherical angle at `x` of `u x w` is `π − ∠(w × x, x × u)`.
No non-degeneracy is needed (both sides are `π/2` when a tangent projection vanishes). -/
theorem sphAngle_eq_pi_sub {u x w : Space} (hu : ‖u‖ = 1) (hx : ‖x‖ = 1) (hw : ‖w‖ = 1) :
    sphAngle u x w = π - InnerProductGeometry.angle (cr w x) (cr x u) := by
  have hxx : ⟪x, x⟫ = 1 := by rw [real_inner_self_eq_norm_sq, hx]; norm_num
  have huu : ⟪u, u⟫ = 1 := by rw [real_inner_self_eq_norm_sq, hu]; norm_num
  have hww : ⟪w, w⟫ = 1 := by rw [real_inner_self_eq_norm_sq, hw]; norm_num
  have h1 : ‖cr w x‖ = ‖w - ⟪w, x⟫ • x‖ := by
    apply norm_eq_of_sq_eq
    rw [← real_inner_self_eq_norm_sq, ← real_inner_self_eq_norm_sq, inner_cr, inner_tp hx, hww, hxx,
      real_inner_comm x w]
    ring
  have h2 : ‖cr x u‖ = ‖u - ⟪u, x⟫ • x‖ := by
    apply norm_eq_of_sq_eq
    rw [← real_inner_self_eq_norm_sq, ← real_inner_self_eq_norm_sq, inner_cr, inner_tp hx, huu, hxx,
      real_inner_comm x u]
    ring
  have h3 : ⟪cr w x, cr x u⟫ = -⟪u - ⟪u, x⟫ • x, w - ⟪w, x⟫ • x⟫ := by
    rw [inner_cr, inner_tp hx, hxx, real_inner_comm w u, real_inner_comm x u]
    ring
  unfold sphAngle InnerProductGeometry.angle
  rw [h1, h2, h3, neg_div, Real.arccos_neg, mul_comm ‖w - ⟪w, x⟫ • x‖]
  ring

/-- Three vectors have pairwise angles summing to at most `2π`. -/
theorem angle_sum_le_two_pi (a b c : Space) :
    InnerProductGeometry.angle a b + InnerProductGeometry.angle b c +
      InnerProductGeometry.angle c a ≤ 2 * π := by
  have h := InnerProductGeometry.angle_le_angle_add_angle a (-c) b
  rw [InnerProductGeometry.angle_neg_right, InnerProductGeometry.angle_neg_left,
    InnerProductGeometry.angle_comm c b] at h
  have := InnerProductGeometry.angle_comm c a
  linarith

/-- **Excess ≥ 0 for unit vectors.** `A₁ + A₂ + A₃ ≥ π` for any three unit vectors. -/
theorem sphAngle_sum_ge_pi {x₁ x₂ x₃ : Space} (h₁ : ‖x₁‖ = 1) (h₂ : ‖x₂‖ = 1) (h₃ : ‖x₃‖ = 1) :
    π ≤ sphAngle x₂ x₁ x₃ + sphAngle x₁ x₂ x₃ + sphAngle x₁ x₃ x₂ := by
  have e1 := sphAngle_eq_pi_sub h₂ h₁ h₃
  have e2 : sphAngle x₁ x₂ x₃ = sphAngle x₃ x₂ x₁ := by
    unfold sphAngle; exact InnerProductGeometry.angle_comm _ _
  rw [sphAngle_eq_pi_sub h₃ h₂ h₁] at e2
  have e3 := sphAngle_eq_pi_sub h₁ h₃ h₂
  have hs := angle_sum_le_two_pi (cr x₃ x₁) (cr x₁ x₂) (cr x₂ x₃)
  rw [e1, e2, e3]
  linarith

/-! ## Excess of the triangles of `T` -/

theorem oppPair_fst {N : ℕ} (t : Fin N × Fin N × Fin N) : oppPair t t.1 = (t.2.1, t.2.2) := by
  unfold oppPair; simp

theorem oppPair_snd {N : ℕ} {t : Fin N × Fin N × Fin N} (h : t.2.1 ≠ t.1) :
    oppPair t t.2.1 = (t.1, t.2.2) := by
  unfold oppPair; simp [h]

theorem oppPair_thd {N : ℕ} {t : Fin N × Fin N × Fin N} (h1 : t.2.2 ≠ t.1) (h2 : t.2.2 ≠ t.2.1) :
    oppPair t t.2.2 = (t.1, t.2.1) := by
  unfold oppPair; simp [h1, h2]


theorem mem_T_lt {N : ℕ} {Z : Fin N → Space} {t : Fin N × Fin N × Fin N} (ht : t ∈ T Z) :
    t.1 < t.2.1 ∧ t.2.1 < t.2.2 := by
  have := Smale7.ErrorControl.RouteAGL.mem_surfTri.mp ht
  exact ⟨this.1, this.2.1⟩


/-! ## The good-triangle bounds: algebra in normalised variables

Sides at the vertex `b = ρβ`, `c = ργ`, opposite side `a = ρα`, all in `[0.95ρ, 1.05ρ]`;
`g = ‖u'‖‖w'‖/ρ²` with `g² = β²γ²(1 − ρ²β²/4)(1 − ρ²γ²/4)`. Then `cos α = (β² + γ² − α²)/(2βγ)` and
`cos A = ((β² + γ² − α²)/2 − ρ²β²γ²/4)/g`. -/

/-- Bounds on `g = ‖u'‖‖w'‖/ρ²`: `p(1 − m − m²) ≤ g ≤ p(1 − m)`, `p = βγ`, `m = ρ²(β² + γ²)/8`. -/
theorem g_bounds {r p B C g : ℝ} (hr : 0 < r) (hr1 : r ≤ 1 / 10000) (hp : 0 < p)
    (hB1 : 361 / 400 ≤ B) (hB2 : B ≤ 441 / 400) (hC1 : 361 / 400 ≤ C) (hC2 : C ≤ 441 / 400)
    (hg : 0 ≤ g) (hg2 : g ^ 2 = p ^ 2 * ((1 - r * B / 4) * (1 - r * C / 4))) :
    p * (1 - r * (B + C) / 8 - (r * (B + C) / 8) ^ 2) ≤ g ∧ g ≤ p * (1 - r * (B + C) / 8) := by
  have hm0 : 0 ≤ r * (B + C) / 8 := by positivity
  have hm1 : r * (B + C) / 8 ≤ 1 / 1000 := by nlinarith
  constructor
  · have e1 : (1 - r * (B + C) / 8 - (r * (B + C) / 8) ^ 2) ^ 2 ≤ 1 - 2 * (r * (B + C) / 8) := by
      have : 0 ≤ (r * (B + C) / 8) ^ 2 * (1 - 2 * (r * (B + C) / 8) - (r * (B + C) / 8) ^ 2) :=
        mul_nonneg (sq_nonneg _) (by nlinarith)
      nlinarith
    have e2 : 1 - 2 * (r * (B + C) / 8) ≤ (1 - r * B / 4) * (1 - r * C / 4) := by
      have : 0 ≤ r ^ 2 * B * C := by positivity
      nlinarith
    have h1 : (p * (1 - r * (B + C) / 8 - (r * (B + C) / 8) ^ 2)) ^ 2 ≤ g ^ 2 := by
      rw [hg2, mul_pow]
      exact mul_le_mul_of_nonneg_left (e1.trans e2) (sq_nonneg p)
    exact (sq_le_sq₀ (mul_nonneg hp.le (by nlinarith)) hg).1 h1
  · have e : (1 - r * B / 4) * (1 - r * C / 4) ≤ (1 - r * (B + C) / 8) ^ 2 := by
      nlinarith [mul_nonneg (sq_nonneg r) (sq_nonneg (B - C))]
    have h1 : g ^ 2 ≤ (p * (1 - r * (B + C) / 8)) ^ 2 := by
      rw [hg2, mul_pow]
      exact mul_le_mul_of_nonneg_left e (sq_nonneg p)
    exact (sq_le_sq₀ hg (mul_nonneg hp.le (by linarith))).1 h1

/-- Lower bound `cos α − cos A ≥ (3/40)ρ²` in the variables `r = ρ²`, `B = β²`, `C = γ²`, `A = α²`,
`p = βγ`, `n = B + C − A`. -/
theorem gap_lower {r p n g B C A : ℝ} (hr : 0 < r) (hr1 : r ≤ 1 / 10000)
    (hp1 : 361 / 400 ≤ p) (hp2 : p ≤ 441 / 400)
    (hB1 : 361 / 400 ≤ B) (hB2 : B ≤ 441 / 400) (hC1 : 361 / 400 ≤ C) (hC2 : C ≤ 441 / 400)
    (hA1 : 361 / 400 ≤ A) (hA2 : A ≤ 441 / 400) (hpsq : p ^ 2 = B * C) (hBC : (B - C) ^ 2 ≤ 1 / 25)
    (hn : n = B + C - A) (hgL : p * (1 - r * (B + C) / 8 - (r * (B + C) / 8) ^ 2) ≤ g) :
    3 / 40 * r ≤ n / (2 * p) - (n / 2 - r * p ^ 2 / 4) / g := by
  have hp0 : 0 < p := by linarith
  have hm0 : 0 ≤ r * (B + C) / 8 := by positivity
  have hm1 : r * (B + C) / 8 ≤ 1 / 1000 := by nlinarith
  have hg0 : 0 < g := lt_of_lt_of_le (mul_pos hp0 (by nlinarith)) hgL
  have hn1 : 7 / 10 ≤ n := by rw [hn]; linarith
  have hn2 : n ≤ 131 / 100 := by rw [hn]; linarith
  have hAS : 1629 / 1000 ≤ A * (B + C) := by
    have := mul_nonneg (sub_nonneg.2 hA1) (show 0 ≤ B + C - 722 / 400 by linarith)
    nlinarith
  have hid : 4 * p ^ 2 - n * (B + C) = A * (B + C) - (B - C) ^ 2 := by rw [hpsq, hn]; ring
  have hbr : 0 ≤ p ^ 2 / 2 - 3 / 20 * p * (1 - r * (B + C) / 8 - (r * (B + C) / 8) ^ 2)
      - n * (B + C) * (1 + r * (B + C) / 8) / 8 := by
    have h1 : n * (B + C) * (r * (B + C) / 8) ≤ 131 / 100 * 3 * (1 / 1000) := by
      have h3 : n * (B + C) ≤ 131 / 100 * 3 :=
        mul_le_mul hn2 (by linarith) (by linarith) (by norm_num)
      exact mul_le_mul h3 hm1 hm0 (by norm_num)
    have h2 : 3 / 20 * p * (1 - r * (B + C) / 8 - (r * (B + C) / 8) ^ 2) ≤ 3 / 20 * p := by
      have : 0 ≤ r * (B + C) / 8 + (r * (B + C) / 8) ^ 2 := by positivity
      nlinarith
    nlinarith
  have hkey : p * n - r * p ^ 3 / 2 ≤
      p * (1 - r * (B + C) / 8 - (r * (B + C) / 8) ^ 2) * (n - 3 / 20 * r * p) := by
    have e : p * (1 - r * (B + C) / 8 - (r * (B + C) / 8) ^ 2) * (n - 3 / 20 * r * p)
        - (p * n - r * p ^ 3 / 2) = p * r * (p ^ 2 / 2 - 3 / 20 * p * (1 - r * (B + C) / 8
          - (r * (B + C) / 8) ^ 2) - n * (B + C) * (1 + r * (B + C) / 8) / 8) := by ring
    have := mul_nonneg (mul_nonneg hp0.le hr.le) hbr
    linarith
  have hcoef : 0 ≤ n - 3 / 20 * r * p := by nlinarith
  have h3 := hkey.trans (mul_le_mul_of_nonneg_right hgL hcoef)
  rw [div_sub_div _ _ (by positivity) hg0.ne', le_div_iff₀ (by positivity)]
  linarith

/-- Upper bound `cos α − cos A ≤ (3/20)ρ²` (variables as in `gap_lower`). -/
theorem gap_upper {r p n g B C A : ℝ} (hr : 0 < r) (hr1 : r ≤ 1 / 10000)
    (hp1 : 361 / 400 ≤ p) (hp2 : p ≤ 441 / 400)
    (hA2 : A ≤ 441 / 400) (hB1 : 361 / 400 ≤ B) (hC1 : 361 / 400 ≤ C)
    (hpsq : p ^ 2 = B * C) (hsum : B + C ≤ 202 / 100 * p) (hn : n = B + C - A)
    (hgL : p * (1 - r * (B + C) / 8 - (r * (B + C) / 8) ^ 2) ≤ g)
    (hgU : g ≤ p * (1 - r * (B + C) / 8)) :
    n / (2 * p) - (n / 2 - r * p ^ 2 / 4) / g ≤ 3 / 20 * r := by
  have hp0 : 0 < p := by linarith
  have hm0 : 0 ≤ r * (B + C) / 8 := by positivity
  have hm1 : r * (B + C) / 8 ≤ 1 / 1000 := by nlinarith
  have hg0 : 0 < g := lt_of_lt_of_le (mul_pos hp0 (by nlinarith)) hgL
  have hn1 : 7 / 10 ≤ n := by rw [hn]; linarith
  have hid : 4 * p ^ 2 - n * (B + C) = A * (B + C) - (B - C) ^ 2 := by rw [hpsq, hn]; ring
  have hbr : p ^ 2 / 2 - n * (B + C) / 8 - 3 / 10 * p * (1 - r * (B + C) / 8) ≤ 0 := by
    have h1 : A * (B + C) ≤ 441 / 400 * (202 / 100 * p) :=
      mul_le_mul hA2 hsum (by linarith) (by norm_num)
    have h2 : 3 / 10 * p * (1 / 1000) ≥ 3 / 10 * p * (r * (B + C) / 8) :=
      mul_le_mul_of_nonneg_left hm1 (by linarith)
    nlinarith [sq_nonneg (B - C)]
  have hkey : p * (1 - r * (B + C) / 8) * (n - 3 / 10 * r * p) ≤ p * n - r * p ^ 3 / 2 := by
    have e : p * (1 - r * (B + C) / 8) * (n - 3 / 10 * r * p) - (p * n - r * p ^ 3 / 2) =
        p * r * (p ^ 2 / 2 - n * (B + C) / 8 - 3 / 10 * p * (1 - r * (B + C) / 8)) := by ring
    have := mul_nonpos_of_nonneg_of_nonpos (mul_nonneg hp0.le hr.le) hbr
    linarith
  have hcoef : 0 ≤ n - 3 / 10 * r * p := by nlinarith
  have h3 := (mul_le_mul_of_nonneg_right hgU hcoef).trans hkey
  rw [div_sub_div _ _ (by positivity) hg0.ne', div_le_iff₀ (by positivity)]
  linarith

/-- Box bounds for `cos α` and `cos α − cos A` (normalised variables). -/
theorem cos_gap_norm {ρ α β γ g : ℝ} (hρ : 0 < ρ) (hρ1 : ρ ≤ 1 / 100)
    (hα1 : 19 / 20 ≤ α) (hα2 : α ≤ 21 / 20) (hβ1 : 19 / 20 ≤ β) (hβ2 : β ≤ 21 / 20)
    (hγ1 : 19 / 20 ≤ γ) (hγ2 : γ ≤ 21 / 20) (hg : 0 ≤ g)
    (hg2 : g ^ 2 = β ^ 2 * γ ^ 2 * (1 - ρ ^ 2 * β ^ 2 / 4) * (1 - ρ ^ 2 * γ ^ 2 / 4)) :
    0 ≤ (β ^ 2 + γ ^ 2 - α ^ 2) / (2 * (β * γ)) ∧ (β ^ 2 + γ ^ 2 - α ^ 2) / (2 * (β * γ)) ≤ 3 / 5 ∧
    3 / 40 * ρ ^ 2 ≤ (β ^ 2 + γ ^ 2 - α ^ 2) / (2 * (β * γ)) -
        ((β ^ 2 + γ ^ 2 - α ^ 2) / 2 - ρ ^ 2 * (β * γ) ^ 2 / 4) / g ∧
    (β ^ 2 + γ ^ 2 - α ^ 2) / (2 * (β * γ)) -
        ((β ^ 2 + γ ^ 2 - α ^ 2) / 2 - ρ ^ 2 * (β * γ) ^ 2 / 4) / g ≤ 3 / 20 * ρ ^ 2 := by
  have hβ0 : 0 < β := by linarith
  have hγ0 : 0 < γ := by linarith
  have hp0 : 0 < β * γ := mul_pos hβ0 hγ0
  have hr1 : ρ ^ 2 ≤ 1 / 10000 := by nlinarith
  have hr0 : 0 < ρ ^ 2 := by positivity
  have hB1 : 361 / 400 ≤ β ^ 2 := by nlinarith
  have hB2 : β ^ 2 ≤ 441 / 400 := by nlinarith
  have hC1 : 361 / 400 ≤ γ ^ 2 := by nlinarith
  have hC2 : γ ^ 2 ≤ 441 / 400 := by nlinarith
  have hA1 : 361 / 400 ≤ α ^ 2 := by nlinarith
  have hA2 : α ^ 2 ≤ 441 / 400 := by nlinarith
  have hp1 : 361 / 400 ≤ β * γ := by nlinarith
  have hp2 : β * γ ≤ 441 / 400 := by nlinarith
  have hpsq : (β * γ) ^ 2 = β ^ 2 * γ ^ 2 := by ring
  have hdiff : β ^ 2 + γ ^ 2 - 2 * (β * γ) ≤ 1 / 100 := by nlinarith
  have hBC : (β ^ 2 - γ ^ 2) ^ 2 ≤ 1 / 25 := by
    have h := sq_le_sq' (show -(1 / 5 : ℝ) ≤ β ^ 2 - γ ^ 2 by linarith)
      (show β ^ 2 - γ ^ 2 ≤ 1 / 5 by linarith)
    norm_num at h ⊢; linarith
  have hg2' : g ^ 2 = (β * γ) ^ 2 * ((1 - ρ ^ 2 * β ^ 2 / 4) * (1 - ρ ^ 2 * γ ^ 2 / 4)) := by
    rw [hg2]; ring
  obtain ⟨hgL, hgU⟩ := g_bounds hr0 hr1 hp0 hB1 hB2 hC1 hC2 hg hg2'
  refine ⟨div_nonneg (by linarith) (by positivity), ?_, gap_lower hr0 hr1 hp1 hp2 hB1 hB2 hC1 hC2 hA1 hA2 hpsq hBC rfl hgL,
    gap_upper hr0 hr1 hp1 hp2 hA2 hB1 hC1 hpsq (by linarith) rfl hgL hgU⟩
  rw [div_le_iff₀ (by positivity)]
  linarith

/-- From cosine gaps to angle gaps (monotonicity of `cos` on `[0, π]`). -/
theorem angle_gap {ρ α A : ℝ} (hρ : 0 < ρ) (hρ1 : ρ ≤ 1 / 100) (hα0 : 0 ≤ α) (hαπ : α ≤ π)
    (hA0 : 0 ≤ A) (hAπ : A ≤ π) (hc0 : 0 ≤ cos α) (hc1 : cos α ≤ 3 / 5)
    (hX1 : 3 / 40 * ρ ^ 2 ≤ cos α - cos A) (hX2 : cos α - cos A ≤ 3 / 20 * ρ ^ 2) :
    3 / 50 * ρ ^ 2 ≤ A - α ∧ A - α ≤ 1 / 5 * ρ ^ 2 := by
  have hρ2 : ρ ^ 2 ≤ 1 / 10000 := by nlinarith
  have hρ2' : 0 < ρ ^ 2 := by positivity
  have hα2 : α ≤ π / 2 := by
    by_contra h
    push Not at h
    have := Real.cos_neg_of_pi_div_two_lt_of_lt h (by linarith [Real.pi_pos])
    linarith
  have hsα0 : 0 ≤ sin α := Real.sin_nonneg_of_nonneg_of_le_pi hα0 hαπ
  have hsα1 : sin α ≤ 1 := Real.sin_le_one α
  constructor
  · by_contra h
    push Not at h
    set h' := 3 / 50 * ρ ^ 2 with hh'
    have hh0 : 0 ≤ h' := by positivity
    have hlt : A < α + h' := by linarith
    have hle : α + h' ≤ π := by have := Real.pi_gt_three; nlinarith
    have hcos := Real.cos_lt_cos_of_nonneg_of_le_pi hA0 hle hlt
    rw [Real.cos_add] at hcos
    have c1 : 1 - h' ^ 2 / 2 ≤ cos h' := Real.one_sub_sq_div_two_le_cos
    have s1 : sin h' ≤ h' := Real.sin_le hh0
    have s0 : 0 ≤ sin h' := Real.sin_nonneg_of_nonneg_of_le_pi hh0 (by linarith)
    have t1 : cos α * (1 - h' ^ 2 / 2) ≤ cos α * cos h' := mul_le_mul_of_nonneg_left c1 hc0
    have t2 : sin α * sin h' ≤ 1 * h' := mul_le_mul hsα1 s1 s0 (by norm_num)
    have t3 : cos α * (h' ^ 2 / 2) ≤ 1 * (h' ^ 2 / 2) :=
      mul_le_mul_of_nonneg_right (by linarith) (by positivity)
    have t4 : h' ^ 2 / 2 ≤ 1 / 1000 * ρ ^ 2 := by rw [hh']; nlinarith
    nlinarith
  · by_contra h
    push Not at h
    set h' := 1 / 5 * ρ ^ 2 with hh'
    have hh0 : 0 < h' := by positivity
    have hlt : α + h' < A := by linarith
    have hcos := Real.cos_lt_cos_of_nonneg_of_le_pi (by linarith) hAπ hlt
    rw [Real.cos_add] at hcos
    have c1 : cos h' ≤ 1 := Real.cos_le_one h'
    have s1 : h' - h' ^ 3 / 6 < sin h' := Real.sin_gt_sub_cube hh0
    have hs45 : 4 / 5 ≤ sin α := by
      have := Real.sin_sq_add_cos_sq α
      nlinarith
    have t1 : cos α * cos h' ≤ cos α * 1 := mul_le_mul_of_nonneg_left c1 hc0
    have hsh0 : 0 ≤ h' - h' ^ 3 / 6 := by
      have h1 : h' ≤ 1 := by rw [hh']; nlinarith
      have h2 : h' ^ 2 ≤ 1 := by nlinarith
      have : h' ^ 3 = h' * h' ^ 2 := by ring
      nlinarith
    have t2 : 4 / 5 * (h' - h' ^ 3 / 6) ≤ sin α * sin h' :=
      mul_le_mul hs45 s1.le hsh0 hsα0
    have t4 : h' ^ 3 / 6 ≤ 1 / 1000 * ρ ^ 2 := by
      have h4 : ρ ^ 4 ≤ 1 / 100000000 := by nlinarith
      have e : h' ^ 3 / 6 = ρ ^ 2 * (ρ ^ 4 / 750) := by rw [hh']; ring
      rw [e]
      have h5 := mul_le_mul_of_nonneg_left (show ρ ^ 4 / 750 ≤ 1 / 1000 by linarith) hρ2'.le
      linarith
    linarith

/-! ## The good-triangle bounds for vectors and for the triangles of `T` -/

/-- **Vertex bound.** Unit vectors `u, x, w` whose chord triangle has all three sides within 5 % of
`ρ ≤ 1/100`: `(3/50)ρ² ≤ A − α ≤ (1/5)ρ²` at the vertex `x`. -/
theorem sph_sub_chord_vec {ρ : ℝ} {u x w : Space} (hu : ‖u‖ = 1) (hx : ‖x‖ = 1) (hw : ‖w‖ = 1)
    (hρ : 0 < ρ) (hρ1 : ρ ≤ 1 / 100) (hb : |‖u - x‖ / ρ - 1| ≤ 1 / 20)
    (hc : |‖w - x‖ / ρ - 1| ≤ 1 / 20) (ha : |‖u - w‖ / ρ - 1| ≤ 1 / 20) :
    3 / 50 * ρ ^ 2 ≤ sphAngle u x w - ∠ u x w ∧ sphAngle u x w - ∠ u x w ≤ 1 / 5 * ρ ^ 2 := by
  have eb : ‖u - x‖ = ρ * (‖u - x‖ / ρ) := by field_simp
  have ec : ‖w - x‖ = ρ * (‖w - x‖ / ρ) := by field_simp
  have ea : ‖u - w‖ = ρ * (‖u - w‖ / ρ) := by field_simp
  generalize ‖u - x‖ / ρ = β at hb eb
  generalize ‖w - x‖ / ρ = γ at hc ec
  generalize ‖u - w‖ / ρ = α at ha ea
  obtain ⟨hβ1, hβ2⟩ := abs_le.1 hb
  obtain ⟨hγ1, hγ2⟩ := abs_le.1 hc
  obtain ⟨hα1, hα2⟩ := abs_le.1 ha
  have hρ2 : ρ ^ 2 ≠ 0 := by positivity
  -- inner products from the side lengths
  have hux : ⟪u, x⟫ = 1 - ρ ^ 2 * β ^ 2 / 2 := by
    have h := norm_sub_sq_real u x
    rw [hu, hx, eb] at h
    linear_combination (1 / 2) * h
  have hwx : ⟪w, x⟫ = 1 - ρ ^ 2 * γ ^ 2 / 2 := by
    have h := norm_sub_sq_real w x
    rw [hw, hx, ec] at h
    linear_combination (1 / 2) * h
  have huw : ⟪u, w⟫ = 1 - ρ ^ 2 * α ^ 2 / 2 := by
    have h := norm_sub_sq_real u w
    rw [hu, hw, ea] at h
    linear_combination (1 / 2) * h
  have huu : ⟪u, u⟫ = 1 := by rw [real_inner_self_eq_norm_sq, hu]; norm_num
  have hww : ⟪w, w⟫ = 1 := by rw [real_inner_self_eq_norm_sq, hw]; norm_num
  -- chord angle
  have hcα : cos (∠ u x w) = (β ^ 2 + γ ^ 2 - α ^ 2) / (2 * (β * γ)) := by
    rw [EuclideanGeometry.angle, InnerProductGeometry.cos_angle]
    simp only [vsub_eq_sub]
    have hin : ⟪u - x, w - x⟫ = ρ ^ 2 * (β ^ 2 + γ ^ 2 - α ^ 2) / 2 := by
      have h := norm_sub_sq_real (u - x) (w - x)
      rw [show u - x - (w - x) = u - w by abel, ea, eb, ec] at h
      linear_combination (1 / 2) * h
    rw [hin, eb, ec]
    have : β ≠ 0 := by intro h0; rw [h0] at hβ1; norm_num at hβ1
    have : γ ≠ 0 := by intro h0; rw [h0] at hγ1; norm_num at hγ1
    field_simp
  -- spherical angle
  have hnu : ‖u - ⟪u, x⟫ • x‖ ^ 2 = ρ ^ 2 * β ^ 2 * (1 - ρ ^ 2 * β ^ 2 / 4) := by
    rw [← real_inner_self_eq_norm_sq, inner_tp hx, huu, hux]; ring
  have hnw : ‖w - ⟪w, x⟫ • x‖ ^ 2 = ρ ^ 2 * γ ^ 2 * (1 - ρ ^ 2 * γ ^ 2 / 4) := by
    rw [← real_inner_self_eq_norm_sq, inner_tp hx, hww, hwx]; ring
  have hin' : ⟪u - ⟪u, x⟫ • x, w - ⟪w, x⟫ • x⟫ =
      ρ ^ 2 * ((β ^ 2 + γ ^ 2 - α ^ 2) / 2 - ρ ^ 2 * (β * γ) ^ 2 / 4) := by
    rw [inner_tp hx, huw, hux, hwx]; ring
  have hgdef : ‖u - ⟪u, x⟫ • x‖ * ‖w - ⟪w, x⟫ • x‖ =
      ρ ^ 2 * (‖u - ⟪u, x⟫ • x‖ * ‖w - ⟪w, x⟫ • x‖ / ρ ^ 2) := by field_simp
  generalize ‖u - ⟪u, x⟫ • x‖ * ‖w - ⟪w, x⟫ • x‖ / ρ ^ 2 = g at hgdef
  have hg0 : 0 ≤ g := by
    have : 0 ≤ ρ ^ 2 * g := by rw [← hgdef]; positivity
    exact nonneg_of_mul_nonneg_right (by linarith) (by positivity : (0 : ℝ) < ρ ^ 2)
  have hg2 : g ^ 2 = β ^ 2 * γ ^ 2 * (1 - ρ ^ 2 * β ^ 2 / 4) * (1 - ρ ^ 2 * γ ^ 2 / 4) := by
    have h := congrArg (· ^ 2) hgdef
    simp only [mul_pow, hnu, hnw] at h
    have h4 : (ρ ^ 2) ^ 2 ≠ 0 := by positivity
    apply mul_left_cancel₀ h4
    linear_combination -h
  have hcA : cos (sphAngle u x w) = ((β ^ 2 + γ ^ 2 - α ^ 2) / 2 - ρ ^ 2 * (β * γ) ^ 2 / 4) / g := by
    unfold sphAngle
    rw [InnerProductGeometry.cos_angle, hin', hgdef, mul_div_mul_left _ _ hρ2]
  obtain ⟨h0, h1, h2, h3⟩ := cos_gap_norm (α := α) (β := β) (γ := γ) hρ hρ1 (by linarith) (by linarith) (by linarith)
    (by linarith) (by linarith) (by linarith) hg0 hg2
  rw [← hcα, ← hcA] at *
  exact angle_gap hρ hρ1 (EuclideanGeometry.angle_nonneg _ _ _) (EuclideanGeometry.angle_le_pi _ _ _)
    (InnerProductGeometry.angle_nonneg _ _) (InnerProductGeometry.angle_le_pi _ _) h0 h1 h2 h3

/-- A good triangle has all three side strains `≤ η₁ = 1/20` in absolute value. -/
theorem good_eps {N : ℕ} {Z : Fin N → Space} {t : Fin N × Fin N × Fin N}
    (hgood : triSq Z t ≤ etaS ^ 2) :
    |eps Z t.1 t.2.1| ≤ 1 / 20 ∧ |eps Z t.2.1 t.2.2| ≤ 1 / 20 ∧ |eps Z t.1 t.2.2| ≤ 1 / 20 := by
  unfold triSq etaS at hgood
  have k : ∀ e : ℝ, e ^ 2 ≤ (1 / 20) ^ 2 → |e| ≤ 1 / 20 := fun e he => by
    have := sq_le_sq.1 he
    rwa [abs_of_pos (by norm_num : (0 : ℝ) < 1 / 20)] at this
  refine ⟨k _ ?_, k _ ?_, k _ ?_⟩ <;> nlinarith [sq_nonneg (eps Z t.1 t.2.1),
    sq_nonneg (eps Z t.2.1 t.2.2), sq_nonneg (eps Z t.1 t.2.2)]

/-- **N2, `SphChordGoodStatement (3/50) (1/5)`.** On a good triangle of `T` (with `ρ₀ ≤ 1/100`),
`(3/50)ρ₀² ≤ A_t(v) − α_t(v) ≤ (1/5)ρ₀²` at each vertex. -/
theorem sphChordGood_holds : SphChordGoodStatement (3 / 50) (1 / 5) := by
  intro N Z hZ hρ t ht hgood v hv
  have hρ0 : 0 < rho0 N := rho0_pos (by have := hZ.1; omega)
  obtain ⟨h12, h23⟩ := mem_T_lt ht
  obtain ⟨e12, e23, e13⟩ := good_eps hgood
  have hu := hZ.2.1
  unfold eps at e12 e23 e13
  rcases hv with rfl | rfl | rfl
  · unfold sphAngleAt chordAngleAt
    rw [oppPair_fst]
    exact sph_sub_chord_vec (hu _) (hu _) (hu _) hρ0 hρ (by rwa [norm_sub_rev])
      (by rwa [norm_sub_rev]) e23
  · unfold sphAngleAt chordAngleAt
    rw [oppPair_snd h12.ne']
    exact sph_sub_chord_vec (hu _) (hu _) (hu _) hρ0 hρ e12 (by rwa [norm_sub_rev]) e13
  · unfold sphAngleAt chordAngleAt
    rw [oppPair_thd (h12.trans h23).ne' h23.ne']
    exact sph_sub_chord_vec (hu _) (hu _) (hu _) hρ0 hρ e13 e23 e12


end SphericalLogEnergy.Strain
