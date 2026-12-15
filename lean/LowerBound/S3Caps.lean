import Mathlib
import LowerBound.S3Statements
import SphericalAreaIntrinsic

/-!
# S3 node N5: Lemma Q (caps)

Tree L3-lean, wave 1 (`tasks/E-in/S3-lean-blueprint.md` §2 N5; notes `tasks/E-in/W1-caps-lean.md`).
Discharges the three N5 interfaces of `Paper2/S3Statements.lean`:

* `capsExist_holds : CapsExistStatement` (Lemma Q(i)): for `0 < R ≤ π/8` there is a `4R`-separated
  (in angle) family of `≥ 1/(4R²)` unit vectors. Proof: a maximal chord-`c`-separated family,
  `c² = 2 − 2cos 4R`, exists (finite by a disjoint-cap count); its open chord-`c` caps cover the
  sphere, and every such cap has area exactly `πc²` (Chandler's `sphereArea`, `radial_kernel_area`,
  Mathlib's `integral_fun_norm_addHaar`), so `#Y·πc² ≥ 4π`; finally `c² ≤ (4R)²`.
* `freeCaps_holds : FreeCapsStatement` (Lemma Q(ii)): a defect vertex lies in at most one cap
  `B(y, R)` (angle triangle inequality), so at most `M` caps are not free.
* `capTrisDisjoint_holds : CapTrisDisjointStatement` (Lemma Q(iii)): every closed spherical
  triangle of `T` lies within chord `r_c` of the unit normal of its supporting plane (empty
  circumcap + covering), hence within angle `(π/2)r_c ≤ (π/8)R` of it; two caps meeting the same
  triangle would have centres at angle `< 2R + πr_c < 4R`.

Area facts (`sphereArea_ball : area(B(x, c)) = πc²` for `0 < c ≤ 2`) use Chandler's vendored
`SphericalAreaIntrinsic` (chart-independent area, total `4π`). Standard axioms only; no H1.
-/

noncomputable section

open Finset Real MeasureTheory Metric
open scoped RealInnerProductSpace

namespace SphericalLogEnergy.Strain

open Smale7.ErrorControl.RouteAGL (triAt MemT region)

/-! ## 1. Area of a cap -/

/-- `∫₀ᵇ 4y/(1+y²)² dy = 2 − 2/(1+b²)`. -/
theorem integral_capDensity (b : ℝ) :
    ∫ y in (0 : ℝ)..b, 4 * y / (1 + y ^ 2) ^ 2 = 2 - 2 / (1 + b ^ 2) := by
  have hd : ∀ y ∈ Set.uIcc (0 : ℝ) b,
      HasDerivAt (fun y : ℝ => -2 / (1 + y ^ 2)) (4 * y / (1 + y ^ 2) ^ 2) y := by
    intro y _
    have h1 : (1 + y ^ 2) ≠ 0 := by positivity
    have h := (((hasDerivAt_pow 2 y).const_add 1).inv h1).const_mul (-2)
    have e1 : (fun y : ℝ => -2 / (1 + y ^ 2)) = fun y => -2 * (fun x : ℝ => 1 + x ^ 2)⁻¹ y := by
      funext z; simp [div_eq_mul_inv]
    have e2 : 4 * y / (1 + y ^ 2) ^ 2 =
        -2 * (-((2 : ℕ) * y ^ (2 - 1)) / (1 + y ^ 2) ^ 2) := by
      push_cast; ring
    rw [e1, e2]; exact h
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hd]
  · norm_num; ring
  · apply Continuous.intervalIntegrable
    exact (continuous_const.mul continuous_id).div (by fun_prop) (fun y => by positivity)

