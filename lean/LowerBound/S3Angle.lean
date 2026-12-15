import Mathlib
import LowerBound.S3Statements

/-!
# S3, node N1: chord-triangle angle bounds (L-Eg Lemma 1.1)

Tree L3-lean, wave 1 (`tasks/E-in/S3-lean-blueprint.md` §2 N1; notes `tasks/E-in/W1-angle-lean.md`).
Pure trigonometry of one chord triangle `u v w` against a scale `ρ > 0`; nothing here uses H1 or `N`.

With `ε_o = ‖u − w‖/ρ − 1`, `ε₁ = ‖v − u‖/ρ − 1`, `ε₂ = ‖v − w‖/ρ − 1`, `|ε|² = strainSq ρ u v w`,
`α = ∠ u v w` and `A = linA ε_o ε₁ ε₂ = (2ε_o − ε₁ − ε₂)/√3`:

* `quadRem_le` (Lemma 1.1(ii), quadratic part): `|ε| ≤ η₁ = 1/20 ⇒ |α − π/3 − A| ≤ 4|ε|²`.
* `angle_dev_le` (Lemma 1.1(ii), linear part): `|ε| ≤ η₁ ⇒ |α − π/3| ≤ 2|ε|`.
* `angleGood_holds : AngleGoodStatement 2 4`, and `angleGood_target : AngleGoodStatement (11/5) 6`
  (the targets of `S3Statements`; review fix values 2.14 / 5.06 are covered).
* `angleDevSum_holds : AngleDevSumStatement` (Lemma 1.1(i), `Σ_v |α_v − π/3| ≤ 4π/3`).
* `angle_dev_le_L0` (Lemma 1.1(iii)): `|α − π/3| ≤ L₀·min(|ε|, η₁)`, `L₀ = 2π/(3η₁)`.

Proof route (no three-variable Taylor expansion): by the law of cosines
`cos α = (b² + c² − a²)/(2bc)`, so `δ := cos α − 1/2 = ℓ + R` with `ℓ = (ε₁ + ε₂ − 2ε_o)/2 = −(√3/2)A`
and `|R| ≤ 2|ε|²` (explicit polynomial, sums of squares). With `y = sin α ≥ 0`, `θ = α − π/3`:
`sin θ − A = (y − y₀)/2 − (2/√3)R`, `y₀ = √3/2 − δ/√3`, `(y − y₀)(y + y₀) = −(4/3)δ²`; then Jordan's
inequality `|θ| ≤ (π/2)|sin θ|` and `|θ − sin θ| ≤ |θ|³/6`.
Standard axioms only.
-/

noncomputable section

open Real
open scoped EuclideanGeometry

namespace SphericalLogEnergy.Strain

/-! ## One-variable facts about `sin` -/

/-- Jordan's inequality, both signs: `|θ| ≤ (π/2)|sin θ|` for `|θ| ≤ π/2`. -/
theorem abs_le_pi_div_two_mul_abs_sin {θ : ℝ} (h : |θ| ≤ π / 2) : |θ| ≤ π / 2 * |sin θ| := by
  have hpi := Real.pi_pos
  have key : ∀ x : ℝ, 0 ≤ x → x ≤ π / 2 → x ≤ π / 2 * sin x := by
    intro x hx hx'
    have h1 := Real.mul_le_sin hx hx'
    have h2 : 2 / π * x * (π / 2) = x := by field_simp
    nlinarith
  rcases le_total 0 θ with h0 | h0
  · rw [abs_of_nonneg h0] at h ⊢
    have hs : 0 ≤ sin θ := Real.sin_nonneg_of_nonneg_of_le_pi h0 (by linarith)
    rw [abs_of_nonneg hs]; exact key θ h0 h
  · rw [abs_of_nonpos h0] at h ⊢
    have := key (-θ) (by linarith) h
    rw [Real.sin_neg] at this
    have hs : sin θ ≤ 0 := by
      have := Real.sin_nonneg_of_nonneg_of_le_pi (x := -θ) (by linarith) (by linarith)
      rw [Real.sin_neg] at this; linarith
    rw [abs_of_nonpos hs]; linarith

