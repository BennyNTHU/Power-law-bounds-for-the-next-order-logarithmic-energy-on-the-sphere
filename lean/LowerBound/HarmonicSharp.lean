import SphericalSectorFields

/-!
# Sharper bounds on the lattice-harmonic part of the theta potential

K-audit §5.2 step 5 (notes `tasks/E-in/K2b-lean.md` §4). Chandler bounds every term of the harmonic series
`h(z) = Σ_k λ_{6(k+1)} z^{6(k+1)}` through `n|λ_n| c^n ≤ 26·27^{-(k+1)}` (`weighted_harmonic_bound`, from the coarse
lattice-sum bound `latticeHarmonic_bound`). The leading coefficient is enclosed sharply in Chandler's own archive
(`lattice_harmonics_enclosed 0`: `λ₆ ∈ [0.63469, 0.63470]`), so the first weight is `6λ₆c⁶ ≤ 0.2172` instead of
`26/27 = 0.963`; the tail stays Chandler's. All weighted sums drop by a factor ≈ 3.9 (value, slope) and ≈ 4.2
(curvature). Vendored files are not modified; the proofs are copies of Chandler's with the new weights.

Main results (namespace `SphericalLogEnergy.MetricBudget`), `K := 0.2172 + 1/27`:
* `harmonicField_norm_sharp` : `‖h z‖ ≤ K/6` on `‖z‖ ≤ c` (Chandler: `1/6`);
* `harmonicSlope_norm_sharp` : `‖h′ z‖ ≤ K/c` (Chandler: `1/c`);
* `harmonicSlope_lipschitz_sharp` : `‖h′ z − h′ w‖ ≤ 4.03 ‖z − w‖` (Chandler: `17`);
* `harmonics_value_bound_sharp` : `|harmonics r u w| ≤ 0.368` (Chandler: `11/6`);
* `harmonics_curve_slope_sharp` : `|v| ≤ K(8.68|dr| + (6w/π)|r||da|)/c` (Chandler: `(11|dr| + (6w/π)|r||da|)/c`).
-/

noncomputable section
open Set Real Filter MeasureTheory Metric
open scoped Topology
namespace SphericalLogEnergy.MetricBudget
open SphericalLogEnergy SphericalLogEnergy.Sector Triangular

private theorem clip_pos_h : 0 < clipRadius := by linarith [radius_enclosure.1]

