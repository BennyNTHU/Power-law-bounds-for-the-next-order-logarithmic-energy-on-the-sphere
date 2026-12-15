import SphericalSectorFields
import LowerBound.HarmonicSharp

/-!
# Sharper boundary-correction bounds for Chandler's trial field (same trial field)

K-audit §5.2 step 5, first part (`tasks/E-in/K-audit.md` §1, notes `tasks/E-in/K2b-lean.md` §4). Chandler bounds the
boundary correction `δ = F(L) − H(L,u,w)`, `F = edgeTrace − singularRadial − coreShift`, by bounding `edgeTrace`,
`singularRadial` and `coreShift` separately (`|δ| ≤ 30`, `PhysicalTrialBounds.lean:41`), and its angular slope by
bounding `L·edgeTrace′(L)` (≤ 77) and `L·singularRadial′(L)` separately (`|b − 2δ tanθ| ≤ 500`,
`PhysicalTrialGradient.lean:64`). The two pieces nearly cancel. Here `F` and `L·F′` are bounded directly, from the
harmonic expansion of the theta potential (`thetaPotential_in_clip`, `referenceEdge_series`):

* `L ≥ a` (inradius): `F(L) = Re h(a + i t)`, `t² = L² − a²`, so `|F| ≤ K/6 ≤ 0.0424` (`harmonicField_norm_sharp`,
  `Paper2.HarmonicSharp`) and `L·F′(L) = −L²·Im h′(a + i t)/t`, `|L·F′| ≤ 4.03 L²` (`harmonicSlope_lipschitz_sharp`,
  `Im h′(a) = 0`);
* `L < a`: with `s = (a² − L²)^{1/2}`, `x = a − s` (so `L² = x(a + s)`),
  `F(L) = log(L/x) − π a s + Re h(x)` and `L·F′(L) = −s/a + (Re h′(x) − Re h′(a))·L²/s`
  (using `axisSlope a = 0`). `log(L/x) − π a s = g(s) := ½log((a+s)/(a−s)) − π a s`, increasing on `[0, a)`
  (`π a² ≤ 1`), and `s ≤ 0.45728` for `L ≥ 1/(2√π)`, so `0 ≤ g(s) ≤ 0.49`; `|L·F′| ≤ 1 + 4.03 L²`.

Also the sharp value bounds `|u| ≤ −log r + 2.93` (Chandler: `−log r + 36`), and the capped trial bounds
`r|v_r| ≤ radialCap3 r`, `|v_θ| ≤ angularCap3 r` consumed by `Paper2.MetricBudgetRay3`.

Main results (namespace `SphericalLogEnergy.MetricBudget`):
* `tan_bound_t3` : `|tan θ| ≤ 2` (Chandler: 3);
* `edgeRegular_bound` : `|F(L)| ≤ 0.533` on `[1/(2√π), c]`;
* `edgeRegular_slope_bound` : `|L·(edgeTrace′(L) − singularRadial′(L))| ≤ 2.17` on `[1/(2√π), c]`;
* `boundaryCorrection_bound_t3` : `|δ| ≤ 0.902` (Chandler: 30);
* `facetCorrection_slope_t3` : `|b − 2δ tanθ| ≤ 12.93` (Chandler: 500);
* `straight_trial_value_bound_sharp`, `circular_trial_value_bound_sharp` : `|u| ≤ −log r + 2.93`;
* `straight_physical_bounds_tight3` (with `radialCap3`, `angularCap3`).
-/

noncomputable section
open Set Real Filter MeasureTheory
open scoped Topology
namespace SphericalLogEnergy.MetricBudget
open SphericalLogEnergy SphericalLogEnergy.Sector Triangular

private theorem clip_pos_t3 : 0<clipRadius := by linarith [radius_enclosure.1]
private theorem inr_pos_t3 : 0 < inradius := by unfold inradius spacing; positivity
private theorem inr_sq_t3 : inradius^2 = 3*clipRadius^2/4 := by
  rw [inradius,spacing,div_pow,sq_sqrt (by positivity),clipRadius_sq,radiusSq]; ring
private theorem inr_bounds_t3 : 0.5372 < inradius ∧ inradius < 0.5373 := by
  have h := inr_sq_t3
  have h1 := radius_enclosure.1
  have h2 := radius_enclosure.2
  have hd := inr_pos_t3
  constructor <;> nlinarith
private theorem inr_lt_clip_t3 : inradius < clipRadius := by
  linarith [inr_bounds_t3.2, radius_enclosure.1]
private theorem dmin_t3 : (0.282:ℝ) ≤ 1/sqrt π/2 := by linarith [separation_radius_lower]