/-- `|θ − sin θ| ≤ |θ|³/6`. -/
theorem abs_sub_sin_le (θ : ℝ) : |θ - sin θ| ≤ |θ| ^ 3 / 6 := by
  have key : ∀ x : ℝ, 0 ≤ x → 0 ≤ x - sin x ∧ x - sin x ≤ x ^ 3 / 6 := by
    intro x hx
    refine ⟨by linarith [Real.sin_le hx], ?_⟩
    rcases hx.lt_or_eq with hx | hx
    · linarith [Real.sin_gt_sub_cube hx]
    · subst hx; simp
  rcases le_total 0 θ with h0 | h0
  · obtain ⟨a, b⟩ := key θ h0
    rw [abs_of_nonneg a, abs_of_nonneg h0]; exact b
  · obtain ⟨a, b⟩ := key (-θ) (by linarith)
    rw [Real.sin_neg] at a b
    rw [abs_of_nonpos (by linarith), abs_of_nonpos h0]
    have : (-θ) ^ 3 = -θ ^ 3 := by ring
    linarith

/-! ## The core estimate (Lemma 1.1(ii)) in the strain variables -/

section core

variable {eo e1 e2 : ℝ}

theorem box_of_sumSq (hS : eo ^ 2 + e1 ^ 2 + e2 ^ 2 ≤ 1 / 400) :
    |eo| ≤ 1 / 20 ∧ |e1| ≤ 1 / 20 ∧ |e2| ≤ 1 / 20 := by
  have h1 := sq_nonneg eo; have h2 := sq_nonneg e1; have h3 := sq_nonneg e2
  refine ⟨abs_le_of_sq_le_sq (by linarith) (by norm_num), abs_le_of_sq_le_sq (by linarith) (by norm_num),
    abs_le_of_sq_le_sq (by linarith) (by norm_num)⟩

/-- `(2ε_o − ε₁ − ε₂)² ≤ 6|ε|²` (Cauchy–Schwarz, explicit sum of squares). -/
theorem lin_sq_le : (2 * eo - e1 - e2) ^ 2 ≤ 6 * (eo ^ 2 + e1 ^ 2 + e2 ^ 2) := by
  nlinarith [sq_nonneg (eo + e1 + e2), sq_nonneg (e1 - e2)]

/-- `linA` in the form `(2ε_o − ε₁ − ε₂)·√3/3`. -/
theorem linA_eq (eo e1 e2 : ℝ) : linA eo e1 e2 = (2 * eo - e1 - e2) * √3 / 3 := by
  unfold linA
  have h : √3 * √3 = 3 := Real.mul_self_sqrt (by norm_num)
  have h0 : √3 ≠ 0 := by positivity
  rw [div_eq_div_iff h0 (by norm_num)]
  linear_combination (-(2 * eo - e1 - e2)) * h

theorem linA_sq_le : linA eo e1 e2 ^ 2 ≤ 2 * (eo ^ 2 + e1 ^ 2 + e2 ^ 2) := by
  have e : linA eo e1 e2 ^ 2 = (2 * eo - e1 - e2) ^ 2 / 3 := by
    unfold linA; rw [div_pow, Real.sq_sqrt (by norm_num)]
  rw [e]; have := lin_sq_le (eo := eo) (e1 := e1) (e2 := e2); linarith

