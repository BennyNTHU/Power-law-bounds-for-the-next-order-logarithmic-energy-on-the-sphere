import SphericalRayMetricBudget
import LowerBound.TrialBoundsSharp

/-!
# Sharp-capped Dirichlet metric-transfer budget: one cut ray

K-audit §5.2 step 5, first part (`tasks/E-in/K2b-lean.md` §4). Same as `Paper2.MetricBudgetRay2`, with the caps of
`Paper2.TrialBoundsSharp` (`|δ| ≤ 0.902`, `|b − 2δ tanθ| ≤ 12.93`, sharp harmonic slopes):
`r|v_r| ≤ radialCap3 r = 1 + 3.56r + 3.15r² + min(1.804, 22.7304r²)`,
`|v_θ| ≤ angularCap3 r = 0.902r + min(12.93, 162.918r²)`. Split at `s = 0.28172` as before.
The mass majorant uses the sharp value bound `|u| ≤ −log r + 2.93` (Chandler: `36`), giving `32.09`
in place of `322.209`.

Main results (namespace `SphericalLogEnergy.MetricBudget`):
* `dirichlet_transfer_constant_tight3` : `2π ∫₀^c dirichletMajorantTight3 < 214.255` (stage 1: `267559.87`; K2:
  `2425407.53`; Chandler: `4817583.975`);
* `all_ray_metric_cost_tight3` : `N·2π·rayMetricCostTight3 N < 214.255 + 32.09`;
* `physical_ray_lower_at_cut_tight3`.
-/

noncomputable section
open Real Set Filter MeasureTheory
open scoped Topology
namespace SphericalLogEnergy.MetricBudget
open SphericalLogEnergy SphericalLogEnergy.Sector