/-- `|tan θ| ≤ 2` on an admissible facet (Chandler's `tan_bound`: 3). -/
theorem tan_bound_t3 {d m w θ : ℝ} (ha : Admissible d m w) (ht : θ ∈ Icc (m-w) (m+w)) : |tan θ| ≤ 2 := by
  obtain ⟨hc,_,hL⟩ := sectorLength_bounds ha ht
  have hd : (0.282:ℝ) ≤ d := by linarith [dmin_t3.trans ha.distance]
  have he := (div_le_iff₀ hc).mp hL
  have hcu := radius_enclosure.2
  have hcos : 0.4545 ≤ cos θ := by nlinarith
  rw [tan_eq_sin_div_cos, abs_div, abs_of_pos hc, div_le_iff₀ hc, ← sqrt_sq_eq_abs]
  apply sqrt_le_iff.mpr ⟨by positivity, ?_⟩
  nlinarith [sin_sq_add_cos_sq θ]

private theorem axisSlope_real_t3 (v : ℝ) : (harmonicSlope (v:ℂ)).im = 0 := by
  let f (k : ℕ) := ((6*(k+1):ℕ):ℝ)*latticeHarmonic (6*(k+1))*v^(6*(k+1)-1)
  have h : harmonicSlope (v:ℂ) = (∑' k,f k:ℝ) := by
    rw [Complex.ofReal_tsum]
    apply tsum_congr; intro k
    simp only [f,complexHarmonicDerivative,Complex.ofReal_mul,Complex.ofReal_natCast,Complex.ofReal_pow]
  rw [h,Complex.ofReal_im]

/-- The regular part of the continued edge trace. -/
def edgeRegular (L : ℝ) := edgeTrace L - singularRadial L - coreShift

private theorem edgeCoordinate_norm_t3 {L : ℝ} (hd : inradius ≤ L) :
    ‖edgeCoordinate (sqrt (L^2-inradius^2))‖ = L := by
  have hL : 0 < L := inr_pos_t3.trans_le hd
  have hdif : 0 ≤ L^2-inradius^2 := by nlinarith [mul_le_mul hd hd inr_pos_t3.le hL.le]
  have h := edgeCoordinate_sq (sqrt (L^2-inradius^2))
  rw [sq_sqrt hdif] at h
  have h2 : ‖edgeCoordinate (sqrt (L^2-inradius^2))‖^2 = L^2 := by rw [h]; ring
  exact (pow_left_inj₀ (norm_nonneg _) hL.le two_ne_zero).mp h2

/-- Upper branch: `F(L) = Re h(a + i t)`. -/
private theorem edgeRegular_upper {L : ℝ} (hd : inradius ≤ L) (hR : L ≤ clipRadius) :
    edgeRegular L = (harmonicField (edgeCoordinate (sqrt (L^2-inradius^2)))).re := by
  have hL : 0 < L := inr_pos_t3.trans_le hd
  have hdif : 0 ≤ L^2-inradius^2 := by nlinarith [mul_le_mul hd hd inr_pos_t3.le hL.le]
  have hn : ‖edgeCoordinate (sqrt (L^2-inradius^2))‖ ≤ clipRadius := (edgeCoordinate_norm_t3 hd).trans_le hR
  set t := sqrt (L^2-inradius^2) with ht
  have hsq : inradius^2+t^2 = L^2 := by rw [ht, sq_sqrt hdif]; ring
  have he : edgeTrace L = referenceEdge t := by simp [edgeTrace, hd, ht]
  unfold edgeRegular
  rw [he, referenceEdge_series hn, hsq, singularRadial]
  have hl : log (L^2) = 2*log L := by rw [log_pow]; norm_num
  rw [hl]; ring

/-- Lower branch: `F(L) = log L − log x + π(x² − 2a² + L²)/2 + Re h(x)`, `x = a − s`. -/
private theorem edgeRegular_lower {L : ℝ} (hL : 0 < L) (hd : L < inradius) :
    edgeRegular L = log L - log (inradius - sqrt (inradius^2-L^2))
      + π*((inradius - sqrt (inradius^2-L^2))^2 - 2*inradius^2 + L^2)/2
      + (harmonicField ((inradius - sqrt (inradius^2-L^2):ℝ):ℂ)).re := by
  set s := sqrt (inradius^2-L^2) with hs
  have hdif : 0 < inradius^2-L^2 := by nlinarith
  have hs2 : s^2 = inradius^2-L^2 := sq_sqrt hdif.le
  have hslt : s < inradius := by
    rw [hs]; exact (sqrt_lt' inr_pos_t3).mpr (by nlinarith)
  have hx : 0 < inradius - s := by linarith
  have hxc : ‖((inradius - s:ℝ):ℂ)‖ ≤ clipRadius := by
    rw [Complex.norm_real, Real.norm_eq_abs, abs_of_pos hx]
    linarith [sqrt_nonneg (inradius^2-L^2), inr_lt_clip_t3]
  have hne : ((inradius - s:ℝ):ℂ) ≠ 0 := by exact_mod_cast hx.ne'
  have he : edgeTrace L = thetaPotential ((inradius - s:ℝ):ℂ) - π*(inradius^2-L^2) - vertexValue := by
    simp [edgeTrace, not_le.mpr hd, hs]
  unfold edgeRegular
  rw [he, thetaPotential_in_clip hxc hne, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hx, singularRadial,
    coreShift]
  ring

private theorem inr_fine_t3 : 0.537284 < inradius ∧ inradius < 0.537285 := by
  have h := inr_sq_t3
  have h1 := radius_enclosure.1
  have h2 := radius_enclosure.2
  have hd := inr_pos_t3
  constructor <;> nlinarith

/-- `s = (a² − L²)^{1/2} ≤ 0.45728` for `L ≥ 1/(2√π)`. -/
private theorem s_le_S_t3 {L : ℝ} (hL₀ : 1/sqrt π/2 ≤ L) : sqrt (inradius^2-L^2) ≤ 0.45728 := by
  have hp : 0 < sqrt π := sqrt_pos.mpr pi_pos
  have hsq : (1/sqrt π/2)^2 = 1/(4*π) := by
    rw [div_pow, div_pow, sq_sqrt pi_pos.le]; ring
  have h0 : 0 ≤ 1/sqrt π/2 := by positivity
  have hL2 : 1/(4*π) ≤ L^2 := by rw [← hsq]; exact pow_le_pow_left₀ h0 hL₀ 2
  have hpi : 0.079577 ≤ 1/(4*π) := by
    rw [le_div_iff₀ (by positivity)]; nlinarith [pi_lt_d4]
  have ha2 : inradius^2 ≤ 0.2886752 := by
    rw [inr_sq_t3, clipRadius_sq]; linarith [radiusSq_bounds.2]
  apply sqrt_le_iff.mpr ⟨by norm_num, by nlinarith⟩

/-- `g(s) = (log(a+s) − log(a−s))/2 − π a s`. -/
private def gfun (a s : ℝ) : ℝ := (log (a+s) - log (a-s))/2 - π*a*s

private theorem gfun_mono {a : ℝ} (ha : 0 < a) (hk : π*a^2 ≤ 1) : MonotoneOn (gfun a) (Ico 0 a) := by
  have hd : ∀ s ∈ Ioo 0 a, HasDerivAt (gfun a) ((1/(a+s) - (-1)/(a-s))/2 - π*a*1) s := by
    intro s hs
    have h1 := ((hasDerivAt_id s).const_add a).log (by simp; linarith [hs.1])
    have h2 := ((hasDerivAt_id s).const_sub a).log (by simp; linarith [hs.2])
    exact ((h1.sub h2).div_const 2).sub ((hasDerivAt_id s).const_mul (π*a))
  apply monotoneOn_of_deriv_nonneg (convex_Ico 0 a)
  · intro s hs
    have h1 : 0 < a + s := by linarith [hs.1]
    have h2 : 0 < a - s := by linarith [hs.2]
    unfold gfun
    apply ContinuousAt.continuousWithinAt
    fun_prop (disch := first | exact h1.ne' | exact h2.ne')
  · rw [interior_Ico]; intro s hs; exact (hd s hs).differentiableAt.differentiableWithinAt
  · rw [interior_Ico]; intro s hs
    rw [(hd s hs).deriv]
    have h1 : 0 < a + s := by linarith [hs.1]
    have h2 : 0 < a - s := by linarith [hs.2]
    have he : (1/(a+s) - (-1)/(a-s))/2 = a/((a+s)*(a-s)) := by field_simp; ring
    have hle : a/a^2 ≤ a/((a+s)*(a-s)) :=
      div_le_div_of_nonneg_left ha.le (mul_pos h1 h2) (by nlinarith [hs.1])
    have hinv : a/a^2 = 1/a := by field_simp
    have hpa : π*a ≤ 1/a := by rw [le_div_iff₀ ha]; nlinarith
    rw [he]; linarith

private theorem gfun_zero (a : ℝ) : gfun a 0 = 0 := by simp [gfun]

private theorem gfun_S_t3 : gfun inradius 0.45728 ≤ 0.49 := by
  have ha := inr_fine_t3
  have hpos : 0 < inradius - 0.45728 := by linarith
  have hr : (inradius+0.45728)/(inradius-0.45728) ≤ 12.432 := by
    rw [div_le_iff₀ hpos]; linarith
  have hlog : log ((inradius+0.45728)/(inradius-0.45728)) ≤ 2.5229 := by
    apply (log_le_log (div_pos (by linarith) hpos) hr).trans
    rw [log_le_iff_le_exp (by norm_num)]
    have he := sum_le_exp_of_nonneg (by norm_num : 0 ≤ (2.5229:ℝ)) 16
    norm_num [Finset.sum_range_succ, Nat.factorial] at he
    linarith
  rw [log_div (by linarith) hpos.ne'] at hlog
  unfold gfun
  have hp := pi_gt_d2
  have : 3.14*0.537284*0.45728 ≤ π*inradius*0.45728 := by
    have := mul_le_mul hp.le ha.1.le (by norm_num) pi_pos.le
    nlinarith
  linarith

/-- `|F(L)| ≤ 0.533` on `[1/(2√π), c]` (Chandler's route gives `|F| ≲ 25`). -/
theorem edgeRegular_bound {L : ℝ} (hL₀ : 1/sqrt π/2 ≤ L) (hR : L ≤ clipRadius) : |edgeRegular L| ≤ 0.533 := by
  have hK : harmonicK/6 ≤ 0.04238 := by unfold harmonicK; norm_num
  have hL : (0.282:ℝ) ≤ L := dmin_t3.trans hL₀
  have hLp : 0 < L := by linarith
  have ha := inr_bounds_t3
  by_cases hd : inradius ≤ L
  · rw [edgeRegular_upper hd hR]
    have hn : ‖edgeCoordinate (sqrt (L^2-inradius^2))‖ ≤ clipRadius := (edgeCoordinate_norm_t3 hd).trans_le hR
    exact (Complex.abs_re_le_norm _).trans ((harmonicField_norm_sharp hn).trans (by linarith))
  rw [not_le] at hd
  have hSS := s_le_S_t3 hL₀
  rw [edgeRegular_lower hLp hd]
  set s := sqrt (inradius^2-L^2) with hs
  have hdif : 0 < inradius^2-L^2 := by nlinarith
  have hs2 : s^2 = inradius^2-L^2 := sq_sqrt hdif.le
  have hs0 : 0 ≤ s := sqrt_nonneg _
  have hslt : s < inradius := by
    rw [hs]; exact (sqrt_lt' inr_pos_t3).mpr (by nlinarith)
  set x := inradius - s with hxdef
  have hx : 0 < x := by linarith
  have hLx : L^2 = x*(inradius+s) := by rw [hxdef]; nlinarith
  have has : 0 < inradius + s := by linarith
  have hlogL : 2*log L = log x + log (inradius+s) := by
    rw [← log_mul hx.ne' has.ne', ← hLx, log_pow]; norm_num
  have hq : x^2 - 2*inradius^2 + L^2 = -2*inradius*s := by rw [hxdef]; nlinarith
  rw [hq]
  have hg : log L - log x + π*(-2*inradius*s)/2 = gfun inradius s := by
    unfold gfun; rw [hxdef] at hlogL ⊢; linarith
  rw [hg]
  have hk : π*inradius^2 ≤ 1 := by nlinarith [pi_lt_d2, ha.2, inr_pos_t3]
  have hmono := gfun_mono inr_pos_t3 hk
  have hS : (0.45728:ℝ) < inradius := by linarith [inr_fine_t3.1]
  have hg0 : 0 ≤ gfun inradius s := by
    rw [← gfun_zero inradius]
    exact hmono ⟨le_rfl, inr_pos_t3⟩ ⟨hs0, hslt⟩ hs0
  have hg1 : gfun inradius s ≤ 0.49 :=
    (hmono ⟨hs0, hslt⟩ ⟨by norm_num, hS⟩ hSS).trans gfun_S_t3
  have hxc : ‖((x:ℝ):ℂ)‖ ≤ clipRadius := by
    rw [Complex.norm_real, Real.norm_eq_abs, abs_of_pos hx]; linarith [inr_lt_clip_t3]
  have hh := abs_le.mp ((Complex.abs_re_le_norm _).trans ((harmonicField_norm_sharp hxc).trans hK))
  apply abs_le.mpr
  constructor <;> linarith [hh.1, hh.2]

private theorem singular_slope_t3 {r : ℝ} (hr : 0<r) :
    HasDerivAt singularRadial (-1/r+π*r) r := by
  apply (((hasDerivAt_log hr.ne').neg).add (((hasDerivAt_pow 2 r).const_mul π).div_const 2)).congr_deriv
  ring

private theorem length_slope_t3 {d θ : ℝ} (hc : 0 < cos θ) :
    HasDerivAt (sectorLength d) (sectorLength d θ*tan θ) θ := by
  apply ((hasDerivAt_const θ d).div (hasDerivAt_cos θ) hc.ne').congr_deriv
  unfold sectorLength; rw [tan_eq_sin_div_cos]; ring

private theorem ref_deriv_t3 {t : ℝ} (ht : |t| < halfEdge) : HasDerivAt referenceEdge (edgeFullSlope t) t := by
  have he : referenceEdge =ᶠ[𝓝 t] (fun u => -log (inradius^2+u^2)/2+π*(inradius^2+u^2)/2+coreShift+
      (harmonicField (edgeCoordinate u)).re) := by
    filter_upwards [continuous_abs.continuousAt.preimage_mem_nhds (Iio_mem_nhds ht)] with u hu
    exact referenceEdge_series (edgeCoordinate_lt_clip hu).le
  have hden : inradius^2+t^2 ≠ 0 := by positivity [inr_pos_t3]
  have hc := (edgeHarmonic_derivative (edgeCoordinate_lt_clip ht)).differentiableAt
  have hf : DifferentiableAt ℝ referenceEdge t := by
    apply DifferentiableAt.congr_of_eventuallyEq _ he
    fun_prop (disch := exact hden)
  exact hf.hasDerivAt.congr_deriv (referenceEdge_derivative ht)

/-- Upper branch of the slope bound: `|L·F′(L)| ≤ 4.03 L²` for `a < L < c`. -/
private theorem upper_slope_t3 {L : ℝ} (hd : inradius < L) (hR : L < clipRadius) :
    |L*(deriv edgeTrace L - (-1/L+π*L))| ≤ 4.03*L^2 := by
  have hL := inr_pos_t3.trans hd
  have hdif : 0 < L^2-inradius^2 := by nlinarith [mul_pos (sub_pos.mpr hd) (add_pos hL inr_pos_t3)]
  set t := sqrt (L^2-inradius^2) with htdef
  have ht : 0 < t := sqrt_pos.mpr hdif
  have hsq : inradius^2+t^2 = L^2 := by rw [htdef, sq_sqrt hdif.le]; ring
  have hT : t < halfEdge := by
    rw [htdef]
    apply (sqrt_lt' (by unfold halfEdge; linarith [radius_enclosure.1])).mpr
    have h := (sq_lt_sq₀ hL.le (by linarith [radius_enclosure.1])).mpr hR
    rw [inradius_halfEdge,mul_pow,sq_sqrt (by norm_num)]
    unfold halfEdge; nlinarith
  have H : HasDerivAt (fun s : ℝ => sqrt (s^2-inradius^2)) (L/t) L := by
    have h' := ((hasDerivAt_pow 2 L).sub_const (inradius^2)).sqrt hdif.ne'
    apply h'.congr_deriv; rw [htdef]; ring
  have hd' := (ref_deriv_t3 (by rwa [abs_of_pos ht] : |t| < halfEdge)).comp L H
  have he : edgeTrace =ᶠ[𝓝 L] (fun s => referenceEdge (sqrt (s^2-inradius^2))) := by
    filter_upwards [lt_mem_nhds hd] with s hs
    simp [edgeTrace,hs.le]
  have hderiv : deriv edgeTrace L = edgeFullSlope t*(L/t) := by rw [he.deriv_eq]; exact hd'.deriv
  have hz : ‖edgeCoordinate t‖ < clipRadius := edgeCoordinate_lt_clip (by rw [abs_of_pos ht]; exact hT)
  have hD : ‖(inradius:ℂ)‖ < clipRadius := by
    rw [Complex.norm_real, Real.norm_eq_abs, abs_of_pos inr_pos_t3]; exact inr_lt_clip_t3
  have hlip := harmonicSlope_lipschitz_sharp hz hD
  have he2 : edgeCoordinate t-(inradius:ℂ)=(t:ℂ)*Complex.I := by apply Complex.ext <;> simp [edgeCoordinate]
  rw [he2,norm_mul,Complex.norm_I,mul_one,Complex.norm_real,Real.norm_eq_abs,abs_of_pos ht] at hlip
  have him := (Complex.abs_im_le_norm (harmonicSlope (edgeCoordinate t)-harmonicSlope (inradius:ℂ))).trans hlip
  rw [Complex.sub_im,axisSlope_real_t3,sub_zero] at him
  have hid : L*(deriv edgeTrace L - (-1/L+π*L)) = L^2/t * ((harmonicSlope (edgeCoordinate t))*Complex.I).re := by
    rw [hderiv]; unfold edgeFullSlope; rw [hsq]; field_simp; ring
  rw [hid, Complex.mul_I_re, abs_mul, abs_div, abs_neg, abs_of_pos (pow_pos hL 2), abs_of_pos ht]
  calc L^2/t*|(harmonicSlope (edgeCoordinate t)).im| ≤ L^2/t*(4.03*t) := by gcongr
    _ = 4.03*L^2 := by field_simp

/-- Lower branch of the slope bound: `L·F′(L) = −s/a + R·L²/s`, `|R| ≤ 4.03 s`, so `|L·F′| ≤ 1 + 4.03 L²`. -/
private theorem lower_slope_t3 {L : ℝ} (hL₀ : 1/sqrt π/2 ≤ L) (hd : L < inradius) :
    |L*(deriv edgeTrace L - (-1/L+π*L))| ≤ 1 + 4.03*L^2 := by
  have hL : 0 < L := lt_of_lt_of_le (by positivity) hL₀
  have hdiff : 0 < inradius^2-L^2 := by nlinarith [mul_pos (sub_pos.mpr hd) (add_pos hL inr_pos_t3)]
  set s := sqrt (inradius^2-L^2) with hsdef
  have hs : 0 < s := sqrt_pos.mpr hdiff
  have hs2 : s^2 = inradius^2-L^2 := by rw [hsdef, sq_sqrt hdiff.le]
  have hslt : s < inradius := by rw [hsdef]; exact (sqrt_lt' inr_pos_t3).mpr (by nlinarith)
  set x := inradius - s with hxdef
  have hx : 0 < x := by linarith
  have Hx : x ≤ inradius := by linarith
  have hq : HasDerivAt (fun v : ℝ => inradius^2-v^2) (-(2*L)) L := by
    simpa using (hasDerivAt_pow 2 L).const_sub (inradius^2)
  have hc : HasDerivAt (fun v : ℝ => inradius-sqrt (inradius^2-v^2)) (L/s) L := by
    apply ((hq.sqrt hdiff.ne').const_sub inradius).congr_deriv
    rw [hsdef]; ring
  have h := ((((axis_hasDerivAt hx (Hx.trans_lt inr_lt_clip_t3)).comp L hc).sub (hq.const_mul π)).sub_const
    vertexValue)
  have eqn : edgeTrace =ᶠ[𝓝 L]
      (fun v => axisPotential (inradius-sqrt (inradius^2-v^2))-π*(inradius^2-v^2)-vertexValue) := by
    filter_upwards [gt_mem_nhds hd] with v hv
    simp [edgeTrace,not_le.mpr hv,axisPotential]
  have hz : deriv edgeTrace L = axisSlope x*(L/s)+2*π*L := by
    rw [eqn.deriv_eq]
    convert h.deriv using 1 <;> first | rfl | ring
  have h0 := axisSlope_inradius
  unfold axisSlope at h0
  have hlip := harmonicSlope_lipschitz_sharp (z:=(x:ℂ)) (w:=(inradius:ℂ))
    (by rw [Complex.norm_real, Real.norm_eq_abs, abs_of_pos hx]; exact Hx.trans_lt inr_lt_clip_t3)
    (by rw [Complex.norm_real, Real.norm_eq_abs, abs_of_pos inr_pos_t3]; exact inr_lt_clip_t3)
  rw [← Complex.ofReal_sub,Complex.norm_real,Real.norm_eq_abs,show x - inradius = -s by rw [hxdef]; ring,
    abs_neg, abs_of_pos hs] at hlip
  have hRe := (Complex.abs_re_le_norm (harmonicSlope (x:ℂ)-harmonicSlope (inradius:ℂ))).trans hlip
  rw [Complex.sub_re] at hRe
  set R := (harmonicSlope (x:ℂ)).re-(harmonicSlope (inradius:ℂ)).re with hRdef
  have hA : axisSlope x = -s/(inradius*x) - π*s + R := by
    unfold axisSlope
    have : (harmonicSlope (x:ℂ)).re = R + (1/inradius - π*inradius) := by
      rw [hRdef]; rw [neg_div] at h0; linarith
    have hsx : s = inradius - x := by rw [hxdef]; ring
    rw [this, hsx]
    field_simp [hx.ne', inr_pos_t3.ne']
    ring
  have hLx : L^2 = x*(inradius+s) := by rw [hxdef]; nlinarith
  have hid : L*(deriv edgeTrace L - (-1/L+π*L)) = -s/inradius + R*(L^2/s) := by
    rw [hz, hA]
    have e1 : L*((-s/(inradius*x) - π*s + R)*(L/s)+2*π*L - (-1/L+π*L))
        = -(L^2/(inradius*x)) + 1 + R*(L^2/s) := by
      field_simp [hs.ne', hx.ne', inr_pos_t3.ne', hL.ne']
      ring
    rw [e1, hLx]
    have hsx : s = inradius - x := by rw [hxdef]; ring
    rw [hsx]
    field_simp [hx.ne', inr_pos_t3.ne', (show inradius - x ≠ 0 by rw [← hsx]; exact hs.ne')]
    ring
  rw [hid]
  apply (abs_add_le ..).trans
  have h1 : |-s/inradius| ≤ 1 := by
    rw [abs_div, abs_neg, abs_of_pos hs, abs_of_pos inr_pos_t3, div_le_one inr_pos_t3]; exact hslt.le
  have h2 : |R*(L^2/s)| ≤ 4.03*L^2 := by
    rw [abs_mul, abs_of_pos (div_pos (pow_pos hL 2) hs)]
    calc |R| * (L^2/s) ≤ (4.03*s)*(L^2/s) := by gcongr
      _ = 4.03*L^2 := by field_simp
  linarith

/-- `|L·(edgeTrace′(L) − singularRadial′(L))| ≤ 2.17` on `[1/(2√π), c]` (Chandler's route: `≤ 77 + 3`). -/
theorem edgeRegular_slope_bound {L : ℝ} (hL₀ : 1/sqrt π/2 ≤ L) (hR : L ≤ clipRadius) :
    |L*(deriv edgeTrace L - (-1/L+π*L))| ≤ 2.17 := by
  have hc := radius_enclosure.2
  have hai := inr_bounds_t3
  by_cases hd : L < inradius
  · have h := lower_slope_t3 hL₀ hd
    have : L^2 ≤ 0.5373^2 := by nlinarith [dmin_t3]
    linarith
  rw [not_lt] at hd
  have hsq : ∀ v, v ≤ clipRadius → 0 ≤ v → 4.03*v^2 ≤ 2.17 := by
    intro v hv hv0
    have : v^2 ≤ 0.62040323940139975^2 := by nlinarith
    nlinarith
  let G (v : ℝ) := |v*(deriv edgeTrace v - (-1/v+π*v))| - 2.17
  have hf : MapsTo G (Ioo inradius clipRadius) (Iic 0) := by
    intro v hv
    have h := upper_slope_t3 hv.1 hv.2
    have h' := hsq v hv.2.le (inr_pos_t3.le.trans hv.1.le)
    simp only [G, mem_Iic]; linarith
  have hs : clipRadius < spacing := by
    have h := inr_bounds_t3
    unfold inradius at h
    linarith [radius_enclosure.2]
  have hcont : ContinuousOn G (Icc inradius clipRadius) := by
    intro v hv
    have hv0 : 0 < v := inr_pos_t3.trans_le hv.1
    have H := edgeTrace_smoothAt hv0 (hv.2.trans_lt hs)
    have hv' : ContinuousAt (deriv edgeTrace) v := (H.derivWithin (m:=0) (by simp)).continuousAt
    have hinv : ContinuousAt (fun v : ℝ => -1/v+π*v) v := by
      fun_prop (disch := exact hv0.ne')
    exact ((continuousAt_id.mul (hv'.sub hinv)).abs.sub continuousAt_const).continuousWithinAt
  have hn := hf.closure_of_continuousOn (by rwa [closure_Ioo inr_lt_clip_t3.ne])
  rw [closure_Ioo inr_lt_clip_t3.ne,isClosed_Iic.closure_eq] at hn
  have := hn ⟨hd,hR⟩
  simp only [G, mem_Iic] at this
  linarith

/-- `|δ| ≤ 0.902` (Chandler's `boundaryCorrection_bound`: 30). -/
theorem boundaryCorrection_bound_t3 {d m w θ : ℝ} (ha : Admissible d m w) (ht : θ ∈ Icc (m-w) (m+w)) :
    |boundaryCorrection d m w θ| ≤ 0.902 := by
  obtain ⟨_,hd,hR⟩ := sectorLength_bounds ha ht
  have hL : 0 < sectorLength d θ := lt_of_lt_of_le (by positivity) (ha.distance.trans hd)
  have hF := edgeRegular_bound (ha.distance.trans hd) hR
  have hH := harmonics_value_bound_sharp ha (show |sectorLength d θ| ≤ clipRadius by rwa [abs_of_pos hL]) ((θ-m)/w)
  change |edgeTrace (sectorLength d θ)-singularRadial (sectorLength d θ)-coreShift-
    harmonics (sectorLength d θ) ((θ-m)/w) w| ≤ 0.902
  unfold edgeRegular at hF
  apply (abs_sub ..).trans
  linarith

/-- `|b − 2δ tanθ| ≤ 12.93` (Chandler's `facetCorrection_slope`: 500). -/
theorem facetCorrection_slope_t3 {d m w θ : ℝ} (ha : Admissible d m w) (hw : 0<w)
    (ht : θ ∈ Icc (m-w) (m+w)) (hR : sectorLength d θ < clipRadius) :
    ∃ b, HasDerivAt (boundaryCorrection d m w) b θ ∧
      |b-2*boundaryCorrection d m w θ*tan θ| ≤ 12.93 := by
  set L := sectorLength d θ with hLdef
  set T := tan θ with hTdef
  have ⟨hc,hd,_⟩ := sectorLength_bounds ha ht
  have hL : 0<L := (by positivity : 0<1/sqrt π/2/2).trans_le (by linarith [ha.distance.trans hd,
    (by positivity : (0:ℝ) < 1/sqrt π/2)])
  have hl := length_slope_t3 (d:=d) hc
  have hx : |sectorLength d θ| < clipRadius := by rwa [abs_of_pos hL]
  obtain ⟨v,hv,hvb⟩ := harmonics_curve_slope_sharp ha hw hl (hasDerivAt_id θ) hx
  have hT : |T| ≤ 2 := tan_bound_t3 ha ht
  have hi : |v| ≤ 4.98 := by
    change |v| ≤ harmonicK*(8.68*|L*T|+(6*w/π)*|L| *|1|)/clipRadius at hvb
    simp only [abs_mul,abs_of_pos hL,abs_one,mul_one] at hvb
    have hA := harmonic_width ha
    have hK := harmonicK_le
    have hK0 : 0 ≤ harmonicK := by unfold harmonicK; norm_num
    apply hvb.trans
    apply (div_le_iff₀ clip_pos_t3).mpr
    have h1 : 8.68*(L*|T|) ≤ 17.36*clipRadius := by nlinarith [abs_nonneg T]
    have h2 : 6*w/π*L ≤ 2.2*clipRadius := by nlinarith
    have h3 : 8.68*(L*|T|)+6*w/π*L ≤ 19.56*clipRadius := by linarith
    have h4 := mul_le_mul hK h3 (by positivity) (by norm_num)
    nlinarith [clip_pos_t3]
  have hs : L < spacing := by
    have h := inr_bounds_t3
    unfold inradius at h
    linarith [radius_enclosure.2]
  have hF := (edgeTrace_smoothAt hL hs).differentiableAt (by simp)
  have hcurve := (((hF.hasDerivAt.comp θ hl).sub ((singular_slope_t3 hL).comp θ hl)).sub_const coreShift).sub hv
  let b := deriv edgeTrace L*(L*T)-(-1/L+π*L)*(L*T)-v
  refine ⟨b,hcurve,?_⟩
  have hFs := edgeRegular_slope_bound (ha.distance.trans hd) hR.le
  have hδ := boundaryCorrection_bound_t3 ha ht
  set δ := boundaryCorrection d m w θ
  have hid : b - 2*δ*T = T*(L*(deriv edgeTrace L - (-1/L+π*L)) - 2*δ) - v := by
    simp only [b]; ring
  rw [hid]
  apply (abs_sub ..).trans
  rw [abs_mul]
  have h3 : |L*(deriv edgeTrace L - (-1/L+π*L)) - 2*δ| ≤ 2.17 + 2*0.902 := by
    apply (abs_sub ..).trans
    have h2 : |2*δ| = 2*|δ| := by rw [abs_mul, abs_two]
    rw [h2]; linarith
  have h4 := mul_le_mul hT h3 (abs_nonneg _) (by norm_num)
  linarith


/-! ### Capped trial bounds with the sharper `δ`, `b − 2δT` (copy of `Paper2.TrialBoundsTight` with
`|δ| ≤ 0.902`, `|b − 2δT| ≤ 12.93`, harmonic radial slope `≤ 3.56`, angular `≤ 0.902 r`): `r|v_r| ≤ radialCap3 r`, `|v_θ| ≤ angularCap3 r`. -/

/-- Majorant of `r·|∂_r u|` along a ray (capped form). -/
def radialCap3 (r : ℝ) : ℝ := 1 + 3.56*r + 3.15*r^2 + min 1.804 (22.7304*r^2)

/-- Majorant of `|∂_θ u|` along a ray (capped form). -/
def angularCap3 (r : ℝ) : ℝ := 0.902*r + min 12.93 (162.918*r^2)

theorem radialCap3_pos {r : ℝ} (hr : 0 ≤ r) : 0 < radialCap3 r := by
  unfold radialCap3
  have : 0 ≤ min 1.804 (22.7304*r^2) := le_min (by norm_num) (by positivity)
  nlinarith

theorem angularCap3_nonneg {r : ℝ} (hr : 0 ≤ r) : 0 ≤ angularCap3 r := by
  unfold angularCap3
  have : 0 ≤ min 12.93 (162.918*r^2) := le_min (by norm_num) (by positivity)
  nlinarith

private theorem clip_pos_u3 : 0<clipRadius := by linarith [radius_enclosure.1]

private theorem singular_slope_u3 {r : ℝ} (hr : 0<r) :
    HasDerivAt singularRadial (-1/r+π*r) r := by
  apply (((hasDerivAt_log hr.ne').neg).add (((hasDerivAt_pow 2 r).const_mul π).div_const 2)).congr_deriv
  ring

private theorem length_slope_u3 {d θ : ℝ} (hc : 0 < cos θ) :
    HasDerivAt (sectorLength d) (sectorLength d θ*tan θ) θ := by
  apply ((hasDerivAt_const θ d).div (hasDerivAt_cos θ) hc.ne').congr_deriv
  unfold sectorLength; rw [tan_eq_sin_div_cos]; ring

private theorem inverse_length_u3 {d m w θ : ℝ} (ha : Admissible d m w) (ht : θ ∈ Icc (m-w) (m+w)) :
    (sectorLength d θ)^2 ≥ 500/6300 := by
  have hd : 0.282 ≤ sectorLength d θ := by
    linarith [separation_radius_lower.trans (ha.distance.trans (sectorLength_bounds ha ht).2.1)]
  nlinarith [sq_nonneg (sectorLength d θ-0.282)]

/-- `q = r²/L²` with `0 < r ≤ L`, `L² ≥ 500/6300`: `K·q ≤ min(K, 12.6 K r²)`. -/
private theorem ratio_cap_u3 {r L K : ℝ} (hr : 0<r) (hrL : r ≤ L) (hI : L^2 ≥ 500/6300) (hK : 0 ≤ K) :
    K*(r^2/L^2) ≤ min K (K*(6300/500)*r^2) := by
  have hL : 0 < L := hr.trans_le hrL
  have hL2 : 0 < L^2 := by positivity
  have hq1 : r^2/L^2 ≤ 1 := (div_le_one hL2).mpr (pow_le_pow_left₀ hr.le hrL 2)
  have hq2 : r^2/L^2 ≤ (6300/500)*r^2 := by
    rw [div_le_iff₀ hL2]
    nlinarith [mul_le_mul_of_nonneg_left hI (sq_nonneg r)]
  apply le_min
  · nlinarith
  · have := mul_le_mul_of_nonneg_left hq2 hK; linarith

/-- Sharp capped form of `straight_trial_radial_bound` (same hypotheses): `|∂_r u| ≤ radialCap3 r / r`. -/
theorem straight_trial_radial_bound_tight3 {d m w r θ : ℝ} (ha : Admissible d m w) (hw : 0<w)
    (ht : θ ∈ Icc (m-w) (m+w)) (hr : 0<r) (hrL : r≤sectorLength d θ) (hR : r<clipRadius) :
    |deriv (fun s => trial d m w s θ) r| ≤ radialCap3 r / r := by
  let L := sectorLength d θ
  let δ := boundaryCorrection d m w θ
  have hL : 0<L := hr.trans_le hrL
  have hx : |id r| < clipRadius := by simpa [abs_of_pos hr] using hR
  obtain ⟨v,hv,hvb⟩ := harmonics_curve_slope_sharp ha hw (hasDerivAt_id r) (hasDerivAt_const r θ) hx
  have hh := (singular_slope_u3 hr).add (((hv.const_add coreShift).add
    ((((hasDerivAt_id r).div_const L).pow 2).mul_const δ)))
  have HH : deriv (fun s => trial d m w s θ) r = (-1/r+π*r)+(v+2*r*δ/L^2) := by
    apply hh.deriv.trans; dsimp; ring
  have hc := radius_enclosure.1
  have vb' : |v| ≤ 3.56 := by
    refine hvb.trans ?_
    simp only [abs_one, abs_zero, mul_zero, add_zero, mul_one]
    rw [div_le_iff₀ (by linarith)]
    have := harmonicK_le
    nlinarith
  have hδ : |δ| ≤ 0.902 := boundaryCorrection_bound_t3 ha ht
  have hI := inverse_length_u3 ha ht
  have hcap := ratio_cap_u3 hr hrL hI (by norm_num : (0:ℝ) ≤ 1.804)
  have H : |2*r^2*δ/L^2| ≤ min 1.804 (22.7304*r^2) := by
    rw [show 2*r^2*δ/L^2 = (2*δ)*(r^2/L^2) by ring, abs_mul, abs_of_nonneg (by positivity : 0 ≤ r^2/L^2),
      abs_mul, abs_two]
    have h1 : 2 * |δ| * (r^2/L^2) ≤ 1.804*(r^2/L^2) :=
      mul_le_mul_of_nonneg_right (by linarith) (by positivity)
    refine h1.trans (hcap.trans_eq ?_)
    norm_num
  have hpi := mul_le_mul_of_nonneg_left pi_lt_d2.le (sq_nonneg r)
  have hexp : deriv (fun s => trial d m w s θ) r * r = (-1+π*r^2) + v*r + 2*r^2*δ/L^2 := by
    rw [HH]; field_simp; ring
  rw [le_div_iff₀ hr, ← abs_of_pos hr, ← abs_mul, abs_of_pos hr, hexp]
  have h₁ : |-1+π*r^2| ≤ 1 + π*r^2 := by
    apply (abs_add_le ..).trans
    rw [abs_neg, abs_one, abs_of_nonneg (by positivity)]
  have h₂ : |v*r| ≤ 3.56*r := by rw [abs_mul, abs_of_pos hr]; exact mul_le_mul_of_nonneg_right vb' hr.le
  have h₃ := abs_add_le ((-1+π*r^2) + v*r) (2*r^2*δ/L^2)
  have h₄ := abs_add_le (-1+π*r^2) (v*r)
  unfold radialCap3
  linarith

/-- Sharp capped form of `straight_trial_angular_bound` (same hypotheses): `|∂_θ u| ≤ angularCap3 r`. -/
theorem straight_trial_angular_bound_tight3 {d m w r θ : ℝ} (ha : Admissible d m w) (hw : 0<w)
    (ht : θ ∈ Icc (m-w) (m+w)) (hr : 0<r) (hrL : r≤sectorLength d θ) (hR : sectorLength d θ<clipRadius) :
    |deriv (fun t => trial d m w r t) θ| ≤ angularCap3 r := by
  let L := sectorLength d θ
  let T := tan θ
  let δ := boundaryCorrection d m w θ
  have hL : 0 < L := hr.trans_le hrL
  have hrR : |r| < clipRadius := by rw [abs_of_pos hr]; exact hrL.trans_lt hR
  obtain ⟨v,hv,hvb⟩ := harmonics_curve_slope_sharp ha hw (hasDerivAt_const θ r) (hasDerivAt_id θ) hrR
  have hc := radius_enclosure.1
  have hi : |v| ≤ 0.902*r := by
    change |v| ≤ harmonicK*(8.68*|0|+(6*w/π)*|r| *|1|)/clipRadius at hvb
    simp only [abs_zero,mul_zero,zero_add,abs_one,mul_one,abs_of_pos hr] at hvb
    apply hvb.trans
    apply (div_le_iff₀ clip_pos_u3).mpr
    have hw' := (harmonic_width ha).2
    have hw0 := (harmonic_width ha).1
    have hK := harmonicK_le
    have hK0 : 0 ≤ harmonicK := by unfold harmonicK; norm_num
    have h1 := mul_le_mul_of_nonneg_right hw' hr.le
    have h2 := mul_le_mul hK h1 (by positivity) (by norm_num)
    nlinarith
  obtain ⟨b,hb,hm⟩ := facetCorrection_slope_t3 ha hw ht hR
  have hcos := length_slope_u3 (d:=d) (sectorLength_bounds ha ht).1
  have hdiv := (hasDerivAt_const θ r).div hcos hL.ne'
  have H := (((hv.const_add coreShift).add ((hdiv.pow 2).mul hb)).const_add (singularRadial r))
  have he : deriv (fun t => trial d m w r t) θ = v+r^2/L^2*(b-2*δ*T) := by
    apply H.deriv.trans
    dsimp [L,T,δ]
    field_simp [show sectorLength d θ ≠ 0 from hL.ne']
    ring
  have hI := inverse_length_u3 ha ht
  have hcap := ratio_cap_u3 hr hrL hI (by norm_num : (0:ℝ) ≤ 12.93)
  have hn : |r^2/L^2*(b-2*δ*T)| ≤ min 12.93 (162.918*r^2) := by
    rw [abs_mul, abs_of_nonneg (by positivity : 0 ≤ r^2/L^2)]
    have h1 : r^2/L^2*|b-2*δ*T| ≤ 12.93*(r^2/L^2) := by
      rw [mul_comm]; exact mul_le_mul_of_nonneg_right hm (by positivity)
    refine h1.trans (hcap.trans_eq ?_)
    norm_num
  rw [he]
  unfold angularCap3
  exact (abs_add_le ..).trans (add_le_add hi hn)

/-- Sharp capped form of `circular_trial_radial_bound`: `|vertexTrace'(r)| ≤ radialCap3 r / r`
(the proof gives `r|v_r| ≤ 1 + 1.68 r + π r²`). -/
theorem circular_trial_radial_bound_tight3 {r : ℝ} (hr : 0<r) (hR : r<clipRadius) :
    |deriv vertexTrace r| ≤ radialCap3 r / r := by
  have hx : |r|≤clipRadius := by rw [abs_of_pos hr]; exact hR.le
  have hg := (hasSum_geometric_of_lt_one (by norm_num : (0:ℝ)≤1/27) (by norm_num : (1/27:ℝ)<1)).mul_left
    (1/clipRadius)
  have hs := Summable.of_norm_bounded vertex_majorant_summable (fun k => vertex_term_derivative_bound k hx)
  have hb (k : ℕ) : ‖vertexTermDerivative k r‖ ≤ (1/clipRadius)*(1/27:ℝ)^k := by
    apply (vertex_term_derivative_bound k hx).trans
    rw [pow_succ]
    have H : 0 ≤ (1/27:ℝ)^k/clipRadius := div_nonneg (by positivity) clip_pos_u3.le
    calc
      _ = (26/27)*((1/27:ℝ)^k/clipRadius) := by ring
      _ ≤ 1*((1/27:ℝ)^k/clipRadius) := mul_le_mul_of_nonneg_right (by norm_num) H
      _ = _ := by ring
  have h := hs.hasSum.norm_le_of_bounded hg hb
  rw [← vertexTrace_derivative hr hR,Real.norm_eq_abs] at h
  have hc := radius_enclosure.1
  have hi : 1/clipRadius*(1-(1/27:ℝ))⁻¹ ≤ 1.68 := by
    rw [show (1-(1/27:ℝ))⁻¹=27/26 by norm_num, one_div_mul_eq_div, div_le_iff₀ clip_pos_u3]
    nlinarith
  have hS := h.trans hi
  set S := deriv vertexTrace r + 1/r - π*r with hSdef
  have hexp : deriv vertexTrace r * r = (-1+π*r^2) + S*r := by
    rw [hSdef]; field_simp; ring
  rw [le_div_iff₀ hr, ← abs_of_pos hr, ← abs_mul, abs_of_pos hr, hexp]
  have h₁ : |-1+π*r^2| ≤ 1 + π*r^2 := by
    apply (abs_add_le ..).trans
    rw [abs_neg, abs_one, abs_of_nonneg (by positivity)]
  have h₂ : |S*r| ≤ 1.68*r := by rw [abs_mul, abs_of_pos hr]; exact mul_le_mul_of_nonneg_right hS hr.le
  have hpi := mul_le_mul_of_nonneg_left pi_lt_d2.le (sq_nonneg r)
  have hm : 0 ≤ min 1.804 (22.7304*r^2) := le_min (by norm_num) (by positivity)
  unfold radialCap3
  linarith [abs_add_le (-1+π*r^2) (S*r)]


/-! ### Value bounds `|u| ≤ −log r + 2.93` (Chandler: `−log r + 36`) -/

theorem coreShift_abs_sharp : |coreShift| ≤ 1.0465 := by
  have h := coreShift_enclosed
  norm_num [Archive.Endpoints.contains,Archive.CBounds] at h
  exact abs_le.mpr ⟨by linarith [h.1],by linarith [h.2]⟩

private theorem singular_value_u3 {r : ℝ} (hr : 0<r) (hR : r≤clipRadius) :
    |singularRadial r| ≤ -log r+0.6047 := by
  have hl := log_nonpos hr.le (hR.trans (by linarith [radius_enclosure.2]))
  have hq := (sq_le_sq₀ hr.le clip_pos_t3.le).mpr hR
  rw [clipRadius_sq] at hq
  have hp := mul_le_mul pi_lt_d4.le (hq.trans radiusSq_bounds.2.le) (sq_nonneg r) (by norm_num)
  unfold singularRadial
  rw [abs_of_nonneg (by nlinarith [mul_nonneg pi_pos.le (sq_nonneg r)] : 0 ≤ -log r+π*r^2/2)]
  linarith

/-- Sharp form of `straight_trial_value_bound`. -/
theorem straight_trial_value_bound_sharp {d m w r θ : ℝ} (ha : Admissible d m w)
    (ht : θ ∈ Icc (m-w) (m+w)) (hr : 0<r) (hrL : r≤sectorLength d θ) :
    |trial d m w r θ| ≤ -log r+2.93 := by
  let L := sectorLength d θ
  have hL : 0 < L := hr.trans_le hrL
  have hR := hrL.trans (sectorLength_bounds ha ht).2.2
  have ht' : (r/L)^2 ≤ 1 := pow_le_one₀ (div_nonneg hr.le hL.le) ((div_le_one hL).mpr hrL)
  have hh := harmonics_value_bound_sharp ha (show |r|≤clipRadius by rwa [abs_of_pos hr]) ((θ-m)/w)
  have hb := mul_le_mul ht' (boundaryCorrection_bound_t3 ha ht) (abs_nonneg _) (by norm_num)
  change |singularRadial r+(coreShift+harmonics r ((θ-m)/w) w+(r/L)^2*boundaryCorrection d m w θ)| ≤ _
  apply (abs_add_le ..).trans
  have h := abs_add_le (coreShift+harmonics r ((θ-m)/w) w) ((r/L)^2*boundaryCorrection d m w θ)
  rw [abs_mul,abs_of_nonneg (sq_nonneg (r/L))] at h
  linarith only [h,abs_add_le coreShift (harmonics r ((θ-m)/w) w),hb,hh,coreShift_abs_sharp,
    singular_value_u3 hr hR]

/-- Sharp form of `circular_trial_value_bound`. -/
theorem circular_trial_value_bound_sharp {r : ℝ} (hr : 0<r) (hR : r≤clipRadius) :
    |vertexTrace r| ≤ -log r+2.93 := by
  let z := polarPoint r (π/6)
  have hn : ‖z‖ = r := (polarPoint_norm ..).trans (abs_of_pos hr)
  have hz : ‖z‖ ≤ clipRadius := hn ▸ hR
  have h := thetaPotential_in_clip hz (norm_pos_iff.mp (hn ▸ hr))
  rw [hn] at h
  change |Triangular.thetaPotential z-vertexValue| ≤ _
  rw [h]
  have hh := (Complex.abs_re_le_norm (harmonicField z)).trans (harmonicField_norm_sharp hz)
  have hK : harmonicK/6 ≤ 0.04238 := by unfold harmonicK; norm_num
  have hw : Triangular.etaConstant-log r+π*r^2/2+(harmonicField z).re-vertexValue =
      singularRadial r+coreShift+(harmonicField z).re := by unfold singularRadial coreShift; ring
  rw [hw]
  apply (abs_add_le ..).trans
  linarith only [abs_add_le (singularRadial r) coreShift,hh,hK,singular_value_u3 hr hR,coreShift_abs_sharp]

/-- Copy of the private `signed_trial_bounds` (`SphericalSectorFields.lean:68`) with the capped bounds. -/
private theorem signed_trial_bounds_u3 {d m w r θ : ℝ} (ha : Admissible d |m| w) (hw : 0<w)
    (ht : θ ∈ Icc (m-w) (m+w)) (hr : 0<r) (hrL : r≤sectorLength d θ) (hL : sectorLength d θ<clipRadius) :
    |trial d m w r θ|≤ -log r+2.93 ∧ |deriv (fun s => trial d m w s θ) r|≤radialCap3 r / r ∧
      |deriv (fun t => trial d m w r t) θ|≤angularCap3 r := by
  by_cases hm : 0≤m
  · rw [abs_of_nonneg hm] at ha
    exact ⟨straight_trial_value_bound_sharp ha ht hr hrL,
      straight_trial_radial_bound_tight3 ha hw ht hr hrL (hrL.trans_lt hL),
      straight_trial_angular_bound_tight3 ha hw ht hr hrL hL⟩
  rw [abs_of_neg (not_le.mp hm)] at ha
  have ht' : -θ∈Icc (-m-w) (-m+w) := ⟨by linarith [ht.2],by linarith [ht.1]⟩
  have he (s t : ℝ) : trial d (-m) w s (-t)=trial d m w s t := by simp only [trial,trialRegular_reflect]
  have hleq : sectorLength d (-θ)=sectorLength d θ := by simp [sectorLength]
  have hA := straight_trial_value_bound_sharp ha ht' hr (hleq.symm ▸ hrL)
  have hR := straight_trial_radial_bound_tight3 ha hw ht' hr (hleq.symm ▸ hrL) (hrL.trans_lt hL)
  have hT := straight_trial_angular_bound_tight3 ha hw ht' hr (hleq.symm ▸ hrL) (hleq.symm ▸ hL)
  have heθ : (fun t => trial d (-m) w r t)=fun t => trial d m w r (-t) :=
    funext (fun t => by simpa only [neg_neg] using he r (-t))
  rw [heθ,deriv_comp_neg,neg_neg,abs_neg] at hT
  simpa only [he] using And.intro hA (And.intro hR hT)

/-- Copy of `straight_physical_bounds` (`SphericalSectorFields.lean:87`) with the capped bounds. -/
theorem straight_physical_bounds_tight3 {N : ℕ} (hN : 0<N) {X : Configuration N} (hs : Separated X (2/sqrt N))
    (i : Fin N) {a : ℂ} (ha : a∈siteSet X i (densityScale N))
    (hne : (facetParameters (↑(siteSet X i (densityScale N))) clipRadius a).Nonempty) {θ r : ℝ}
    (ht : θ∈Ioo (facetLower (↑(siteSet X i (densityScale N))) clipRadius a)
      (facetUpper (↑(siteSet X i (densityScale N))) clipRadius a))
    (hr : 0<r) (hrL : r≤sectorLength (‖a‖/2) θ) :
    let S := siteSet X i (densityScale N)
    let u := facetUnit a θ
    |directionField S u r|≤ -log r+2.93 ∧ |deriv (directionField S u) r|≤radialCap3 r / r ∧
      |directionDerivative S u r|≤angularCap3 r := by
  let S := siteSet X i (densityScale N)
  let m := facetMid (↑S) clipRadius a
  let w := facetWidth (↑S) clipRadius a
  let L := sectorLength (‖a‖/2) θ
  let u := facetUnit a θ
  have hn : ∀ b∈S, b≠0 := fun _ h => siteSet_nonzero hN hs i h
  have ht' : θ∈Icc (m-w) (m+w) := by
    dsimp [m,w,facetMid,facetWidth]; exact ⟨by linarith [ht.1],by linarith [ht.2]⟩
  have hw : 0<w := by dsimp [w,facetWidth]; linarith [ht.1,ht.2]
  have hco : (↑S : Set ℂ)=effectiveSites X i (densityScale N) := Set.Finite.coe_toFinset _
  have had : Admissible (‖a‖/2) |m| w := by
    unfold m w; rw [hco]; apply physical_facet_admissible hN hs i ((effectiveSites_finite ..).mem_toFinset.mp ha)
    simpa only [←hco] using hw
  have hθc := show θ∈Icc _ _ from ⟨ht.1.le,ht.2.le⟩
  obtain ⟨hu,hlen,hang⟩ := facet_angular_interval hn clip_pos_u3 ha hne hθc
  have hpoint : cellExit S clipRadius u • u ∈ facetPoints (↑S) clipRadius a :=
    ⟨cellExit_mem S hn clip_pos_u3 hu.1,hu.2⟩
  have hnorm : ‖cellExit S clipRadius u • u‖=L := by
    rw [norm_smul,Real.norm_eq_abs,abs_of_pos (cellExit_pos S clip_pos_u3 _),hu.1,mul_one,hlen]
  have hR : L<clipRadius := by
    apply lt_of_le_of_ne (hnorm ▸ (clippedPlanarCell_mem.mp hpoint.1).1)
    intro h
    have hh := shared_circle_is_endpoint (hn a ha) hpoint (hnorm.trans h)
    rw [hang] at hh
    rcases hh with he|he <;> unfold facetMid facetWidth at he <;> linarith [ht.1,ht.2]
  have hf : directionField S u=fun s => trial (‖a‖/2) m w s θ :=
    funext fun s => straight_directionField hn ha hne hθc s
  dsimp only
  rw [show siteSet X i (densityScale N)=S from rfl,show facetUnit a θ=u from rfl,hf,
    straight_directionDerivative hn ha hne ht]
  exact signed_trial_bounds_u3 had hw ht' hr hrL hR

end SphericalLogEnergy.MetricBudget