/-- The cubic numerator `num = (b² + c² − a²) − bc − ℓ·2bc` (with `a = 1 + ε_o`, `b = 1 + ε₁`,
`c = 1 + ε₂`, `ℓ = (ε₁ + ε₂ − 2ε_o)/2`) is `O(|ε|²)`: `|num| ≤ 3.1|ε|²` on the box. -/
theorem num_bound (hb1 : |e1| ≤ 1 / 20) (hb2 : |e2| ≤ 1 / 20) (hbo : |eo| ≤ 1 / 20) :
    |-e1 ^ 2 * e2 - e1 * e2 ^ 2 + 2 * e1 * e2 * eo - 3 * e1 * e2 + 2 * e1 * eo + 2 * e2 * eo - eo ^ 2|
      ≤ 31 / 10 * (eo ^ 2 + e1 ^ 2 + e2 ^ 2) := by
  have hsos1 : -3 * e1 * e2 + 2 * e1 * eo + 2 * e2 * eo - eo ^ 2 ≤ 3 * (eo ^ 2 + e1 ^ 2 + e2 ^ 2) := by
    nlinarith [sq_nonneg (2 * eo - (e1 + e2) / 2), sq_nonneg (e1 + e2), sq_nonneg (e1 - e2)]
  have hsos2 : -(3 * (eo ^ 2 + e1 ^ 2 + e2 ^ 2)) ≤ -3 * e1 * e2 + 2 * e1 * eo + 2 * e2 * eo - eo ^ 2 := by
    nlinarith [sq_nonneg (eo + (e1 + e2) / 2), sq_nonneg (e1 + e2), sq_nonneg (e1 - e2)]
  have h1 : |e1 * e2| ≤ (eo ^ 2 + e1 ^ 2 + e2 ^ 2) / 2 := by
    rw [abs_le]; constructor <;> nlinarith [sq_nonneg (e1 + e2), sq_nonneg (e1 - e2), sq_nonneg eo]
  have h2 : |2 * eo - e1 - e2| ≤ 1 / 5 := by
    obtain ⟨a1, a2⟩ := abs_le.mp hb1; obtain ⟨c1, c2⟩ := abs_le.mp hb2
    obtain ⟨d1, d2⟩ := abs_le.mp hbo
    rw [abs_le]; constructor <;> linarith
  have h3 : |e1 * e2 * (2 * eo - e1 - e2)| ≤ (eo ^ 2 + e1 ^ 2 + e2 ^ 2) / 2 * (1 / 5) := by
    rw [abs_mul]; exact mul_le_mul h1 h2 (abs_nonneg _) (by positivity)
  have e : -e1 ^ 2 * e2 - e1 * e2 ^ 2 + 2 * e1 * e2 * eo - 3 * e1 * e2 + 2 * e1 * eo + 2 * e2 * eo - eo ^ 2
      = (-3 * e1 * e2 + 2 * e1 * eo + 2 * e2 * eo - eo ^ 2) + e1 * e2 * (2 * eo - e1 - e2) := by ring
  rw [e]
  obtain ⟨k1, k2⟩ := abs_le.mp h3
  rw [abs_le]; constructor <;> linarith

end core

theorem sqrt3_bounds : 173 / 100 ≤ √3 ∧ √3 ≤ 1733 / 1000 := by
  have h := Real.sq_sqrt (show (0 : ℝ) ≤ 3 by norm_num)
  have h0 := Real.sqrt_nonneg 3
  constructor <;> nlinarith

/-- From `R·D = num`, `|num| ≤ 3.1S`, `D ≥ 1.805`: `|R| ≤ 2S`. -/
theorem abs_le_of_mul_eq {R D n S : ℝ} (hRD : R * D = n) (hn : |n| ≤ 31 / 10 * S) (hD : 1805 / 1000 ≤ D)
    (hS : 0 ≤ S) : |R| ≤ 2 * S := by
  have hD0 : 0 < D := by linarith
  have : |R| * D = |n| := by rw [← hRD, abs_mul, abs_of_pos hD0]
  by_contra hc; push Not at hc
  have := mul_lt_mul_of_pos_right hc hD0
  nlinarith

/-- `|y − y₀| ≤ 1.7S` from `(y − y₀)(y + y₀) = −(4/3)δ²`, `δ² ≤ 2S`, `y, y₀ ≥ 0.79`. -/
theorem abs_sub_le_of_mul {y y₀ δ S : ℝ} (h : (y - y₀) * (y + y₀) = -(4 / 3) * δ ^ 2)
    (hδ : δ ^ 2 ≤ 2 * S) (hy : 79 / 100 ≤ y) (hy₀ : 79 / 100 ≤ y₀) : |y - y₀| ≤ 17 / 10 * S := by
  have hpos : 158 / 100 ≤ y + y₀ := by linarith
  have h0 : y - y₀ ≤ 0 := by
    by_contra hc; push Not at hc
    have := mul_pos hc (by linarith : 0 < y + y₀)
    nlinarith [sq_nonneg δ]
  rw [abs_of_nonpos h0]
  have : (y - y₀) * (y + y₀) ≤ (y - y₀) * (158 / 100) := mul_le_mul_of_nonpos_left hpos h0
  nlinarith