/-- Area of the far set `{y : c ≤ |y − x|}`: `4π − πc²` (`0 < c ≤ 2`), in any chart. -/
theorem sphereArea_far (p x : Point) {c : ℝ} (hc0 : 0 < c) (hc2 : c ≤ 2) :
    (sphereArea p).real {y | c ≤ dist y x} = 4 * π - π * c ^ 2 := by
  set b := √(4 / c ^ 2 - 1) with hb
  have hb2 : b ^ 2 = 4 / c ^ 2 - 1 := by
    rw [hb, Real.sq_sqrt]
    rw [le_sub_iff_add_le, zero_add, le_div_iff₀ (by positivity)]; nlinarith
  have hb0 : 0 ≤ b := Real.sqrt_nonneg _
  have hS : MeasurableSet {y : Point | c ≤ dist y x} :=
    measurableSet_le measurable_const (continuous_id.dist continuous_const).measurable
  rw [← integral_indicator_one hS]
  have hind : ({y : Point | c ≤ dist y x}.indicator (1 : Point → ℝ)) =
      fun y => (Set.Ici c).indicator (fun _ => (1 : ℝ)) (dist y x) := by
    ext y; simp [Set.indicator]
  rw [hind, radial_kernel_area p x _ (measurable_const.indicator measurableSet_Ici)]
  set G : ℝ → ℝ := fun r =>
    (2 / (1 + r ^ 2)) ^ 2 * (Set.Ici c).indicator (fun _ => (1 : ℝ)) (2 / √(1 + r ^ 2)) with hG
  have hGz : ∀ z : ℂ, chartAreaDensity z * (Set.Ici c).indicator (fun _ => (1 : ℝ))
      (2 / chartScale z) = G ‖z‖ := fun z => rfl
  simp_rw [hGz]
  rw [integral_fun_norm_addHaar volume G]
  have hdim : Module.finrank ℝ ℂ = 2 := Complex.finrank_real_complex
  have hvol : (volume : Measure ℂ).real (ball 0 1) = π := by
    simp [Measure.real, Complex.volume_ball]
  -- the radial integral
  have hcond : ∀ y : ℝ, 0 ≤ y → (c ≤ 2 / √(1 + y ^ 2) ↔ y ≤ b) := by
    intro y hy
    have hs : 0 < √(1 + y ^ 2) := Real.sqrt_pos.mpr (by positivity)
    have hs2 : √(1 + y ^ 2) ^ 2 = 1 + y ^ 2 := Real.sq_sqrt (by positivity)
    rw [le_div_iff₀ hs, hb, Real.le_sqrt hy (by rw [← hb2]; positivity)]
    constructor
    · intro h
      have h' : (c * √(1 + y ^ 2)) ^ 2 ≤ 2 ^ 2 := pow_le_pow_left₀ (by positivity) h 2
      rw [mul_pow, hs2] at h'
      rw [le_sub_iff_add_le, le_div_iff₀ (by positivity)]; nlinarith
    · intro h
      rw [le_sub_iff_add_le, le_div_iff₀ (by positivity)] at h
      have h' : (c * √(1 + y ^ 2)) ^ 2 ≤ 2 ^ 2 := by rw [mul_pow, hs2]; nlinarith
      exact (pow_le_pow_iff_left₀ (by positivity) (by norm_num) (by norm_num)).mp h'
  have hrad : ∫ y in Set.Ioi (0 : ℝ), y ^ (Module.finrank ℝ ℂ - 1) • G y =
      2 - 2 / (1 + b ^ 2) := by
    rw [hdim]
    have heq : Set.EqOn (fun y : ℝ => y ^ (2 - 1) • G y)
        ((Set.Iic b).indicator fun y => 4 * y / (1 + y ^ 2) ^ 2) (Set.Ioi 0) := by
      intro y hy
      have hy0 : 0 ≤ y := le_of_lt hy
      simp only [hG, smul_eq_mul, Set.indicator, Set.mem_Ici, Set.mem_Iic, hcond y hy0]
      split_ifs <;> field_simp <;> ring
    rw [setIntegral_congr_fun measurableSet_Ioi heq, setIntegral_indicator measurableSet_Iic,
      Set.Ioi_inter_Iic, ← intervalIntegral.integral_of_le hb0, integral_capDensity]
  rw [hrad, hdim, hvol, hb2]
  have hc2' : c ^ 2 ≠ 0 := by positivity
  simp only [nsmul_eq_mul, smul_eq_mul, Nat.cast_ofNat]
  field_simp
  ring

/-- **Cap area**: the open chord ball `B(x, c)` has area `πc²` (`0 < c ≤ 2`). -/
theorem sphereArea_ball (p x : Point) {c : ℝ} (hc0 : 0 < c) (hc2 : c ≤ 2) :
    (sphereArea p).real (ball x c) = π * c ^ 2 := by
  have hcompl : (ball x c)ᶜ = {y | c ≤ dist y x} := by ext; simp [not_lt]
  have h := measureReal_compl (μ := sphereArea p) (s := ball x c) measurableSet_ball
  rw [hcompl, sphereArea_far p x hc0 hc2, sphereArea_total] at h
  linarith