/-- Pointwise transfer with the capped bounds. -/
theorem pointwise_gradient_transfer_tight3 {r radial angular : ℝ} (hr : 0 < r)
    (hrd : |radial| ≤ radialCap3 r / r) (hang : |angular| ≤ angularCap3 r) :
    (radial^2 + angular^2/r^2)*r^2 ≤ radialCap3 r^2 + angularCap3 r^2 := by
  have h₁ : |radial| * r ≤ radialCap3 r := (le_div_iff₀ hr).mp hrd
  have h₂ := pow_le_pow_left₀ (mul_nonneg (abs_nonneg _) hr.le) h₁ 2
  rw [mul_pow, sq_abs] at h₂
  have h₃ := pow_le_pow_left₀ (abs_nonneg _) hang 2
  rw [sq_abs] at h₃
  rw [add_mul, div_mul_cancel₀ _ (pow_ne_zero _ hr.ne')]
  linarith

/-- The capped Dirichlet majorant. -/
def dirichletMajorantTight3 (r : ℝ) := (radialCap3 r^2 + angularCap3 r^2)*r

theorem dirichletMajorantTight3_nonneg {r : ℝ} (hr : 0 ≤ r) : 0 ≤ dirichletMajorantTight3 r := by
  unfold dirichletMajorantTight3; positivity

theorem dirichletMajorantTight3_continuous : Continuous dirichletMajorantTight3 := by
  unfold dirichletMajorantTight3 radialCap3 angularCap3
  fun_prop

/-- Capped form of `physical_dirichlet_error`. -/
theorem physical_dirichlet_error_tight3 {N : ℕ} (hN : 0<N) {r vr vθ : ℝ} (hr : 0<r)
    (hvr : |vr|≤radialCap3 r/r) (hvθ : |vθ|≤angularCap3 r) :
    |physicalDirichletDensity (densityScale N) r vr vθ-flatDirichletDensity r vr vθ| ≤
      dirichletMajorantTight3 r/N := by
  let ρ := densityScale N
  let a := gnomonicFactor ρ r
  let x := r^2/ρ^2
  have hρ : 0<ρ := by unfold ρ densityScale; positivity
  have ha : 0<a := by unfold a gnomonicFactor; positivity
  have hx : 0≤x := by dsimp [x]; positivity
  obtain ⟨h₁,h₂,h₃,h₄,_,_⟩ := metric_factor_bounds hx
  change 0≤a-1 at h₁
  change a-1≤x/2 at h₂
  change 0≤1-a⁻¹ at h₃
  change 1-a⁻¹≤x/2 at h₄
  have hρeq : ρ^2=N/(4*π) := sq_sqrt (by positivity)
  have hfront : x/(4*π)=r^2/N := by dsimp [x]; rw [hρeq]; field_simp
  have hA : 0≤r*vr^2 := by positivity
  have hB : 0≤vθ^2/r := by positivity
  have alg : physicalDirichletDensity ρ r vr vθ-flatDirichletDensity r vr vθ =
      ((a-1)*(r*vr^2)-(1-a⁻¹)*(vθ^2/r))/(2*π) := by
    change (r*a*vr^2+vθ^2/(r*a))/(2*π)-(r*vr^2+vθ^2/r)/(2*π)=_
    field_simp [ha.ne',hr.ne',pi_ne_zero]; ring
  rw [show densityScale N=ρ from rfl,alg,abs_div,abs_of_pos (by positivity : 0<2*π)]
  apply le_trans (div_le_div_of_nonneg_right (abs_sub ..) (by positivity : 0≤2*π))
  rw [abs_of_nonneg (mul_nonneg h₁ hA),abs_of_nonneg (mul_nonneg h₃ hB)]
  calc
    _ ≤ ((x/2)*(r*vr^2)+(x/2)*(vθ^2/r))/(2*π) := by gcongr
    _ = ((vr^2+vθ^2/r^2)*r^2)*r/N := by
      have he : ((x/2)*(r*vr^2)+(x/2)*(vθ^2/r))/(2*π)=(r*vr^2+vθ^2/r)*(x/(4*π)) := by ring
      rw [he,hfront]; field_simp [hr.ne']
    _ ≤ _ := by
      unfold dirichletMajorantTight3
      gcongr; exact pointwise_gradient_transfer_tight3 hr hvr hvθ

/-- Quadratic-branch polynomial majorant (valid for `r ≥ 0`). -/
def majorantLow3 (r : ℝ) := ((1+3.56*r+25.8804*r^2)^2+(0.902*r+162.918*r^2)^2)*r
/-- Constant-branch polynomial majorant (valid for `r ≥ 0`). -/
def majorantHigh3 (r : ℝ) := ((2.804+3.56*r+3.15*r^2)^2+(12.93+0.902*r)^2)*r

theorem majorant_le_low2 {r : ℝ} (hr : 0 ≤ r) : dirichletMajorantTight3 r ≤ majorantLow3 r := by
  unfold dirichletMajorantTight3 majorantLow3
  apply mul_le_mul_of_nonneg_right _ hr
  have hR0 := (radialCap3_pos hr).le
  have hA0 := angularCap3_nonneg hr
  have hR : radialCap3 r ≤ 1+3.56*r+25.8804*r^2 := by
    unfold radialCap3; linarith [min_le_right (1.804:ℝ) (22.7304*r^2)]
  have hA : angularCap3 r ≤ 0.902*r+162.918*r^2 := by
    unfold angularCap3; linarith [min_le_right (12.93:ℝ) (162.918*r^2)]
  gcongr

theorem majorant_le_high2 {r : ℝ} (hr : 0 ≤ r) : dirichletMajorantTight3 r ≤ majorantHigh3 r := by
  unfold dirichletMajorantTight3 majorantHigh3
  apply mul_le_mul_of_nonneg_right _ hr
  have hR0 := (radialCap3_pos hr).le
  have hA0 := angularCap3_nonneg hr
  have hR : radialCap3 r ≤ 2.804+3.56*r+3.15*r^2 := by
    unfold radialCap3; linarith [min_le_left (1.804:ℝ) (22.7304*r^2)]
  have hA : angularCap3 r ≤ 12.93+0.902*r := by
    unfold angularCap3; linarith [min_le_left (12.93:ℝ) (162.918*r^2)]
  gcongr

theorem integral_majorantLow3 (a b : ℝ) : (∫ r in a..b, majorantLow3 r) =
    (b^2-a^2)/2+7.12*(b^3-a^3)/3+65.248004*(b^4-a^4)/4+478.17252*(b^5-a^5)/5
      +27212.06982816*(b^6-a^6)/6 := by
  have eqn (r : ℝ) : majorantLow3 r =
      r^1+7.12*r^2+65.248004*r^3+478.17252*r^4+27212.06982816*r^5 := by
    unfold majorantLow3; ring
  simp_rw [eqn]
  rw [intervalIntegral.integral_add, intervalIntegral.integral_add, intervalIntegral.integral_add,
    intervalIntegral.integral_add]
  all_goals first
    | exact Continuous.intervalIntegrable (by fun_prop) _ _
    | (simp only [intervalIntegral.integral_const_mul, integral_pow]; ring)

theorem integral_majorantHigh3 (a b : ℝ) : (∫ r in a..b, majorantHigh3 r) =
    175.047316*(b^2-a^2)/2+43.2902*(b^3-a^3)/3+31.152404*(b^4-a^4)/4+22.428*(b^5-a^5)/5
      +9.9225*(b^6-a^6)/6 := by
  have eqn (r : ℝ) : majorantHigh3 r =
      175.047316*r^1+43.2902*r^2+31.152404*r^3+22.428*r^4+9.9225*r^5 := by
    unfold majorantHigh3; ring
  simp_rw [eqn]
  rw [intervalIntegral.integral_add, intervalIntegral.integral_add, intervalIntegral.integral_add,
    intervalIntegral.integral_add]
  all_goals first
    | exact Continuous.intervalIntegrable (by fun_prop) _ _
    | (simp only [intervalIntegral.integral_const_mul, integral_pow]; ring)

private theorem clip_bounds_mb3 : 0.28172 ≤ clipRadius ∧ clipRadius ≤ 0.62040323940139975 :=
  ⟨by linarith [radius_enclosure.1], radius_enclosure.2⟩

/-- `2π ∫₀^c dirichletMajorantTight3 < 214.255` (the bound evaluates to 214.25467; exact `min` integral 214.25467). -/
theorem dirichlet_transfer_constant_tight3 :
    2*π*(∫ r in (0:ℝ)..clipRadius, dirichletMajorantTight3 r) < 214.255 := by
  obtain ⟨hs, hcu⟩ := clip_bounds_mb3
  set c := clipRadius with hc
  have hc0 : 0 ≤ c := by linarith
  have hi : IntervalIntegrable dirichletMajorantTight3 volume 0 0.28172 :=
    dirichletMajorantTight3_continuous.intervalIntegrable ..
  have hi' : IntervalIntegrable dirichletMajorantTight3 volume 0.28172 c :=
    dirichletMajorantTight3_continuous.intervalIntegrable ..
  have hsplit := intervalIntegral.integral_add_adjacent_intervals hi hi'
  have h1 : (∫ r in (0:ℝ)..0.28172, dirichletMajorantTight3 r) ≤ ∫ r in (0:ℝ)..0.28172, majorantLow3 r := by
    apply intervalIntegral.integral_mono_on (by norm_num) hi ((show Continuous majorantLow3 by unfold majorantLow3; fun_prop).intervalIntegrable _ _)
    intro r hr; exact majorant_le_low2 hr.1
  have h2 : (∫ r in (0.28172:ℝ)..c, dirichletMajorantTight3 r) ≤ ∫ r in (0.28172:ℝ)..c, majorantHigh3 r := by
    apply intervalIntegral.integral_mono_on hs hi' ((show Continuous majorantHigh3 by unfold majorantHigh3; fun_prop).intervalIntegrable _ _)
    intro r hr; exact majorant_le_high2 (by linarith [hr.1])
  rw [integral_majorantLow3] at h1
  rw [integral_majorantHigh3] at h2
  have p2 := pow_le_pow_left₀ hc0 hcu 2
  have p3 := pow_le_pow_left₀ hc0 hcu 3
  have p4 := pow_le_pow_left₀ hc0 hcu 4
  have p5 := pow_le_pow_left₀ hc0 hcu 5
  have p6 := pow_le_pow_left₀ hc0 hcu 6
  set U : ℝ := ((0.28172:ℝ)^2-0^2)/2+7.12*((0.28172:ℝ)^3-0^3)/3+65.248004*((0.28172:ℝ)^4-0^4)/4
      +478.17252*((0.28172:ℝ)^5-0^5)/5+27212.06982816*((0.28172:ℝ)^6-0^6)/6
      +(175.047316*((0.62040323940139975:ℝ)^2-0.28172^2)/2+43.2902*((0.62040323940139975:ℝ)^3-0.28172^3)/3
        +31.152404*((0.62040323940139975:ℝ)^4-0.28172^4)/4+22.428*((0.62040323940139975:ℝ)^5-0.28172^5)/5
        +9.9225*((0.62040323940139975:ℝ)^6-0.28172^6)/6) with hU
  have hI : (∫ r in (0:ℝ)..c, dirichletMajorantTight3 r) ≤ U := by
    rw [← hsplit, hU]; linarith
  have hπ : π < 3.14159265358979323847 := pi_lt_d20
  have hU0 : 0 < U := by rw [hU]; norm_num
  calc 2*π*(∫ r in (0:ℝ)..c, dirichletMajorantTight3 r) ≤ 2*π*U := by gcongr
    _ < 2*3.14159265358979323847*U := by gcongr
    _ < 214.255 := by rw [hU]; norm_num

/-! ### Mass transfer with the sharp value bound `|u| ≤ −log r + 2.93` -/

/-- Mass majorant with the sharp value bound (Chandler's `massMajorant` has `36`). -/
def massMajorant3 (r : ℝ) := (-log r+2.93)*r^3

/-- Copy of `physical_mass_error` with `2.93` for `36`. -/
theorem physical_mass_error3 {N : ℕ} (hN : 0<N) {r z : ℝ} (hr : 0<r) (hz : |z|≤ -log r+2.93) :
    |physicalMassDensity (densityScale N) r z-2*r*z|≤(12*π/N)*((-log r+2.93)*r^3) := by
  let ρ := densityScale N
  let a := gnomonicFactor ρ r
  have hρ : 0<ρ := by unfold ρ densityScale; positivity
  obtain ⟨_,_,_,_,hlo,hhi⟩ := metric_factor_bounds (show 0≤r^2/ρ^2 by positivity)
  change 0≤1-a⁻¹^3 at hlo
  change 1-a⁻¹^3≤3*(r^2/ρ^2)/2 at hhi
  have hρeq : ρ^2=N/(4*π) := sq_sqrt (by positivity)
  have he : physicalMassDensity ρ r z-2*r*z= -(2*r*z*(1-a⁻¹^3)) := by
    change 2*r*z/a^3-2*r*z=_
    rw [div_eq_mul_inv,inv_pow]; ring
  rw [show densityScale N=ρ from rfl,he,abs_neg,abs_mul,abs_of_nonneg hlo,abs_mul,
    abs_of_pos (by positivity : 0<2*r)]
  calc
    _ ≤ 2*r*(-log r+2.93)*(3*(r^2/ρ^2)/2) := by
      have hzpos := (abs_nonneg z).trans hz
      gcongr
    _ = _ := by rw [hρeq]; field_simp; ring

theorem radial_mass_integral3 {R : ℝ} (hR : 0 ≤ R) :
    (∫ r in (0:ℝ)..R, (-log r+2.93)*r^3) = R^4*(-log R/4+1/16+0.7325) := by
  let F := fun r : ℝ => r^4*(-log r/4+1/16+0.7325)
  have hcont : Continuous F := by
    have e : F = fun r : ℝ => -(r^3*(r*log r))/4+r^4*(1/16+0.7325) := by
      funext r; dsimp [F]; ring
    rw [e]
    exact ((continuous_id.pow 3).mul continuous_mul_log).neg.div_const 4 |>.add
      ((continuous_id.pow 4).mul continuous_const)
  have hc : Continuous (fun r : ℝ => (-log r+2.93)*r^3) := by
    have e (r : ℝ) : (-log r+2.93)*r^3 = -(r^2*(r*log r))+2.93*r^3 := by ring
    simp_rw [e]
    exact ((continuous_id.pow 2).mul continuous_mul_log).neg.add (continuous_const.mul (continuous_id.pow 3))
  have hd (r : ℝ) (h : r ∈ Ioo 0 R) : HasDerivAt F ((-log r+2.93)*r^3) r := by
    have H := ((hasDerivAt_pow 4 r).mul
      ((((hasDerivAt_log h.1.ne').neg.div_const 4).add_const (1/16)).add_const 0.7325))
    apply H.congr_deriv
    dsimp
    field_simp [h.1.ne']
    ring
  simpa [F] using intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le hR
    hcont.continuousOn hd (hc.intervalIntegrable ..)

theorem mass_transfer_constant3 :
    12 * π * (2 * π * clipRadius^4 * (-log clipRadius / 4 + 1/16 + 0.7325)) < 32.09 := by
  have hr : 0.6204032 ≤ clipRadius := le_sqrt_of_sq_le (by linarith [radiusSq_bounds.1])
  have he := sum_le_exp_of_nonneg (by norm_num : 0 ≤ (0.4774:ℝ)) 9
  norm_num [Finset.sum_range_succ, Nat.factorial] at he
  have hlog : -log clipRadius ≤ 0.4774 := by
    rw [← log_inv, log_le_iff_le_exp (by positivity)]
    rw [inv_le_comm₀ (by positivity) (by positivity)]
    apply le_trans _ hr
    rw [inv_le_comm₀ (by positivity) (by norm_num)]
    linarith
  rw [show clipRadius^4 = (clipRadius^2)^2 by ring, clipRadius_sq]
  have hR : 0 ≤ radiusSq := by linarith [radiusSq_bounds.1]
  have h₁ : 0 ≤ -log clipRadius := neg_nonneg.mpr (log_nonpos (by linarith)
    (sqrt_le_iff.mpr ⟨by norm_num, by linarith [radiusSq_bounds.2]⟩))
  apply lt_of_le_of_lt (b := (12 * 3.141593 * (2 * 3.141593 * 0.38490018^2 * (0.4774 / 4 + 1/16 + 0.7325)):ℝ))
  · gcongr <;> linarith [pi_lt_d6, radiusSq_bounds.2]
  · norm_num

theorem integrated_mass_majorant3 :
    12*π*(2*π*(∫ r in (0:ℝ)..clipRadius, massMajorant3 r)) < 32.09 := by
  unfold massMajorant3
  rw [radial_mass_integral3 (show 0 ≤ clipRadius from sqrt_nonneg _)]
  convert mass_transfer_constant3 using 1
  ring

/-- Per-ray metric cost with the sharp-capped Dirichlet majorant and the sharp mass majorant. -/
def rayMetricCostTight3 (N : ℕ) :=
  (∫ r in (0:ℝ)..clipRadius, dirichletMajorantTight3 r)/(N:ℝ) + 12*π/N*(∫ r in (0:ℝ)..clipRadius, massMajorant3 r)

/-- Sharp form of `all_ray_metric_cost`: `N·2π·rayMetricCostTight3 N < 214.255 + 32.09`. -/
theorem all_ray_metric_cost_tight3 {N : ℕ} (hN : 0<N) : N*(2*π)*rayMetricCostTight3 N < 214.255+32.09 := by
  have hn : (N:ℝ)≠0 := Nat.cast_ne_zero.mpr hN.ne'
  rw [rayMetricCostTight3]
  calc
    _ = 2*π*(∫ r in (0:ℝ)..clipRadius, dirichletMajorantTight3 r)
          +12*π*(2*π*(∫ r in (0:ℝ)..clipRadius, massMajorant3 r)) := by field_simp
    _ < _ := add_lt_add dirichlet_transfer_constant_tight3 integrated_mass_majorant3

private theorem massMajorant_continuous_mb3 : Continuous massMajorant3 := by
  have he : massMajorant3=fun r => -(r^2*(r*log r))+2.93*r^3 := by funext r; unfold massMajorant3; ring
  rw [he]
  exact ((continuous_id.pow 2).mul continuous_mul_log).neg.add (continuous_const.mul (continuous_id.pow 3))

private theorem innerMass_continuous_mb3 : Continuous (fun r : ℝ => 2*r*(-log r+36)) := by
  have he : (fun r : ℝ => 2*r*(-log r+36))=fun r => -2*(r*log r)+72*r := by funext r; ring
  rw [he]
  exact (continuous_const.mul continuous_mul_log).add (continuous_const.mul continuous_id)

private theorem clip_le_one_mb3 : clipRadius≤1 := sqrt_le_iff.mpr ⟨by norm_num,by linarith [radiusSq_bounds.2]⟩

private theorem flatMass_continuousOn_mb3 {V : ℝ → ℝ} {L : ℝ} (hV : HasLipschitzBoundOn V (Icc 0 L)) :
    ContinuousOn (flatMass V) (Icc 0 L) := by
  obtain ⟨_,hv⟩ := hV
  have he : flatMass V = fun r => -2*(r*log r)+π*r^3+2*r*V r := by funext r; unfold flatMass singularRadial; ring
  rw [he]
  exact (((continuous_const.mul continuous_mul_log).add (continuous_const.mul (continuous_id.pow 3))).continuousOn).add
    ((continuous_const.mul continuous_id).continuousOn.mul hv.continuousOn)

private theorem massMajorant_nonnegative_mb3 {r : ℝ} (hr : r∈Ioc 0 clipRadius) : 0≤massMajorant3 r := by
  apply mul_nonneg _ (pow_nonneg hr.1.le 3)
  linarith [log_nonpos hr.1.le (hr.2.trans clip_le_one_mb3)]

/-- Copy of Chandler's `physical_ray_lower_at_cut` with the capped cost `rayMetricCostTight3`. -/
theorem physical_ray_lower_at_cut_tight3 {N : ℕ} (hN : 0<N) {V A B : ℝ → ℝ} {δ L K M : ℝ}
    (hδ : 0<δ) (hle : δ≤L) (hR : L≤clipRadius) (hV : HasLipschitzBoundOn V (Icc 0 L))
    (hm : Measurable B) (he : EqOn A B (Ioo 0 L))
    (hK : 0≤K) (hbound : ∀ r ∈ Ioo 0 L, ‖B r‖≤r*K)
    (hδV : |V δ-V 0|≤M*δ)
    (hz : ∀ r∈Ioo 0 L, |singularRadial r+V r|≤ -log r+2.93)
    (hgrad : ∀ r∈Ioo 0 L, |deriv (fun t => singularRadial t+V t) r|≤radialCap3 r/r ∧ |A r|≤angularCap3 r) :
    rayBoundary V L-(∫ r in (0:ℝ)..L, regularRayDensity V A r)/(2*π)
      -innerError (V 0) M δ-innerMassCost δ-rayMetricCostTight3 N ≤
      -(∫ r in (0:ℝ)..L, physicalMassDensity (densityScale N) r (singularRadial r+V r))
      -(∫ r in δ..L, physicalDirichletDensity (densityScale N) r (deriv (fun t => singularRadial t+V t) r) (A r))
      +log δ⁻¹/(2*π)+V 0/π := by
  let Z := fun (t : ℝ) => singularRadial t+V t
  let D := fun r => flatDirichletDensity r (deriv Z r) (A r)
  let P := fun r => physicalDirichletDensity (densityScale N) r (deriv Z r) (A r)
  let H := fun r => physicalMassDensity (densityScale N) r (Z r)
  let F := flatMass V
  have hn : 0<(N:ℝ) := by exact_mod_cast hN
  have hL := hδ.le.trans hle
  have hsub : Icc δ L ⊆ Icc 0 L := Icc_subset_Icc_left hδ.le
  have hsub' : Ioo δ L ⊆ Ioo 0 L := Ioo_subset_Ioo_left hδ.le
  have hρ : 0<densityScale N := by unfold densityScale; positivity
  have hf := flatMass_continuousOn_mb3 hV
  have hFi : IntervalIntegrable F volume 0 L := by apply ContinuousOn.intervalIntegrable; simpa only [uIcc_of_le hL,F] using hf
  have hFP : IntervalIntegrable F volume δ L := by apply ContinuousOn.intervalIntegrable; simpa only [uIcc_of_le hle,F] using hf.mono hsub
  have hF0 : IntervalIntegrable F volume 0 δ := by apply ContinuousOn.intervalIntegrable; simpa only [uIcc_of_le hδ.le,F] using hf.mono (Icc_subset_Icc_right hle)
  have hg (r : ℝ) : 0<gnomonicFactor (densityScale N) r := by unfold gnomonicFactor; positivity
  have hHi : IntervalIntegrable H volume 0 L := by
    apply ContinuousOn.intervalIntegrable
    rw [uIcc_of_le hL]
    apply hf.div (by unfold gnomonicFactor; fun_prop) (fun r _ => (pow_pos (hg r) 3).ne')
  have hDmajor : (∫ r in δ..L, dirichletMajorantTight3 r)≤∫ r in (0:ℝ)..clipRadius, dirichletMajorantTight3 r := by
    apply intervalIntegral.integral_mono_interval hδ.le hle hR _ (dirichletMajorantTight3_continuous.intervalIntegrable ..)
    filter_upwards [ae_restrict_mem (μ := volume) measurableSet_Ioc] with r hr
    exact dirichletMajorantTight3_nonneg hr.1.le
  have hMmajor : (∫ r in (0:ℝ)..L, massMajorant3 r)≤∫ r in (0:ℝ)..clipRadius, massMajorant3 r := by
    apply intervalIntegral.integral_mono_interval le_rfl hL hR _ (massMajorant_continuous_mb3.intervalIntegrable ..)
    filter_upwards [ae_restrict_mem (μ := volume) measurableSet_Ioc] with r hr
    exact massMajorant_nonnegative_mb3 hr
  have hH : (∫ r in (0:ℝ)..L, H r) ≤(∫ r in (0:ℝ)..L, F r)+12*π/N*(∫ r in (0:ℝ)..clipRadius, massMajorant3 r) := by
    apply le_trans _ (add_le_add_right (mul_le_mul_of_nonneg_left hMmajor (by positivity : 0≤12*π/N)) _)
    rw [←intervalIntegral.integral_const_mul,←intervalIntegral.integral_add hFi ((massMajorant_continuous_mb3.intervalIntegrable ..).const_mul _)]
    apply intervalIntegral.integral_mono_on_of_le_Ioo hL hHi (hFi.add ((massMajorant_continuous_mb3.intervalIntegrable ..).const_mul _))
    intro r hr
    have h := le_of_abs_le (physical_mass_error3 hN hr.1 (hz r hr))
    change H r≤F r+12*π/N*massMajorant3 r
    change H r-F r≤12*π/N*massMajorant3 r at h
    linarith
  have hM₀ : (∫ r in (0:ℝ)..δ, F r) ≤ innerMassCost δ := by
    apply intervalIntegral.integral_mono_on_of_le_Ioo hδ.le hF0 (innerMass_continuous_mb3.intervalIntegrable ..)
    intro r hr
    exact mul_le_mul_of_nonneg_left ((le_of_abs_le (hz r ⟨hr.1,hr.2.trans_le hle⟩)).trans (by linarith))
      (by linarith [hr.1] : 0≤2*r)
  have hflat := flat_ray_integrable hδ hle (hV.mono hsub) hm (he.mono hsub') hK (fun r h => hbound r (hsub' h))
  have heD (r : ℝ) (hr : r≠0) : D r = -F r-flatRayDensity V A r := by
    unfold D F flatMass flatRayDensity flatDirichletDensity Z
    field_simp [hr,Real.pi_ne_zero]; ring
  have hD : IntervalIntegrable D volume δ L := by
    apply (hFP.neg.sub hflat).congr
    intro r hr
    have hh : r∈Ioc δ L := by simpa only [uIoc_of_le hle] using hr
    exact (heD r (hδ.trans hh.1).ne').symm
  have hP : (∫ r in δ..L, P r) ≤ (∫ r in δ..L, D r)+(∫ r in (0:ℝ)..clipRadius, dirichletMajorantTight3 r)/N := by
    apply le_trans _ (add_le_add_right (div_le_div_of_nonneg_right hDmajor hn.le) _)
    rw [←intervalIntegral.integral_div,←intervalIntegral.integral_add hD ((dirichletMajorantTight3_continuous.intervalIntegrable ..).div_const _)]
    rw [intervalIntegral.integral_of_le hle,intervalIntegral.integral_of_le hle]
    apply integral_mono_of_nonneg
    · filter_upwards [ae_restrict_mem (μ := volume) measurableSet_Ioc] with r hr
      unfold P physicalDirichletDensity
      exact div_nonneg (add_nonneg (mul_nonneg (mul_nonneg (hδ.trans hr.1).le (hg r).le) (sq_nonneg _))
        (div_nonneg (sq_nonneg _) (mul_nonneg (hδ.trans hr.1).le (hg r).le))) (by positivity)
    · exact (hD.add ((dirichletMajorantTight3_continuous.intervalIntegrable ..).div_const _)).1
    · filter_upwards [ae_restrict_mem (μ := volume) measurableSet_Ioc,ae_restrict_of_ae (volume.ae_ne L)] with r hr hrL
      have hri : r∈Ioo 0 L := ⟨hδ.trans hr.1,lt_of_le_of_ne hr.2 hrL⟩
      obtain ⟨hvr,hvt⟩ := hgrad r hri
      have h := le_of_abs_le (physical_dirichlet_error_tight3 hN hri.1 hvr hvt)
      change P r-D r≤dirichletMajorantTight3 r/N at h
      change P r≤D r+dirichletMajorantTight3 r/N
      linarith
  have hsplit : (∫ r in δ..L, flatRayDensity V A r) = -(∫ r in δ..L, F r)-(∫ r in δ..L, D r) := by
    rw [←intervalIntegral.integral_neg]
    change _ = (∫ r in δ..L, (-F) r)-(∫ r in δ..L, D r)
    rw [←intervalIntegral.integral_sub hFP.neg hD]
    apply intervalIntegral.integral_congr
    intro r hr
    rw [uIcc_of_le hle] at hr
    have ht := heD r (hδ.trans_le hr.1).ne'
    change flatRayDensity V A r = -F r-D r
    linarith only [ht]
  have hcomparison := flat_ray_lower_at_cut hδ hle hV hm he hK hbound hδV
  rw [hsplit] at hcomparison
  have hs := intervalIntegral.integral_add_adjacent_intervals hF0 hFP
  change _ ≤ -(∫ r in (0:ℝ)..L, H r)-(∫ r in δ..L, P r)+log δ⁻¹/(2*π)+V 0/π
  unfold rayMetricCostTight3
  linarith only [hcomparison,hH,hP,hM₀,hs]

end SphericalLogEnergy.MetricBudget