set_option maxHeartbeats 1000000 in
/-- **Lemma 1.1(ii), quadratic part, in the strain variables.** If `ε_o² + ε₁² + ε₂² ≤ η₁²` and the angle
`α ∈ [0, π]` satisfies the law of cosines of the triangle with sides `1 + ε_o` (opposite) and `1 + ε₁`,
`1 + ε₂` (adjacent), then `|α − π/3 − linA ε_o ε₁ ε₂| ≤ 4(ε_o² + ε₁² + ε₂²)`. -/
theorem quad_core {eo e1 e2 α : ℝ} (hS : eo ^ 2 + e1 ^ 2 + e2 ^ 2 ≤ etaS ^ 2) (h0 : 0 ≤ α)
    (hπ : α ≤ π)
    (hcos : cos α * (2 * (1 + e1) * (1 + e2)) = (1 + e1) ^ 2 + (1 + e2) ^ 2 - (1 + eo) ^ 2) :
    |α - π / 3 - linA eo e1 e2| ≤ 4 * (eo ^ 2 + e1 ^ 2 + e2 ^ 2) := by
  have hη : etaS ^ 2 = 1 / 400 := by unfold etaS; norm_num
  rw [hη] at hS
  obtain ⟨bo, b1, b2⟩ := box_of_sumSq hS
  have hnum := num_bound b1 b2 bo
  have hA2 := linA_sq_le (eo := eo) (e1 := e1) (e2 := e2)
  have hA := linA_eq eo e1 e2
  have hlin := lin_sq_le (eo := eo) (e1 := e1) (e2 := e2)
  obtain ⟨bo1, bo2⟩ := abs_le.mp bo
  obtain ⟨b11, b12⟩ := abs_le.mp b1
  obtain ⟨b21, b22⟩ := abs_le.mp b2
  generalize hSdef : eo ^ 2 + e1 ^ 2 + e2 ^ 2 = S at hS hnum hA2 hlin ⊢
  have hS0 : 0 ≤ S := by rw [← hSdef]; positivity
  generalize hAdef : linA eo e1 e2 = A at hA hA2 ⊢
  -- √3
  have hs3sq : √3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have hs3pos : 0 < √3 := Real.sqrt_pos.mpr (by norm_num)
  obtain ⟨hs3lo, hs3hi⟩ := sqrt3_bounds
  generalize hs3 : √3 = s3 at hs3sq hs3pos hs3lo hs3hi hA
  -- δ = cos α − 1/2 = ℓ + R
  have hD : 1805 / 1000 ≤ 2 * (1 + e1) * (1 + e2) := by nlinarith only [b11, b21, b12, b22]
  have hRD : (cos α - 1 / 2 - (e1 + e2 - 2 * eo) / 2) * (2 * (1 + e1) * (1 + e2)) =
      -e1 ^ 2 * e2 - e1 * e2 ^ 2 + 2 * e1 * e2 * eo - 3 * e1 * e2 + 2 * e1 * eo + 2 * e2 * eo - eo ^ 2 := by
    linear_combination hcos
  have hR := abs_le_of_mul_eq hRD hnum hD hS0
  generalize hRdef : cos α - 1 / 2 - (e1 + e2 - 2 * eo) / 2 = R at hR
  obtain ⟨hR2, hR1⟩ := abs_le.mp hR
  generalize hℓdef : (e1 + e2 - 2 * eo) / 2 = ℓ at hRdef
  have hℓA : A = -(2 * ℓ) * s3 / 3 := by rw [hA, ← hℓdef]; ring
  have hℓa : -(1 / 10) ≤ ℓ := by rw [← hℓdef]; linarith
  have hℓb : ℓ ≤ 1 / 10 := by rw [← hℓdef]; linarith
  have hℓ2 : ℓ ^ 2 ≤ 3 / 2 * S := by
    rw [← hℓdef]
    have : ((e1 + e2 - 2 * eo) / 2) ^ 2 = (2 * eo - e1 - e2) ^ 2 / 4 := by ring
    rw [this]; linarith
  -- δ and its size
  have hxδ : cos α = 1 / 2 + (ℓ + R) := by linarith
  generalize hδdef : ℓ + R = δ at hxδ
  have hδ1 : -(21 / 200) ≤ δ ∧ δ ≤ 21 / 200 := by constructor <;> linarith
  have hδ2 : δ ^ 2 ≤ 2 * S := by
    have hlR : 2 * ℓ * R ≤ 2 * (1 / 10) * (2 * S) := by
      have h3 : |ℓ| * |R| ≤ 1 / 10 * (2 * S) :=
        mul_le_mul (abs_le.mpr ⟨hℓa, hℓb⟩) hR (abs_nonneg _) (by norm_num)
      have := le_abs_self (ℓ * R); rw [abs_mul] at this; linarith
    have hRR : R ^ 2 ≤ (2 * S) * (2 * S) := by
      rw [← sq_abs, ← sq]; exact pow_le_pow_left₀ (abs_nonneg R) hR 2
    have e : (ℓ + R) ^ 2 = ℓ ^ 2 + 2 * ℓ * R + R ^ 2 := by ring
    have : (2 * S) * (2 * S) ≤ 2 * S * (2 / 400) :=
      mul_le_mul_of_nonneg_left (by linarith) (by linarith)
    rw [← hδdef, e]; linarith
  -- y = sin α
  have hy0 : 0 ≤ sin α := Real.sin_nonneg_of_nonneg_of_le_pi h0 hπ
  have hyx : sin α ^ 2 = 1 - cos α ^ 2 := by linarith [Real.sin_sq_add_cos_sq α]
  have hylo : 79 / 100 ≤ sin α := by
    by_contra hc; push Not at hc
    have : sin α ^ 2 < (79 / 100) ^ 2 := by nlinarith only [hc, hy0]
    rw [hyx, hxδ] at this
    nlinarith only [this, hδ1.1, hδ1.2]
  have hy₀lo : 79 / 100 ≤ s3 / 2 - s3 * δ / 3 := by nlinarith only [hs3lo, hδ1.1, hδ1.2, hs3pos]
  have hyy : (sin α - (s3 / 2 - s3 * δ / 3)) * (sin α + (s3 / 2 - s3 * δ / 3)) = -(4 / 3) * δ ^ 2 := by
    have e : (sin α - (s3 / 2 - s3 * δ / 3)) * (sin α + (s3 / 2 - s3 * δ / 3)) =
        sin α ^ 2 - s3 ^ 2 * (1 / 4 - δ / 3 + δ ^ 2 / 9) := by ring
    rw [e, hyx, hxδ, hs3sq]; ring
  have hyd := abs_sub_le_of_mul hyy hδ2 hylo hy₀lo
  -- θ = α − π/3, sin θ − A
  have hsinθ : sin (α - π / 3) = sin α / 2 - cos α * √3 / 2 := by
    rw [Real.sin_sub, Real.cos_pi_div_three, Real.sin_pi_div_three]; ring
  rw [hs3] at hsinθ
  have hsA : sin (α - π / 3) - A = (sin α - (s3 / 2 - s3 * δ / 3)) / 2 - 2 * s3 / 3 * R := by
    rw [hsinθ, hℓA, hxδ, ← hδdef]; ring
  have hsA' : |sin (α - π / 3) - A| ≤ 32 / 10 * S := by
    rw [hsA]
    have h1 := abs_sub ((sin α - (s3 / 2 - s3 * δ / 3)) / 2) (2 * s3 / 3 * R)
    have h2 : |(sin α - (s3 / 2 - s3 * δ / 3)) / 2| = |sin α - (s3 / 2 - s3 * δ / 3)| / 2 := by
      rw [abs_div]; norm_num
    have h3 : |2 * s3 / 3 * R| = 2 * s3 / 3 * |R| := by
      rw [abs_mul, abs_of_pos (by positivity)]
    have h5 : 2 * s3 / 3 * |R| ≤ 2 * (1733 / 1000) / 3 * (2 * S) :=
      mul_le_mul (by linarith) hR (abs_nonneg _) (by norm_num)
    linarith
  generalize hθdef : α - π / 3 = θ at hsA'
  -- a priori range of θ
  have hαhalf : α ≤ π / 2 := by
    by_contra hc; push Not at hc
    have := Real.cos_nonpos_of_pi_div_two_le_of_le hc.le (by linarith [Real.pi_pos])
    linarith
  have hθabs : |θ| ≤ π / 2 := by
    rw [abs_le, ← hθdef]; constructor <;> linarith [Real.pi_pos]
  have hJ := abs_le_pi_div_two_mul_abs_sin hθabs
  have hAabs : |A| ≤ 1 / 14 :=
    abs_le_of_sq_le_sq (by have : (1 / 14 : ℝ) ^ 2 = 1 / 196 := by norm_num
                           linarith) (by norm_num)
  have hsinθabs : |sin θ| ≤ |A| + 32 / 10 * S := by
    have := abs_sub_abs_le_abs_sub (sin θ) A; linarith
  have hpi1 := Real.pi_lt_d2
  have hθ1 : |θ| ≤ 13 / 100 := by
    have h1 : |sin θ| ≤ 1 / 14 + 32 / 10 * (1 / 400) := by linarith
    have h2 : π / 2 * |sin θ| ≤ (315 / 100) / 2 * (1 / 14 + 32 / 10 * (1 / 400)) :=
      mul_le_mul (by linarith) h1 (abs_nonneg _) (by norm_num)
    norm_num at h2; linarith
  have hθ2 : |θ| ^ 2 ≤ 11 * S := by
    have hs2 : |sin θ| ^ 2 ≤ 41 / 10 * S := by
      have h0' : 0 ≤ |sin θ| := abs_nonneg _
      have hA' : |A| ^ 2 ≤ 2 * S := by rw [sq_abs]; exact hA2
      have : |sin θ| ^ 2 ≤ (|A| + 32 / 10 * S) ^ 2 := pow_le_pow_left₀ h0' hsinθabs 2
      have e : (|A| + 32 / 10 * S) ^ 2 = |A| ^ 2 + 64 / 10 * (|A| * S) + 1024 / 100 * (S * S) := by ring
      have k1 : |A| * S ≤ 1 / 14 * S := mul_le_mul_of_nonneg_right hAabs hS0
      have k2 : S * S ≤ 1 / 400 * S := mul_le_mul_of_nonneg_right hS hS0
      linarith
    have h1 : |θ| ^ 2 ≤ (π / 2 * |sin θ|) ^ 2 := pow_le_pow_left₀ (abs_nonneg _) hJ 2
    have hp2 : (π / 2) ^ 2 ≤ (315 / 200) ^ 2 := pow_le_pow_left₀ (by positivity) (by linarith) 2
    have h2 : (π / 2 * |sin θ|) ^ 2 = (π / 2) ^ 2 * |sin θ| ^ 2 := by ring
    have h3 : (π / 2) ^ 2 * |sin θ| ^ 2 ≤ (315 / 200) ^ 2 * (41 / 10 * S) :=
      mul_le_mul hp2 hs2 (sq_nonneg _) (by positivity)
    linarith
  have hcube : |θ - sin θ| ≤ 1 / 4 * S := by
    have h1 := abs_sub_sin_le θ
    have h2 : |θ| ^ 3 = |θ| * |θ| ^ 2 := by ring
    have h3 : |θ| * |θ| ^ 2 ≤ 13 / 100 * (11 * S) :=
      mul_le_mul hθ1 hθ2 (sq_nonneg _) (by norm_num)
    linarith
  calc |θ - A| = |(θ - sin θ) + (sin θ - A)| := by ring_nf
    _ ≤ |θ - sin θ| + |sin θ - A| := abs_add_le _ _
    _ ≤ 1 / 4 * S + 32 / 10 * S := add_le_add hcube hsA'
    _ ≤ 4 * S := by linarith