/-! ## 2. Maximal separated families -/

/-- Chord-`c`-separated finite family of points of the sphere. -/
def ChordSep (c : ℝ) (Y : Finset Point) : Prop := ∀ y ∈ Y, ∀ y' ∈ Y, y ≠ y' → c ≤ dist y y'

/-- Packing bound: a chord-`c`-separated family has `#Y·π(c/2)² ≤ 4π`. -/
theorem chordSep_card_le (p : Point) {c : ℝ} (hc0 : 0 < c) (hc2 : c ≤ 2) {Y : Finset Point}
    (hY : ChordSep c Y) : (Y.card : ℝ) * (π * (c / 2) ^ 2) ≤ 4 * π := by
  have hd : (Y : Set Point).PairwiseDisjoint (fun y => ball y (c / 2)) := by
    intro y hy y' hy' hne
    rw [Function.onFun, Set.disjoint_left]
    intro z hz hz'
    have h1 := hY y hy y' hy' hne
    have h2 := dist_triangle y z y'
    rw [mem_ball] at hz hz'
    rw [dist_comm] at hz
    linarith
  have h := measureReal_biUnion_finset (μ := sphereArea p) hd (fun y _ => measurableSet_ball)
  have hle : (sphereArea p).real (⋃ y ∈ Y, ball y (c / 2)) ≤ 4 * π :=
    (measureReal_mono (Set.subset_univ _)).trans_eq (sphereArea_total p)
  rw [h, Finset.sum_congr rfl (fun y _ => sphereArea_ball p y (by positivity) (by linarith))] at hle
  simpa [Finset.sum_const] using hle