/-- Sharp enclosure of the leading lattice harmonic (Chandler's archive). -/
theorem latticeHarmonic6_abs : |latticeHarmonic 6| ≤ 0.6347 := by
  have h1 := (lattice_harmonics_enclosed (0:Fin 12)).1
  have h2 := (lattice_harmonics_enclosed (0:Fin 12)).2
  change ((5716795496353103/9007199254740992:ℚ):ℝ) ≤ latticeHarmonic 6 at h1
  change latticeHarmonic 6 ≤ ((5716795496353107/9007199254740992:ℚ):ℝ) at h2
  push_cast at h1 h2
  rw [abs_le]; constructor <;> linarith

/-- The new weights: `0.2172` for the leading term, Chandler's `26·27^{-(j+1)}` for the others. -/
def harmonicWeight (j : ℕ) : ℝ := if j = 0 then 0.2172 else 26*(1/27:ℝ)^(j+1)

/-- The weighted-sum constant `K = Σ_j harmonicWeight j = 0.2172 + 1/27`. -/
def harmonicK : ℝ := 0.2172 + 1/27


theorem hasSum_harmonicWeight : HasSum harmonicWeight harmonicK := by
  have hg := (hasSum_geometric_of_lt_one (by norm_num : (0:ℝ) ≤ 1/27) (by norm_num : (1/27:ℝ)<1)).mul_left
    (26/27:ℝ)
  have hi := hasSum_ite_eq (0:ℕ) (26/27 - 0.2172 : ℝ)
  have hval : harmonicK = 26/27*(1-1/27:ℝ)⁻¹ - (26/27 - 0.2172) := by unfold harmonicK; norm_num
  have hfun : harmonicWeight = fun b => 26/27*(1/27:ℝ)^b - (if b = 0 then 26/27 - 0.2172 else 0) := by
    funext j
    unfold harmonicWeight
    by_cases hj : j = 0
    · subst hj; norm_num
    · simp only [hj, if_false, sub_zero]; rw [pow_succ]; ring
  rw [hval, hfun]
  exact hg.sub hi

theorem weighted_harmonic_bound_sharp (j : ℕ) {r : ℝ} (hr : 0 ≤ r) (hR : r ≤ clipRadius) :
    |(6*(j+1):ℕ)*latticeHarmonic (6*(j+1))*r^(6*(j+1))| ≤ harmonicWeight j := by
  unfold harmonicWeight
  split_ifs with hj
  · subst hj
    norm_num
    rw [abs_of_nonneg hr]
    have h6 : r^6 ≤ clipRadius^6 := pow_le_pow_left₀ hr hR 6
    have hc6 : clipRadius^6 ≤ 0.38490017945975052^3 := by
      rw [show clipRadius^6 = (clipRadius^2)^3 by ring, clipRadius_sq]
      exact pow_le_pow_left₀ (by linarith [radiusSq_bounds.1]) radiusSq_bounds.2.le 3
    have hl := latticeHarmonic6_abs
    have := mul_le_mul hl (h6.trans hc6) (pow_nonneg hr 6) (by norm_num)
    nlinarith
  · exact weighted_harmonic_bound j hr hR

theorem harmonicField_norm_sharp {z : ℂ} (hz : ‖z‖ ≤ clipRadius) : ‖harmonicField z‖ ≤ harmonicK/6 := by
  have hs : HasSum (fun j => harmonicWeight j/6) (harmonicK/6) := hasSum_harmonicWeight.div_const 6
  apply (complexHarmonic_summable hz).hasSum.norm_le_of_bounded hs
  intro k
  let n := 6*(k+1)
  have h := weighted_harmonic_bound_sharp k (norm_nonneg z) hz
  change |((n:ℝ)*latticeHarmonic n)*‖z‖^n| ≤ _ at h
  rw [mul_assoc,abs_mul,abs_of_nonneg (Nat.cast_nonneg _),abs_mul,abs_of_nonneg (pow_nonneg (norm_nonneg _) _)] at h
  have hn : (6:ℝ) ≤ n := by exact_mod_cast (show 6 ≤ n by dsimp [n]; omega)
  have hh := (mul_le_mul_of_nonneg_right hn (mul_nonneg (abs_nonneg (latticeHarmonic n))
    (pow_nonneg (norm_nonneg z) n))).trans h
  simp only [complexHarmonicTerm,norm_mul,norm_pow,Complex.norm_real,Real.norm_eq_abs]
  change |latticeHarmonic n| *‖z‖^n ≤ _
  linarith

theorem harmonic_derivative_bound_sharp (k : ℕ) {z : ℂ} (hz : ‖z‖ ≤ clipRadius) :
    ‖complexHarmonicDerivative k z‖ ≤ harmonicWeight k/clipRadius := by
  let n := 6*(k+1)
  have h := weighted_harmonic_bound_sharp k clip_pos_h.le le_rfl
  change |((n:ℝ)*latticeHarmonic n)*clipRadius^n| ≤ _ at h
  rw [abs_mul,abs_mul,abs_of_nonneg (Nat.cast_nonneg _),abs_of_nonneg (pow_nonneg clip_pos_h.le n)] at h
  apply (le_div_iff₀ clip_pos_h).mpr
  change ‖((n:ℂ)*(latticeHarmonic n:ℂ))*z^(n-1)‖*clipRadius ≤ _
  rw [norm_mul,norm_mul,norm_pow,Complex.norm_natCast,Complex.norm_real,Real.norm_eq_abs]
  calc
    _ ≤ ((n:ℝ)*|latticeHarmonic n|)*clipRadius^(n-1)*clipRadius := by gcongr; exact clip_pos_h.le
    _ = ((n:ℝ)*|latticeHarmonic n|)*clipRadius^n := by
      rw [mul_assoc,← pow_succ,show n-1+1=n by dsimp [n]; omega]
    _ ≤ _ := h

theorem harmonicSlope_norm_sharp {z : ℂ} (hz : ‖z‖ ≤ clipRadius) : ‖harmonicSlope z‖ ≤ harmonicK/clipRadius := by
  have h : HasSum (fun k => harmonicWeight k/clipRadius) (harmonicK/clipRadius) :=
    hasSum_harmonicWeight.div_const _
  exact (Summable.of_norm_bounded h.summable (fun k => harmonic_derivative_bound_sharp k hz)).hasSum.norm_le_of_bounded h
    (fun k => harmonic_derivative_bound_sharp k hz)

/-! ### Curvature (copy of `HarmonicCurvature` with the new leading weight) -/

/-- Curvature majorant: `5·0.2172/c²` for `k = 0`, Chandler's `(156/(27c²))(2/27)^k` otherwise. -/
def curvatureWeight (k : ℕ) : ℝ := if k = 0 then 5*0.2172/clipRadius^2 else (156/(27*clipRadius^2))*(2/27:ℝ)^k

private theorem curvature_majorant_sharp (k : ℕ) {z : ℂ} (hz : ‖z‖ ≤ clipRadius) :
    ‖curvatureTerm k z‖ ≤ curvatureWeight k := by
  let n := 6*(k+1)
  have hn : 2 ≤ n := by dsimp [n]; omega
  have hh : ‖z‖^(n-2)*clipRadius^2 ≤ clipRadius^n := by
    rw [← show clipRadius^(n-2+2)=clipRadius^n by rw [Nat.sub_add_cancel hn],pow_add]
    gcongr
  change ‖((n:ℂ)*(latticeHarmonic n:ℂ))*((n-1:ℕ):ℂ)*z^(n-2)‖ ≤ _
  rw [norm_mul,norm_mul,norm_mul,norm_pow,Complex.norm_natCast,Complex.norm_natCast,Complex.norm_real,
    Real.norm_eq_abs]
  unfold curvatureWeight
  split_ifs with hk
  · subst hk
    have h := weighted_harmonic_bound_sharp 0 clip_pos_h.le le_rfl
    change |((n:ℝ)*latticeHarmonic n)*clipRadius^n| ≤ _ at h
    rw [abs_mul,abs_mul,abs_of_nonneg (Nat.cast_nonneg _),abs_of_nonneg (pow_nonneg clip_pos_h.le _)] at h
    unfold harmonicWeight at h
    simp only [if_true] at h
    have hA : (n:ℝ)*|latticeHarmonic n| *(‖z‖^(n-2)*clipRadius^2) ≤ 0.2172 :=
      (mul_le_mul_of_nonneg_left hh (by positivity)).trans h
    have hn1 : ((n-1:ℕ):ℝ) = 5 := by norm_num [n]
    rw [hn1, le_div_iff₀ (sq_pos_of_pos clip_pos_h)]
    nlinarith
  · have h := weighted_harmonic_bound k clip_pos_h.le le_rfl
    change |((n:ℝ)*latticeHarmonic n)*clipRadius^n| ≤ _ at h
    rw [abs_mul,abs_mul,abs_of_nonneg (Nat.cast_nonneg _),abs_of_nonneg (pow_nonneg clip_pos_h.le _)] at h
    have hk2 : k+1 ≤ 2^k := k.lt_two_pow_self
    have hn' : ((n-1:ℕ):ℝ) ≤ 6*2^k := by exact_mod_cast (show n-1 ≤ 6*2^k by dsimp [n]; omega)
    have hA : (n:ℝ)*|latticeHarmonic n| *(‖z‖^(n-2)*clipRadius^2) ≤ 26*(1/27:ℝ)^(k+1) :=
      (mul_le_mul_of_nonneg_left hh (by positivity)).trans h
    have hB := mul_le_mul hA hn' (Nat.cast_nonneg _) (by positivity)
    rw [show (156/(27*clipRadius^2))*(2/27:ℝ)^k=(156/27*(2/27)^k)/clipRadius^2 by ring,
      le_div_iff₀ (sq_pos_of_pos clip_pos_h)]
    calc
      _ = ((n:ℝ)*|latticeHarmonic n| *(‖z‖^(n-2)*clipRadius^2))*((n-1:ℕ):ℝ) := by ring
      _ ≤ (26*(1/27:ℝ)^(k+1))*(6*2^k) := hB
      _ = _ := by rw [show (2/27:ℝ)=2*(1/27) by ring,mul_pow,pow_succ]; ring

private def curvatureSum : ℝ :=
  156/(27*clipRadius^2)*(1-(2/27:ℝ))⁻¹ - (156/(27*clipRadius^2) - 5*0.2172/clipRadius^2)

private theorem hasSum_curvatureWeight : HasSum curvatureWeight curvatureSum := by
  have hg := (hasSum_geometric_of_lt_one (by norm_num : (0:ℝ) ≤ 2/27) (by norm_num : (2/27:ℝ)<1)).mul_left
    (156/(27*clipRadius^2))
  have hi := hasSum_ite_eq (0:ℕ) (156/(27*clipRadius^2) - 5*0.2172/clipRadius^2)
  have hfun : curvatureWeight = fun k => 156/(27*clipRadius^2)*(2/27:ℝ)^k -
      (if k = 0 then 156/(27*clipRadius^2) - 5*0.2172/clipRadius^2 else 0) := by
    funext k
    unfold curvatureWeight
    by_cases hk : k = 0
    · subst hk; simp
    · simp [hk]
  rw [hfun]
  exact hg.sub hi

private theorem curvatureSum_le : curvatureSum ≤ 4.03 := by
  unfold curvatureSum
  rw [show (1-(2/27:ℝ))⁻¹=27/25 by norm_num]
  have hc2 := clipRadius_sq
  have hb := radiusSq_bounds.1
  have hpos : 0 < clipRadius^2 := pow_pos clip_pos_h 2
  rw [show 156/(27*clipRadius^2)*(27/25) - (156/(27*clipRadius^2) - 5*0.2172/clipRadius^2)
      = (156/25 - 156/27 + 5*0.2172)/clipRadius^2 by field_simp; ring]
  rw [div_le_iff₀ hpos]
  nlinarith

theorem harmonicSlope_lipschitz_sharp {z w : ℂ} (hz : ‖z‖ < clipRadius) (hw : ‖w‖ < clipRadius) :
    ‖harmonicSlope z-harmonicSlope w‖ ≤ 4.03*‖z-w‖ := by
  let B := ball (0:ℂ) clipRadius
  have hb {v : ℂ} (hv : v ∈ B) : ‖v‖<clipRadius := by simpa [B,mem_ball_iff_norm] using hv
  have hd (v : ℂ) (hv : v ∈ B) := harmonicSlope_derivative (hb hv)
  apply (convex_ball (0:ℂ) clipRadius).norm_image_sub_le_of_norm_deriv_le (𝕜:=ℂ)
    (fun v hv => (hd v hv).differentiableAt) _ (by simpa [B,mem_ball_iff_norm] using hw)
    (by simpa [B,mem_ball_iff_norm] using hz)
  intro v hv
  rw [(hd v hv).deriv]
  exact ((Summable.of_norm_bounded hasSum_curvatureWeight.summable
    (fun k => curvature_majorant_sharp k (hb hv).le)).hasSum.norm_le_of_bounded
    hasSum_curvatureWeight (fun k => curvature_majorant_sharp k (hb hv).le)).trans curvatureSum_le

/-! ### Polar forms (copies of `PolarHarmonicBounds`, `CoarseTrialBounds` with the new constants) -/

theorem harmonicK_le : harmonicK ≤ 0.25425 := by unfold harmonicK; norm_num

/-- `|1 − A²| + A² ≤ 8.68` for `A = 6w/π ≤ 2.2`. -/
private theorem width_coeff_h {d m w : ℝ} (ha : Admissible d m w) :
    |1-(6*w/π)^2| + (6*w/π)^2 ≤ 8.68 := by
  have hw := harmonic_width ha
  have hsq : (6*w/π)^2 ≤ 4.84 := by nlinarith [mul_nonneg hw.1 (sub_nonneg.mpr hw.2)]
  rcases le_total ((6*w/π)^2) 1 with h | h
  · rw [abs_of_nonneg (by linarith)]; linarith
  · rw [abs_of_nonpos (by linarith)]; linarith

theorem harmonics_value_bound_sharp {d m w r : ℝ} (ha : Admissible d m w) (hr : |r| ≤ clipRadius) (u : ℝ) :
    |harmonics r u w| ≤ 0.368 := by
  rw [harmonics_polar hr]
  have hv (t : ℝ) : |(harmonicField (polarPoint r t)).re| ≤ harmonicK/6 :=
    (Complex.abs_re_le_norm _).trans (harmonicField_norm_sharp (by rwa [polarPoint_norm]))
  have hK := harmonicK_le
  have hc := width_coeff_h ha
  apply (abs_add_le ..).trans
  simp only [abs_mul,abs_of_nonneg (sq_nonneg (6*w/π))]
  have h1 := mul_le_mul_of_nonneg_left (hv (π/6)) (abs_nonneg (1-(6*w/π)^2))
  have h2 := mul_le_mul_of_nonneg_left (hv (π*u/6)) (sq_nonneg (6*w/π))
  have h3 : (|1-(6*w/π)^2| + (6*w/π)^2)*(harmonicK/6) ≤ 8.68*(0.25425/6) :=
    mul_le_mul hc (by linarith) (by unfold harmonicK; norm_num) (by norm_num)
  nlinarith

private theorem polar_deriv_h {r t : ℝ → ℝ} {x dr dt : ℝ} (hr : HasDerivAt r dr x) (ht : HasDerivAt t dt x) :
    HasDerivAt (fun y => polarPoint (r y) (t y))
      ((dr:ℂ)*Complex.exp ((t x:ℂ)*Complex.I)+(polarPoint (r x) (t x))*((dt:ℂ)*Complex.I)) x := by
  have h₁ := (Complex.hasDerivAt_exp _).comp x (ht.ofReal_comp.mul_const Complex.I)
  apply (hr.ofReal_comp.mul h₁).congr_deriv
  dsimp [polarPoint]; ring

theorem polar_slope_sharp {r t : ℝ → ℝ} {x dr dt : ℝ} (hr : HasDerivAt r dr x) (ht : HasDerivAt t dt x)
    (hx : |r x| < clipRadius) :
    ∃ v, HasDerivAt (fun y => (harmonicField (polarPoint (r y) (t y))).re) v x ∧
      |v| ≤ (harmonicK/clipRadius)*(|dr|+|r x| *|dt|) := by
  let z := polarPoint (r x) (t x)
  let v := (dr:ℂ)*Complex.exp ((t x:ℂ)*Complex.I)+z*((dt:ℂ)*Complex.I)
  have hfield : HasDerivAt harmonicField (harmonicSlope z) z :=
    complexHarmonic_hasDerivAt (by rwa [polarPoint_norm])
  have hc := hfield.comp x (polar_deriv_h hr ht)
  refine ⟨(harmonicSlope z*v).re,?_,?_⟩
  · simpa [Function.comp_def,v,z,mul_comm] using Complex.reCLM.hasFDerivAt.comp_hasDerivAt x hc
  · apply (Complex.abs_re_le_norm _).trans
    rw [norm_mul]
    apply mul_le_mul (harmonicSlope_norm_sharp (by simpa only [z,polarPoint_norm] using hx.le)) _ (norm_nonneg _)
      (by unfold harmonicK; positivity [clip_pos_h])
    apply (norm_add_le ..).trans
    simp [z,polarPoint_norm,Complex.norm_exp,Complex.mul_re]

theorem harmonics_curve_slope_sharp {d m w x dr da : ℝ} (ha : Admissible d m w)
    (hw : 0<w) {r a : ℝ → ℝ} (hr : HasDerivAt r dr x) (hang : HasDerivAt a da x)
    (hx : |r x|<clipRadius) :
    ∃ v, HasDerivAt (fun t => harmonics (r t) ((a t-m)/w) w) v x ∧
      |v| ≤ harmonicK*(8.68*|dr|+(6*w/π)*|r x| *|da|)/clipRadius := by
  let A := 6*w/π
  have hA := harmonic_width ha
  have hc := width_coeff_h ha
  let t (u : ℝ) := π*((a u-m)/w)/6
  have ht : HasDerivAt t (π*(da/w)/6) x := (((hang.sub_const m).div_const w).const_mul π).div_const 6
  obtain ⟨v,hv,hvb⟩ := polar_slope_sharp hr (hasDerivAt_const x (π/6)) hx
  obtain ⟨y,hy,hyb⟩ := polar_slope_sharp hr ht hx
  simp only [abs_zero,mul_zero,add_zero] at hvb
  refine ⟨(1-A^2)*v+A^2*y,?_,?_⟩
  · apply ((hv.const_mul (1-A^2)).add (hy.const_mul (A^2))).congr_of_eventuallyEq
    filter_upwards [(continuous_abs.continuousAt.comp hr.continuousAt).preimage_mem_nhds (Iio_mem_nhds hx)] with u hu
    exact harmonics_polar (le_of_lt hu) _ _
  · have hK0 : 0 ≤ harmonicK/clipRadius := by unfold harmonicK; positivity [clip_pos_h]
    have h₁ := mul_le_mul_of_nonneg_left hvb (abs_nonneg (1-A^2))
    have h₂ := mul_le_mul_of_nonneg_left hyb (sq_nonneg A)
    have he : A^2*|π*(da/w)/6| = A*|da| := by
      rw [abs_div,abs_mul,abs_div,abs_of_pos pi_pos,abs_of_pos hw,abs_of_pos (by norm_num : (0:ℝ)<6)]
      unfold A
      field_simp [hw.ne',pi_ne_zero]
    have hu := (abs_add_le ((1-A^2)*v) (A^2*y))
    rw [abs_mul,abs_mul,abs_of_nonneg (sq_nonneg A)] at hu
    apply (hu.trans (add_le_add h₁ h₂)).trans
    have H : |1-A^2| * (harmonicK/clipRadius*|dr|)+A^2*(harmonicK/clipRadius*(|dr|+|r x| * |π*(da/w)/6|)) =
        harmonicK*((|1-A^2|+A^2) * |dr|+|r x| * (A^2*|π*(da/w)/6|))/clipRadius := by ring
    rw [H,he]
    apply div_le_div_of_nonneg_right _ clip_pos_h.le
    apply mul_le_mul_of_nonneg_left _ (by unfold harmonicK; norm_num)
    have := mul_le_mul_of_nonneg_right hc (abs_nonneg dr)
    change _ ≤ 8.68*|dr|+A*|r x| *|da|
    nlinarith [abs_nonneg (r x), abs_nonneg da]

end SphericalLogEnergy.MetricBudget