/-! ## Lemma 1.1 for chord triangles -/

/-- `‖p − q‖ = ρ(1 + ε_pq)`. -/
theorem norm_eq_of_sideStrain {ρ : ℝ} (hρ : 0 < ρ) (p q : Space) :
    ‖p - q‖ = ρ * (1 + sideStrain ρ p q) := by
  unfold sideStrain; field_simp; ring

/-- Law of cosines in the strain variables: `cos α · 2bc = b² + c² − a²` with `a = 1 + ε_uw`,
`b = 1 + ε_vu`, `c = 1 + ε_vw` and `α = ∠ u v w`. -/
theorem cos_angle_strain {ρ : ℝ} (hρ : 0 < ρ) (u v w : Space) :
    cos (∠ u v w) * (2 * (1 + sideStrain ρ v u) * (1 + sideStrain ρ v w)) =
      (1 + sideStrain ρ v u) ^ 2 + (1 + sideStrain ρ v w) ^ 2 - (1 + sideStrain ρ u w) ^ 2 := by
  have h := EuclideanGeometry.dist_sq_eq_dist_sq_add_dist_sq_sub_two_mul_dist_mul_dist_mul_cos_angle
    u v w
  rw [dist_eq_norm u w, dist_eq_norm u v, dist_eq_norm w v, norm_sub_rev u v, norm_sub_rev w v,
    norm_eq_of_sideStrain hρ, norm_eq_of_sideStrain hρ, norm_eq_of_sideStrain hρ] at h
  have hρ2 : 0 < ρ ^ 2 := by positivity
  apply mul_left_cancel₀ hρ2.ne'
  linear_combination h