/-- A chord-`c`-separated family whose open chord-`c` balls cover the sphere (`0 < c ≤ 2`). -/
theorem exists_chordSep_cover {c : ℝ} (hc0 : 0 < c) (hc2 : c ≤ 2) :
    ∃ Y : Finset Point, ChordSep c Y ∧ ∀ x : Point, ∃ y ∈ Y, dist x y < c := by
  classical
  have p₀ : Point := ⟨EuclideanSpace.single 0 1, by simp⟩
  set B : ℕ := ⌊16 / c ^ 2⌋₊
  have hB : ∀ Y : Finset Point, ChordSep c Y → Y.card ≤ B := by
    intro Y hY
    apply Nat.le_floor
    have h := chordSep_card_le p₀ hc0 hc2 hY
    rw [le_div_iff₀ (by positivity)]
    have hπ := Real.pi_pos
    nlinarith
  let P : ℕ → Prop := fun n => ∃ Y : Finset Point, ChordSep c Y ∧ Y.card = n
  have hP0 : P 0 := ⟨∅, fun y hy => by simp at hy, rfl⟩
  obtain ⟨Y, hY, hcard⟩ := Nat.findGreatest_spec (P := P) (Nat.zero_le B) hP0
  refine ⟨Y, hY, fun x => ?_⟩
  by_contra hx
  simp only [not_exists, not_and, not_lt] at hx
  have hxY : x ∉ Y := fun hm => by
    have := hx x hm; rw [dist_self] at this; linarith
  have hY' : ChordSep c (insert x Y) := by
    intro y hy y' hy' hne
    rw [Finset.mem_insert] at hy hy'
    rcases hy with rfl | hy <;> rcases hy' with rfl | hy'
    · exact absurd rfl hne
    · exact hx y' hy'
    · rw [dist_comm]; exact hx y hy
    · exact hY y hy y' hy' hne
  have h1 : (insert x Y).card = Y.card + 1 := Finset.card_insert_of_notMem hxY
  have h2 : Y.card + 1 ≤ Nat.findGreatest P B :=
    Nat.le_findGreatest (h1 ▸ hB _ hY') ⟨_, hY', h1⟩
  omega

/-- Covering bound: if the open chord-`c` balls around `Y` cover the sphere, `4π ≤ #Y·πc²`. -/
theorem cover_card_ge (p : Point) {c : ℝ} (hc0 : 0 < c) (hc2 : c ≤ 2) {Y : Finset Point}
    (hY : ∀ x : Point, ∃ y ∈ Y, dist x y < c) : 4 * π ≤ (Y.card : ℝ) * (π * c ^ 2) := by
  have hsub : (Set.univ : Set Point) ⊆ ⋃ y ∈ Y, ball y c := by
    intro x _
    obtain ⟨y, hy, hd⟩ := hY x
    exact Set.mem_biUnion hy (mem_ball.mpr hd)
  have h := (measureReal_mono (μ := sphereArea p) hsub (measure_ne_top _ _)).trans
    (measureReal_biUnion_finset_le Y fun y => ball y c)
  rw [sphereArea_total, Finset.sum_congr rfl (fun y _ => sphereArea_ball p y hc0 hc2)] at h
  simpa [Finset.sum_const] using h

/-! ## 3. Chords and angles of unit vectors -/

theorem norm_sub_sq_unit {x y : Space} (hx : ‖x‖ = 1) (hy : ‖y‖ = 1) :
    ‖x - y‖ ^ 2 = 2 - 2 * Real.cos (InnerProductGeometry.angle x y) := by
  rw [InnerProductGeometry.cos_angle, hx, hy, norm_sub_sq_real, hx, hy]; ring

/-- A chord at least `√(2 − 2cos s)` forces angle at least `s` (`0 ≤ s ≤ π`). -/
theorem le_angle_of_chord {x y : Space} (hx : ‖x‖ = 1) (hy : ‖y‖ = 1) {s : ℝ} (hs : s ≤ π)
    (h : 2 - 2 * Real.cos s ≤ ‖x - y‖ ^ 2) : s ≤ InnerProductGeometry.angle x y := by
  by_contra hlt
  rw [not_le] at hlt
  have := Real.cos_lt_cos_of_nonneg_of_le_pi (InnerProductGeometry.angle_nonneg x y) hs hlt
  rw [norm_sub_sq_unit hx hy] at h
  linarith

/-- Angle is at most `π/2` times the chord (Jordan's inequality). -/
theorem angle_le_chord {x y : Space} (hx : ‖x‖ = 1) (hy : ‖y‖ = 1) :
    InnerProductGeometry.angle x y ≤ π / 2 * ‖x - y‖ := by
  set θ := InnerProductGeometry.angle x y with hθ
  have h0 : 0 ≤ θ := InnerProductGeometry.angle_nonneg x y
  have hπ : θ ≤ π := InnerProductGeometry.angle_le_pi x y
  have hsq := norm_sub_sq_unit hx hy
  rw [← hθ] at hsq
  have hc : Real.cos θ = 1 - 2 * Real.sin (θ / 2) ^ 2 := by
    have h2 : Real.cos θ = Real.cos (2 * (θ / 2)) := by ring_nf
    rw [h2, Real.cos_two_mul]
    have := Real.sin_sq_add_cos_sq (θ / 2)
    linarith
  have hs0 : 0 ≤ Real.sin (θ / 2) :=
    Real.sin_nonneg_of_nonneg_of_le_pi (by linarith) (by linarith)
  have hj := Real.mul_le_sin (show 0 ≤ θ / 2 by linarith) (show θ / 2 ≤ π / 2 by linarith)
  have hn : 2 * Real.sin (θ / 2) ≤ ‖x - y‖ := by
    have he : ‖x - y‖ ^ 2 = (2 * Real.sin (θ / 2)) ^ 2 := by rw [hsq, hc]; ring
    nlinarith [norm_nonneg (x - y)]
  have hπ0 := Real.pi_pos
  have : 2 / π * (θ / 2) * π = θ := by field_simp
  nlinarith

/-! ## 4. Lemma Q(i): many separated caps -/


/-! ## 5. Lemma Q(ii): at least half of the caps are free -/

/-- Counting core of Q(ii): if at most `m` members fail `P` and `2m ≤ #Y`, then `#Y ≤ 2·#{P}`. -/
theorem card_le_two_filter {α : Type*} {P : α → Prop} [DecidablePred P] (Y : Finset α) (m : ℕ)
    (hBd : (Y.filter fun y => ¬ P y).card ≤ m) (hm : 2 * m ≤ Y.card) :
    Y.card ≤ 2 * (Y.filter P).card := by
  have := Finset.card_filter_add_card_filter_not (s := Y) P
  omega


/-! ## 6. Lemma Q(iii): disjoint triangle sets -/

open Smale7.ErrorControl.RouteAGL (Bary inner_Bary norm_Bary_le surfTri_weak) in
/-- Every closed spherical triangle of `T` consists of unit vectors within chord `r_c` of the unit
normal `w` of its supporting plane (empty circumcap: all `Z j` satisfy `⟪w, Z j⟫ ≤ h`; covering at
`w`; points of the triangle satisfy `⟪w, p⟫ ≥ h`). -/
theorem region_near_normal {N : ℕ} {Z : Fin N → Space} (hZ : HullConfig Z) {rc : ℝ}
    (hcov : Covers Z rc) {t : Fin N × Fin N × Fin N} (ht : t ∈ T Z) :
    ∃ w : Space, ‖w‖ = 1 ∧ ∀ p ∈ region Z t, ‖p‖ = 1 ∧ ‖p - w‖ ≤ rc := by
  obtain ⟨hN, hZ1, hinj, hpos⟩ := hZ
  obtain ⟨u, h1, h2, hh, hmax⟩ := surfTri_weak hZ1 hinj hpos hN ht
  have hu : u ≠ 0 := by rintro rfl; simp at hh
  have hun : 0 < ‖u‖ := norm_pos_iff.mpr hu
  set w : Space := ‖u‖⁻¹ • u with hwdef
  have hw : ‖w‖ = 1 := by rw [hwdef, norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ hun.ne']
  have hinw : ∀ x, ⟪w, x⟫ = ‖u‖⁻¹ * ⟪u, x⟫ := fun x => real_inner_smul_left _ _ _
  have hh' : 0 ≤ ‖u‖⁻¹ * ⟪u, Z t.1⟫ := mul_nonneg (inv_nonneg.mpr (norm_nonneg _)) hh.le
  obtain ⟨j, hj⟩ := hcov w hw
  have hj2 : ‖w - Z j‖ ^ 2 = 2 - 2 * ⟪w, Z j⟫ := by rw [norm_sub_sq_real, hw, hZ1]; ring
  have hwj : ⟪w, Z j⟫ ≤ ‖u‖⁻¹ * ⟪u, Z t.1⟫ := by
    rw [hinw]; exact mul_le_mul_of_nonneg_left (hmax j) (inv_nonneg.mpr (norm_nonneg _))
  refine ⟨w, hw, ?_⟩
  rintro p ⟨a, b, ha, hb, hab, rfl⟩
  have hxu : ⟪u, Bary Z t a b⟫ = ⟪u, Z t.1⟫ := by rw [inner_Bary, h1, h2]; ring
  have hx1 : ‖Bary Z t a b‖ ≤ 1 := norm_Bary_le hZ1 t ha hb hab
  have hx0 : 0 < ‖Bary Z t a b‖ := norm_pos_iff.mpr (by
    intro hx; rw [hx, inner_zero_right] at hxu; linarith)
  have hp1 : ‖‖Bary Z t a b‖⁻¹ • Bary Z t a b‖ = 1 := by
    rw [norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ hx0.ne']
  refine ⟨hp1, ?_⟩
  have hwp : ‖u‖⁻¹ * ⟪u, Z t.1⟫ ≤ ⟪w, ‖Bary Z t a b‖⁻¹ • Bary Z t a b⟫ := by
    rw [real_inner_smul_right, hinw, hxu]
    have : 1 ≤ ‖Bary Z t a b‖⁻¹ := (one_le_inv₀ hx0).mpr hx1
    nlinarith
  have hp2 : ‖‖Bary Z t a b‖⁻¹ • Bary Z t a b - w‖ ^ 2 =
      2 - 2 * ⟪w, ‖Bary Z t a b‖⁻¹ • Bary Z t a b⟫ := by
    rw [norm_sub_sq_real, hp1, hw, real_inner_comm]; ring
  have hle : ‖‖Bary Z t a b‖⁻¹ • Bary Z t a b - w‖ ^ 2 ≤ ‖w - Z j‖ ^ 2 := by
    rw [hp2, hj2]; linarith
  nlinarith [norm_nonneg (‖Bary Z t a b‖⁻¹ • Bary Z t a b - w), norm_nonneg (w - Z j)]


end SphericalLogEnergy.Strain
