import Mathlib
import LowerBound.S3Sph

/-!
# N2, sharp angle gap (K5)

`sphChordGood_sharp : SphChordGoodStatement (114/1000) (1/5)` (was `3/50`; `tasks/E-in/K5-lean.md`). Same route as
`S3Sph.sphChordGood_holds`; two estimates sharpened:

* `gap_lower_sharp`: `cos α − cos A ≥ 0.109ρ²` (was `3/40`), from `4p² − n(B + C) = A(B + C) − (B − C)²` and
  `B + C ≥ 2p` (`A(B+C)/(16p) ≥ A/8`).
* `angle_gap_sharp`: `cos α ≥ 0.3123` gives `sin α ≤ 0.95`, so `A − α ≥ 0.109ρ²/0.95 − O(ρ⁴) ≥ 0.114ρ²`
  (was `sin α ≤ 1`).

Sharp value (NUMERICAL, interface docstring): `[0.134, 0.155]`. Standard axioms only.
-/

noncomputable section

open Finset Real
open scoped RealInnerProductSpace EuclideanGeometry

namespace SphericalLogEnergy.Strain

open Smale7.ErrorControl.RouteAGL (triAt MemT region)

/-- `cos α − cos A ≥ 0.109ρ²` (variables of `gap_lower`, plus `2p ≤ B + C`). -/
theorem gap_lower_sharp {r p n g B C A : ℝ} (hr : 0 < r) (hr1 : r ≤ 1 / 10000)
    (hp1 : 361 / 400 ≤ p) (hp2 : p ≤ 441 / 400)
    (hB1 : 361 / 400 ≤ B) (hB2 : B ≤ 441 / 400) (hC1 : 361 / 400 ≤ C) (hC2 : C ≤ 441 / 400)
    (hA1 : 361 / 400 ≤ A) (hA2 : A ≤ 441 / 400) (hpsq : p ^ 2 = B * C) (hBC : (B - C) ^ 2 ≤ 1 / 25)
    (h2p : 2 * p ≤ B + C)
    (hn : n = B + C - A) (hgL : p * (1 - r * (B + C) / 8 - (r * (B + C) / 8) ^ 2) ≤ g) :
    109 / 1000 * r ≤ n / (2 * p) - (n / 2 - r * p ^ 2 / 4) / g := by
  have hp0 : 0 < p := by linarith
  have hm0 : 0 ≤ r * (B + C) / 8 := by positivity
  have hm1 : r * (B + C) / 8 ≤ 1 / 1000 := by nlinarith
  have hg0 : 0 < g := lt_of_lt_of_le (mul_pos hp0 (by nlinarith)) hgL
  have hn1 : 7 / 10 ≤ n := by rw [hn]; linarith
  have hn2 : n ≤ 131 / 100 := by rw [hn]; linarith
  have hid : 4 * p ^ 2 - n * (B + C) = A * (B + C) - (B - C) ^ 2 := by rw [hpsq, hn]; ring
  have hAS : 361 / 400 * (2 * p) ≤ A * (B + C) := mul_le_mul hA1 h2p (by linarith) (by linarith)
  have hbr : 0 ≤ p ^ 2 / 2 - 218 / 1000 * p * (1 - r * (B + C) / 8 - (r * (B + C) / 8) ^ 2)
      - n * (B + C) * (1 + r * (B + C) / 8) / 8 := by
    have h1 : n * (B + C) * (r * (B + C) / 8) ≤ 131 / 100 * 3 * (1 / 1000) := by
      have h3 : n * (B + C) ≤ 131 / 100 * 3 :=
        mul_le_mul hn2 (by linarith) (by linarith) (by norm_num)
      exact mul_le_mul h3 hm1 hm0 (by norm_num)
    have h2 : 218 / 1000 * p * (1 - r * (B + C) / 8 - (r * (B + C) / 8) ^ 2) ≤ 218 / 1000 * p := by
      have : 0 ≤ r * (B + C) / 8 + (r * (B + C) / 8) ^ 2 := by positivity
      nlinarith
    have e : n * (B + C) * (1 + r * (B + C) / 8) / 8 =
        n * (B + C) / 8 + n * (B + C) * (r * (B + C) / 8) / 8 := by ring
    nlinarith
  have hkey : p * n - r * p ^ 3 / 2 ≤
      p * (1 - r * (B + C) / 8 - (r * (B + C) / 8) ^ 2) * (n - 218 / 1000 * r * p) := by
    have e : p * (1 - r * (B + C) / 8 - (r * (B + C) / 8) ^ 2) * (n - 218 / 1000 * r * p)
        - (p * n - r * p ^ 3 / 2) = p * r * (p ^ 2 / 2 - 218 / 1000 * p * (1 - r * (B + C) / 8
          - (r * (B + C) / 8) ^ 2) - n * (B + C) * (1 + r * (B + C) / 8) / 8) := by ring
    have := mul_nonneg (mul_nonneg hp0.le hr.le) hbr
    linarith
  have hcoef : 0 ≤ n - 218 / 1000 * r * p := by nlinarith
  have h3 := hkey.trans (mul_le_mul_of_nonneg_right hgL hcoef)
  rw [div_sub_div _ _ (by positivity) hg0.ne', le_div_iff₀ (by positivity)]
  linarith

/-- Box bounds, sharp: `cos α ≥ 0.3123` and `cos α − cos A ≥ 0.109ρ²` (normalised variables). -/
theorem cos_gap_norm_sharp {ρ α β γ g : ℝ} (hρ : 0 < ρ) (hρ1 : ρ ≤ 1 / 100)
    (hα1 : 19 / 20 ≤ α) (hα2 : α ≤ 21 / 20) (hβ1 : 19 / 20 ≤ β) (hβ2 : β ≤ 21 / 20)
    (hγ1 : 19 / 20 ≤ γ) (hγ2 : γ ≤ 21 / 20) (hg : 0 ≤ g)
    (hg2 : g ^ 2 = β ^ 2 * γ ^ 2 * (1 - ρ ^ 2 * β ^ 2 / 4) * (1 - ρ ^ 2 * γ ^ 2 / 4)) :
    3123 / 10000 ≤ (β ^ 2 + γ ^ 2 - α ^ 2) / (2 * (β * γ)) ∧
    109 / 1000 * ρ ^ 2 ≤ (β ^ 2 + γ ^ 2 - α ^ 2) / (2 * (β * γ)) -
        ((β ^ 2 + γ ^ 2 - α ^ 2) / 2 - ρ ^ 2 * (β * γ) ^ 2 / 4) / g := by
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
  have h2p : 2 * (β * γ) ≤ β ^ 2 + γ ^ 2 := by nlinarith [sq_nonneg (β - γ)]
  have hBC : (β ^ 2 - γ ^ 2) ^ 2 ≤ 1 / 25 := by
    have h := sq_le_sq' (show -(1 / 5 : ℝ) ≤ β ^ 2 - γ ^ 2 by linarith)
      (show β ^ 2 - γ ^ 2 ≤ 1 / 5 by linarith)
    norm_num at h ⊢; linarith
  have hg2' : g ^ 2 = (β * γ) ^ 2 * ((1 - ρ ^ 2 * β ^ 2 / 4) * (1 - ρ ^ 2 * γ ^ 2 / 4)) := by
    rw [hg2]; ring
  obtain ⟨hgL, -⟩ := g_bounds hr0 hr1 hp0 hB1 hB2 hC1 hC2 hg hg2'
  refine ⟨?_, gap_lower_sharp hr0 hr1 hp1 hp2 hB1 hB2 hC1 hC2 hA1 hA2 hpsq hBC h2p rfl hgL⟩
  rw [le_div_iff₀ (by positivity)]
  nlinarith

/-- From the sharp cosine gap to the angle gap: `cos α ≥ 0.3123` gives `sin α ≤ 0.95`, so
`A − α ≥ 0.114ρ²`. -/
theorem angle_gap_sharp {ρ α A : ℝ} (hρ : 0 < ρ) (hρ1 : ρ ≤ 1 / 100) (hα0 : 0 ≤ α) (hαπ : α ≤ π)
    (hA0 : 0 ≤ A) (hc0 : 3123 / 10000 ≤ cos α) (hX1 : 109 / 1000 * ρ ^ 2 ≤ cos α - cos A) :
    114 / 1000 * ρ ^ 2 ≤ A - α := by
  have hρ2 : ρ ^ 2 ≤ 1 / 10000 := by nlinarith
  have hρ2' : 0 < ρ ^ 2 := by positivity
  have hsα0 : 0 ≤ sin α := Real.sin_nonneg_of_nonneg_of_le_pi hα0 hαπ
  have hsα : sin α ≤ 95 / 100 := by
    have h := Real.sin_sq_add_cos_sq α
    have : sin α ^ 2 ≤ (95 / 100) ^ 2 := by nlinarith
    exact (pow_le_pow_iff_left₀ hsα0 (by norm_num) (by norm_num)).1 this
  have hc1 : cos α ≤ 1 := Real.cos_le_one α
  have hαπ2 : α ≤ π / 2 := by
    by_contra hc
    push Not at hc
    have := Real.cos_neg_of_pi_div_two_lt_of_lt hc (by linarith [Real.pi_pos])
    linarith
  by_contra h
  push Not at h
  set h' := 114 / 1000 * ρ ^ 2 with hh'
  have hh0 : 0 ≤ h' := by positivity
  have hA : A < α + h' := by linarith
  have hle : α + h' ≤ π := by have := Real.pi_gt_three; nlinarith
  have hcos := (Real.cos_lt_cos_of_nonneg_of_le_pi hA0 hle hA).le
  rw [Real.cos_add] at hcos
  have c1 : 1 - h' ^ 2 / 2 ≤ cos h' := Real.one_sub_sq_div_two_le_cos
  have s1 : sin h' ≤ h' := Real.sin_le hh0
  have s0 : 0 ≤ sin h' := Real.sin_nonneg_of_nonneg_of_le_pi hh0 (by nlinarith [Real.pi_gt_three])
  have hc0' : 0 ≤ cos α := by linarith
  have t1 : cos α * (1 - h' ^ 2 / 2) ≤ cos α * cos h' := mul_le_mul_of_nonneg_left c1 hc0'
  have t2 : sin α * sin h' ≤ 95 / 100 * h' := mul_le_mul hsα s1 s0 (by norm_num)
  have t3 : cos α * (h' ^ 2 / 2) ≤ 1 * (h' ^ 2 / 2) :=
    mul_le_mul_of_nonneg_right hc1 (by positivity)
  have t4 : h' ^ 2 / 2 ≤ 1 / 10000 * ρ ^ 2 := by rw [hh']; nlinarith
  nlinarith

/-- **Vertex bound.** Unit vectors `u, x, w` whose chord triangle has all three sides within 5 % of
`ρ ≤ 1/100`: `(3/50)ρ² ≤ A − α ≤ (1/5)ρ²` at the vertex `x`. -/
theorem sph_sub_chord_vec_sharp {ρ : ℝ} {u x w : Space} (hu : ‖u‖ = 1) (hx : ‖x‖ = 1) (hw : ‖w‖ = 1)
    (hρ : 0 < ρ) (hρ1 : ρ ≤ 1 / 100) (hb : |‖u - x‖ / ρ - 1| ≤ 1 / 20)
    (hc : |‖w - x‖ / ρ - 1| ≤ 1 / 20) (ha : |‖u - w‖ / ρ - 1| ≤ 1 / 20) :
    114 / 1000 * ρ ^ 2 ≤ sphAngle u x w - ∠ u x w ∧ sphAngle u x w - ∠ u x w ≤ 1 / 5 * ρ ^ 2 := by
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
  obtain ⟨k0, k2⟩ := cos_gap_norm_sharp (α := α) (β := β) (γ := γ) hρ hρ1 (by linarith) (by linarith)
    (by linarith) (by linarith) (by linarith) (by linarith) hg0 hg2
  rw [← hcα, ← hcA] at *
  have hup := (angle_gap hρ hρ1 (EuclideanGeometry.angle_nonneg _ _ _) (EuclideanGeometry.angle_le_pi _ _ _)
    (InnerProductGeometry.angle_nonneg _ _) (InnerProductGeometry.angle_le_pi _ _) h0 h1 h2 h3).2
  exact ⟨angle_gap_sharp hρ hρ1 (EuclideanGeometry.angle_nonneg _ _ _) (EuclideanGeometry.angle_le_pi _ _ _)
    (InnerProductGeometry.angle_nonneg _ _) k0 k2, hup⟩

/-- **N2, sharp: `SphChordGoodStatement (0.114) (1/5)`** (K5; was `3/50`). -/
theorem sphChordGood_sharp : SphChordGoodStatement (114 / 1000) (1 / 5) := by
  intro N Z hZ hρ t ht hgood v hv
  have hρ0 : 0 < rho0 N := rho0_pos (by have := hZ.1; omega)
  obtain ⟨h12, h23⟩ := mem_T_lt ht
  obtain ⟨e12, e23, e13⟩ := good_eps hgood
  have hu := hZ.2.1
  unfold eps at e12 e23 e13
  rcases hv with rfl | rfl | rfl
  · unfold sphAngleAt chordAngleAt
    rw [oppPair_fst]
    exact sph_sub_chord_vec_sharp (hu _) (hu _) (hu _) hρ0 hρ (by rwa [norm_sub_rev])
      (by rwa [norm_sub_rev]) e23
  · unfold sphAngleAt chordAngleAt
    rw [oppPair_snd h12.ne']
    exact sph_sub_chord_vec_sharp (hu _) (hu _) (hu _) hρ0 hρ e12 (by rwa [norm_sub_rev]) e13
  · unfold sphAngleAt chordAngleAt
    rw [oppPair_thd (h12.trans h23).ne' h23.ne']
    exact sph_sub_chord_vec_sharp (hu _) (hu _) (hu _) hρ0 hρ e13 e23 e12

end SphericalLogEnergy.Strain