/-- **Lemma 1.1(ii), quadratic part.** `|ε| ≤ η₁ ⇒ |Q_v| ≤ 4|ε|²` (L-Eg: `C_s = 5.06` after the
review fix; sharp value NUMERICAL ≈ 1.08). -/
theorem quadRem_le {ρ : ℝ} (hρ : 0 < ρ) {u v w : Space} (h : strainSq ρ u v w ≤ etaS ^ 2) :
    |quadRem ρ u v w| ≤ 4 * strainSq ρ u v w :=
  quad_core h (EuclideanGeometry.angle_nonneg _ _ _) (EuclideanGeometry.angle_le_pi _ _ _)
    (cos_angle_strain hρ u v w)

/-- **Lemma 1.1(ii), linear part.** `|ε| ≤ η₁ ⇒ |α_v − π/3| ≤ 2|ε|` (L-Eg after the review fix:
2.14; sharp value NUMERICAL ≈ 1.46). -/
theorem angle_dev_le {ρ : ℝ} (hρ : 0 < ρ) {u v w : Space} (h : strainSq ρ u v w ≤ etaS ^ 2) :
    |∠ u v w - π / 3| ≤ 2 * √(strainSq ρ u v w) := by
  have hQ := quadRem_le hρ h
  have hη : etaS ^ 2 = 1 / 400 := by unfold etaS; norm_num
  rw [hη] at h
  have hA2 : linA (sideStrain ρ u w) (sideStrain ρ v u) (sideStrain ρ v w) ^ 2 ≤
      2 * strainSq ρ u v w := linA_sq_le
  have hS0 := strainSq_nonneg ρ u v w
  generalize hSdef : strainSq ρ u v w = S at h hQ hA2 hS0 ⊢
  have hs := Real.sq_sqrt hS0
  have hs0 := Real.sqrt_nonneg S
  generalize √S = s at hs hs0 ⊢
  have hs1 : s ≤ 1 / 20 := by nlinarith
  have hA : |linA (sideStrain ρ u w) (sideStrain ρ v u) (sideStrain ρ v w)| ≤ 3 / 2 * s :=
    abs_le_of_sq_le_sq (by nlinarith) (by positivity)
  have e : ∠ u v w - π / 3 = linA (sideStrain ρ u w) (sideStrain ρ v u) (sideStrain ρ v w) +
      quadRem ρ u v w := by unfold quadRem; ring
  rw [e]
  have h4 : 4 * S ≤ 1 / 5 * s := by rw [← hs]; nlinarith
  calc _ ≤ _ := abs_add_le _ _
    _ ≤ 3 / 2 * s + 4 * S := add_le_add hA hQ
    _ ≤ 2 * s := by linarith

/-- **N1 discharged** with `cAng = 2`, `Cs = 4`. -/
theorem angleGood_holds : AngleGoodStatement 2 4 := fun _ hρ _ _ _ h =>
  ⟨angle_dev_le hρ h, quadRem_le hρ h⟩


end SphericalLogEnergy.Strain
