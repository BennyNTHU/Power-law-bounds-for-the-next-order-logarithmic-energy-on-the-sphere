import SphericalCalibratedLower
import LowerBound.MetricBudgetRay3

/-!
# Sharp-capped Dirichlet metric-transfer budget: sectors, cells, configuration

Continuation of `Paper2.MetricBudgetRay3` (K-audit §5.2 step 5, notes `tasks/E-in/K2b-lean.md`). Verbatim copy of
`Paper2.MetricBudgetSector2` (itself a copy of the vendored `SphericalDirectionalAction`, `SphericalCellSectorAction`,
`configuration_geodesic_lower`) with `rayMetricCostTight` replaced by `rayMetricCostTight3`, the per-ray lemma by
`physical_ray_lower_at_cut_tight3`, and the trial bounds by the capped ones of `Paper2.TrialBoundsSharp`
(`straight_physical_bounds_tight3`, `circular_trial_radial_bound_tight3`). Vendored files are not modified.

Main results (namespace `SphericalLogEnergy.MetricBudget`): `straight_directional_lower_tight3`,
`circular_directional_lower_tight3`, `cell_sector_action_lower_tight3`, and
`configuration_geodesic_lower_tight3 : Σ J_i − N log ρ − N·2π·rayMetricCostTight3 N ≤ orderedEnergy X − background·N²`.
-/

noncomputable section
open Set Real Filter MeasureTheory
open scoped Topology Classical
namespace SphericalLogEnergy.MetricBudget
open SphericalLogEnergy SphericalLogEnergy.Sector

private theorem clip_pos_ms3 : 0<clipRadius := by unfold clipRadius radiusSq; positivity

/-! ### Directional bounds (copy of `SphericalDirectionalAction.lean`) -/

theorem straight_directional_lower_tight3 {N : ℕ} (hN : 0<N) {X : Configuration N} (hs : Separated X (2/sqrt N)) (i : Fin N)
    {a : ℂ} (ha : a∈siteSet X i (densityScale N)) (hne : (facetParameters (↑(siteSet X i (densityScale N))) clipRadius a).Nonempty)
    {θ : ℝ} (ht : θ∈Ioo (facetLower (↑(siteSet X i (densityScale N))) clipRadius a) (facetUpper (↑(siteSet X i (densityScale N))) clipRadius a))
    {δ M : ℝ} (hδ : δ∈Ioc 0 physicalInradius)
    (hM : ∀ φ, |angularField (siteSet X i (densityScale N)) φ δ-singularRadial δ-coreShift|≤M*δ) :
    let S := siteSet X i (densityScale N)
    straightActionDensity (‖a‖/2) (facetMid (↑S) clipRadius a) (facetWidth (↑S) clipRadius a) θ
      -innerError coreShift M δ-innerMassCost δ-rayMetricCostTight3 N ≤ directionalAction S (densityScale N) δ (facetUnit a θ) := by
  let S := siteSet X i (densityScale N)
  let u := facetUnit a θ
  let d := ‖a‖/2
  let m := facetMid (↑S) clipRadius a
  let w := facetWidth (↑S) clipRadius a
  let L := sectorLength d θ
  let V := fun r => trialRegular d m w r θ
  let A := fun r => deriv (trialRegular d m w r) θ
  have hn : ∀ b∈S,b≠0 := fun _ h => siteSet_nonzero hN hs i h
  have htc := show θ∈Icc _ _ from ⟨ht.1.le,ht.2.le⟩
  obtain ⟨hu,he,heθ⟩ := facet_angular_interval hn clip_pos_ms3 ha hne htc
  have hlen := angularExit_bounds hN hs i (a.arg+θ)
  change cellExit S clipRadius (meridianUnit (a.arg+θ)) ∈ Icc physicalInradius clipRadius at hlen
  rw [←facetUnit_angle (hn a ha),he] at hlen
  have hpos : 0<L := physicalInradius_pos.trans_le hlen.1
  have hV := physical_straight_radial_lipschitz hn ha hu
  dsimp only at hV
  rw [heθ] at hV
  obtain ⟨K,P,hP,hmatch⟩ := actual_regular_extension hn ha hne
  let B := fun r => deriv (fun t => extendedRegular P a r t) θ
  have hB : Measurable B := (extendedRegular_measurable_partials (hn a ha) hP).1.comp
    (show Measurable (fun r : ℝ => (r,θ)) from measurable_id.prodMk measurable_const)
  have hag : EqOn A B (Ioo 0 L) := by
    intro r hr
    apply Filter.EventuallyEq.deriv_eq
    filter_upwards [Icc_mem_nhds ht.1 ht.2] with t ht'
    exact hmatch r ⟨hr.1.le,hr.2.le.trans hlen.2⟩ t ht'
  have hv0 : V 0=coreShift := by simpa [V,d,m,w,extendedRegular] using hmatch 0 ⟨le_rfl,clip_pos_ms3.le⟩ θ htc
  have hZ : directionField S u=fun r => singularRadial r+V r := funext fun r => straight_directionField hn ha hne htc r
  have hA (r : ℝ) : directionDerivative S u r=A r := by
    rw [straight_directionDerivative hn ha hne ht]
    change deriv (fun t => singularRadial r+trialRegular d m w r t) θ=deriv (trialRegular d m w r) θ
    simp only [deriv_const_add]
  have hup : |V δ-V 0|≤M*δ := by
    have h := hM (a.arg+θ)
    change |directionField S (meridianUnit (a.arg+θ)) δ-singularRadial δ-coreShift|≤_ at h
    rw [←facetUnit_angle (hn a ha),hZ] at h
    simpa only [add_sub_cancel_left,hv0] using h
  have hR (r : ℝ) (hr : r∈Ioo 0 L) :
      |directionField S u r|≤ -log r+2.93 ∧ |deriv (directionField S u) r|≤radialCap3 r/r ∧
      |directionDerivative S u r|≤angularCap3 r := straight_physical_bounds_tight3 hN hs i ha hne ht hr.1 hr.2.le
  simp only [hZ,hA] at hR
  have hb := physical_ray_lower_at_cut_tight3 hN (V := V) (A := A) hδ.1 (hδ.2.trans hlen.1) hlen.2
    (hV.mono (Icc_subset_Icc_right hlen.2)) hB hag K.coe_nonneg
    (fun r hr => by simpa only [B,abs_of_pos hr.1] using extendedRegular_angular_bound (hn a ha) hP r θ)
    hup (fun r hr => (hR r hr).1) (fun r hr => (hR r hr).2)
  have hborder : singularRadial L+V L=edgeTrace L := trial_on_facet (m := m) (w := w) hpos.ne'
  have hdir : (∫ r in (0:ℝ)..L, regularRayDensity V A r)=sectorDirichlet d m w θ := by
    simp only [sectorDirichlet,regularRayDensity,V,A,L,div_pow]
  rw [rayBoundary,hborder,hdir,hv0] at hb
  change straightActionDensity d m w θ-innerError coreShift M δ-innerMassCost δ-rayMetricCostTight3 N≤
    directionalAction S (densityScale N) δ u
  unfold directionalAction
  dsimp only
  rw [show cellExit S clipRadius u=L from he,hZ,funext hA]
  exact hb

theorem circular_directional_lower_tight3 {S : Finset ℂ} (hn : ∀ a∈S,a≠0) {N : ℕ} (hN : 0<N) {θ δ M : ℝ}
    (hc : meridianUnit θ∈circleDirections S clipRadius) (hu : ∃! k, meridianUnit θ∈sectorDirections S clipRadius k)
    (hδ : δ∈Ioc 0 physicalInradius) (hM : |angularField S θ δ-singularRadial δ-coreShift|≤M*δ) :
    (diskAction-circularLoss)/(2*π)-innerError coreShift M δ-innerMassCost δ-rayMetricCostTight3 N ≤
      directionalAction S (densityScale N) δ (meridianUnit θ) := by
  let Z := fun r => singularRadial r+circleRegular r
  have hle : δ≤clipRadius := hδ.2.trans (min_le_left ..)
  have hv0 : circleRegular 0=coreShift := by simp [circleRegular]
  have hrad (r : ℝ) (hr : r∈Ioo 0 clipRadius) : deriv Z r=deriv vertexTrace r := by
    apply Filter.EventuallyEq.deriv_eq
    filter_upwards [Ioo_mem_nhds hr.1 hr.2] with s hs
    exact circleRegular_represents hs.1 hs.2.le
  have herr : |circleRegular δ-circleRegular 0|≤M*δ := by
    rw [angularField,clippedTrialRay_on_circle hn hc.1 hc.2 hδ.1 hle,←circleRegular_represents hδ.1 hle] at hM
    simpa [hv0] using hM
  have hb := physical_ray_lower_at_cut_tight3 hN (V := circleRegular) (A := fun _ => 0) (B := fun _ => 0)
    hδ.1 hle le_rfl circleRegular_lipschitz measurable_const (fun _ _ => rfl) (K := 0) le_rfl (by simp)
    herr (fun r hr => (circleRegular_represents hr.1 hr.2.le).symm ▸ circular_trial_value_bound_sharp hr.1 hr.2.le)
    (fun r hr => ⟨(hrad r hr).symm ▸ circular_trial_radial_bound_tight3 hr.1 hr.2,
      by simpa using angularCap3_nonneg hr.1.le⟩)
  have hborder := (circleRegular_represents clip_pos_ms3 le_rfl).trans vertexTrace_clip
  have hscore : rayBoundary circleRegular clipRadius-circularLoss/(2*π)=(diskAction-circularLoss)/(2*π) := by
    rw [rayBoundary,hborder]; unfold diskAction; field_simp [Real.pi_ne_zero]; ring
  rw [circleRegular_energy,hscore,hv0] at hb
  unfold directionalAction
  dsimp only
  rw [hc.2]
  apply hb.trans (le_of_eq ?_)
  congr 3
  · apply congrArg Neg.neg
    apply intervalIntegral.integral_congr_ae
    filter_upwards [volume.ae_ne clipRadius] with r hn' hr
    have hh : r∈Ioc 0 clipRadius := by simpa [uIoc_of_le clip_pos_ms3.le] using hr
    rw [circleRegular_represents hh.1 hh.2,(circular_direction_derivatives hn hc hu ⟨hh.1,lt_of_le_of_ne hh.2 hn'⟩).1]
  · apply intervalIntegral.integral_congr_ae
    filter_upwards [volume.ae_ne clipRadius] with r hn' hr
    have hh : r∈Ioc δ clipRadius := by simpa [uIoc_of_le hle] using hr
    have hri : r∈Ioo 0 clipRadius := ⟨hδ.1.trans hh.1,lt_of_le_of_ne hh.2 hn'⟩
    obtain ⟨_,hd,hA⟩ := circular_direction_derivatives hn hc hu hri
    rw [hd,hA,←hrad r hri]

/-! ### Cell bound (copy of `SphericalCellSectorAction.lean`) -/

private theorem facet_direction_integrable_ms3 {F : ℂ → ℝ} (hi : IntegrableOn (fun θ => F (meridianUnit θ)) (Ioo (-π) π))
    {a : ℂ} (ha : a≠0) (l u : ℝ) : IntervalIntegrable (fun θ => F (facetUnit a θ)) volume l u := by
  let f := fun θ => F (meridianUnit θ)
  have hp : Function.Periodic f (2*π) := fun θ => by simp only [f,meridianUnit,cos_add_two_pi,sin_add_two_pi]
  have hπ : -π≤π := by linarith [pi_pos]
  have hi' : IntervalIntegrable f volume (-π) (-π+2*π) := by
    rw [show -π+2*π=π by ring]
    exact (intervalIntegrable_iff_integrableOn_Ioo_of_le hπ).mpr hi
  have hh := (hp.intervalIntegrable (by positivity) hi' (a.arg+l) (a.arg+u)).comp_add_left a.arg
  simpa only [f,add_sub_cancel_left,←facetUnit_angle ha] using hh

private theorem straightActionDensity_integrable_ms3 {S : Finset ℂ} (hn : ∀ a∈S,a≠0) {a : ℂ} (ha : a∈S)
    (hne : (facetParameters (↑S) clipRadius a).Nonempty) :
    let l := facetLower (↑S) clipRadius a
    let u := facetUpper (↑S) clipRadius a
    IntervalIntegrable (straightActionDensity (‖a‖/2) (facetMid (↑S) clipRadius a) (facetWidth (↑S) clipRadius a)) volume l u := by
  let d := ‖a‖/2
  let l := facetLower (↑S) clipRadius a
  let u := facetUpper (↑S) clipRadius a
  let L := sectorLength d
  let C (θ : ℝ) := π*(L θ)^4/8-(L θ)^2/2+log (L θ)/(2*π)-edgeTrace (L θ)*((L θ)^2-1/π)
  have hlu : l≤u := Real.arctan_strictMono.monotone (mul_le_mul_of_nonneg_left
    (csInf_le_csSup hne (facetParameters_compact ..).bddBelow (facetParameters_compact ..).bddAbove) (by norm_num))
  have hC : ContinuousOn C (Icc l u) := by
    intro θ ht
    obtain ⟨hu,he,_⟩ := facet_angular_interval hn clip_pos_ms3 ha hne ht
    have hb := (clippedPlanarCell_mem.mp (cellExit_mem S hn clip_pos_ms3 hu.1)).1
    rw [norm_smul,Real.norm_eq_abs,abs_of_pos (cellExit_pos S clip_pos_ms3 _),hu.1,mul_one,he] at hb
    have hp : 0<L θ := (cellExit_pos S clip_pos_ms3 _).trans_eq he
    have hc := (cos_pos_of_mem_Ioo ⟨(neg_pi_div_two_lt_arctan _).trans_le ht.1,ht.2.trans_lt (arctan_lt_pi_div_two _)⟩).ne'
    have hL : ContinuousAt L θ := by unfold L sectorLength; fun_prop (disch := exact hc)
    have hE := (edgeTrace_smoothAt hp (hb.trans_lt clip_below_spacing)).continuousAt.comp hL
    apply ContinuousAt.continuousWithinAt
    have hpoly := ((continuousAt_const (y := π)).mul (hL.pow 4)).div_const 8 |>.sub ((hL.pow 2).div_const 2)
    exact (hpoly.add ((hL.log hp.ne').div_const (2*π))).sub (hE.mul ((hL.pow 2).sub_const _))
  apply (intervalIntegrable_iff_integrableOn_Ioo_of_le hlu).mpr
  exact ((hC.integrableOn_compact isCompact_Icc).mono Ioo_subset_Icc_self le_rfl).sub ((sectorDirichlet_integrableOn hn ha hne).div_const _)

/-- Copy of `cell_sector_action_lower` with the exact-square cost `rayMetricCostTight3`. -/
theorem cell_sector_action_lower_tight3 {N : ℕ} (hN : 0<N) {X : Configuration N}
    (hs : Separated X (2/sqrt N)) (i : Fin N) {δ M : ℝ} (hδ : δ∈Ioc 0 physicalInradius)
    (hM : ∀ φ, |angularField (siteSet X i (densityScale N)) φ δ-singularRadial δ-coreShift|≤M*δ)
    (hi : IntegrableOn (fun θ => directionalAction (siteSet X i (densityScale N)) (densityScale N) δ (meridianUnit θ)) (Ioo (-π) π)) :
    let S := siteSet X i (densityScale N)
    cellSectorAction S≤(∫ θ in Ioo (-π) π, directionalAction S (densityScale N) δ (meridianUnit θ))
      +2*π*(innerError coreShift M δ+innerMassCost δ+rayMetricCostTight3 N) := by
  let S := siteSet X i (densityScale N)
  let C := innerError coreShift M δ+innerMassCost δ+rayMetricCostTight3 N
  let F (u : ℂ) := directionalAction S (densityScale N) δ u+C
  let q := (diskAction-circularLoss)/(2*π)
  let U := circleDirections S clipRadius
  have hn : ∀ a∈S,a≠0 := fun _ h => siteSet_nonzero hN hs i h
  have hπ : -π≤π := by linarith [pi_pos]
  have hF : IntegrableOn (fun θ => F (meridianUnit θ)) (Ioo (-π) π) := hi.add (integrableOn_const measure_Ioo_lt_top.ne)
  have hmer : Continuous meridianUnit := continuous_iff_continuousAt.mpr (fun θ => (meridianUnit_hasDerivAt θ).continuousAt)
  have hmeas : MeasurableSet (meridianUnit ⁻¹' U) := hmer.measurable (circleDirections_compact S clip_pos_ms3).isClosed.measurableSet
  have hcircle : circularAngle S*(diskAction-circularLoss)/(2*π) ≤ ∫ θ in (-π)..π, U.indicator F (meridianUnit θ) := by
    rw [show circularAngle S*(diskAction-circularLoss)/(2*π)=circularAngle S*q by dsimp [q]; ring,circularAngle,←intervalIntegral.integral_mul_const]
    rw [intervalIntegral.integral_of_le hπ,intervalIntegral.integral_of_le hπ,integral_Ioc_eq_integral_Ioo,integral_Ioc_eq_integral_Ioo]
    have h₁ := ((integrableOn_const (C := (1:ℝ)) measure_Ioo_lt_top.ne : IntegrableOn (fun _ : ℝ => (1:ℝ)) (Ioo (-π) π)).indicator hmeas).mul_const q
    apply integral_mono_ae h₁ (hF.indicator hmeas)
    filter_upwards [ae_unique_physical_sector S hn clip_pos_ms3] with θ hu
    change U.indicator (fun _ => (1:ℝ)) (meridianUnit θ)*q≤U.indicator F (meridianUnit θ)
    by_cases hc : meridianUnit θ∈U
    · simp only [indicator_of_mem hc,one_mul]
      have h := circular_directional_lower_tight3 hn hN hc hu hδ (hM θ)
      dsimp only [F,C,q]
      linarith only [h]
    · simp [indicator_of_notMem hc]
  have hstraight (a : S) : straightAction (‖(a:ℂ)‖/2) (facetMid (↑S) clipRadius a) (facetWidth (↑S) clipRadius a) ≤
      ∫ θ in (-π)..π, (facetDirections S clipRadius a).indicator F (meridianUnit θ) := by
    by_cases hne : (facetParameters (↑S) clipRadius a).Nonempty
    · let l := facetLower (↑S) clipRadius a
      let u := facetUpper (↑S) clipRadius a
      let m := facetMid (↑S) clipRadius a
      let w := facetWidth (↑S) clipRadius a
      have hlu : l≤u := Real.arctan_strictMono.monotone (mul_le_mul_of_nonneg_left
        (csInf_le_csSup hne (facetParameters_compact ..).bddBelow (facetParameters_compact ..).bddAbove) (by norm_num))
      change (∫ t in (m-w)..(m+w), straightActionDensity (‖(a:ℂ)‖/2) m w t)≤_
      rw [facet_angular_integral hn clip_pos_ms3 a.property hne,show m-w=l by dsimp [m,w,l,facetMid,facetWidth]; ring,
        show m+w=u by dsimp [m,w,u,facetMid,facetWidth]; ring]
      apply intervalIntegral.integral_mono_on_of_le_Ioo hlu (straightActionDensity_integrable_ms3 hn a.property hne)
        (facet_direction_integrable_ms3 hF (hn a a.property) l u)
      intro θ hθ
      have h := straight_directional_lower_tight3 hN hs i a.property hne hθ hδ hM
      dsimp only [F,C,m,w]
      dsimp only at h
      linarith only [h]
    · have he := facetDirections_eq_empty_of_no_parameters hn a.property hne
      have ht := Set.not_nonempty_iff_eq_empty.mp hne
      simp [he,straightAction,facetWidth,facetLower,facetMid,facetUpper,ht]
  have hp := integral_over_cell_sectors hn F hF
  rw [Fintype.sum_option] at hp
  have hsum := add_le_add hcircle (Finset.sum_le_sum (s := Finset.univ) (fun a _ => hstraight a))
  change cellSectorAction S≤_
  rw [cellSectorAction,←Finset.sum_coe_sort S]
  apply hsum.trans (le_of_eq ?_)
  apply hp.symm.trans
  change (∫ θ in Ioo (-π) π, directionalAction S (densityScale N) δ (meridianUnit θ)+C)=_
  rw [integral_add hi (integrableOn_const measure_Ioo_lt_top.ne)]
  congr 1
  rw [←integral_Ioc_eq_integral_Ioo,←intervalIntegral.integral_of_le hπ,intervalIntegral.integral_const]
  simp; ring

/-! ### Configuration bound (copy of `configuration_geodesic_lower`, `SphericalCalibratedLower.lean`) -/

private theorem cutoff_tendsTo_ms3 {ρ : ℝ} (hρ : 0<ρ) : Tendsto (fun ε : ℝ => ρ*tan ε) (𝓝[>] 0) (𝓝[>] 0) := by
  apply tendsto_nhdsWithin_iff.mpr
  constructor
  · simpa using (((continuousAt_tan.mpr (by simp : cos (0:ℝ)≠0)).const_mul ρ).tendsto.mono_left nhdsWithin_le_nhds)
  · filter_upwards [self_mem_nhdsWithin (s := Ioi (0:ℝ)),mem_nhdsWithin_of_mem_nhds (Iio_mem_nhds (half_pos pi_pos))] with t h₁ h₂
    exact mul_pos hρ (tan_pos_of_pos_of_lt_pi_div_two h₁ h₂)

private theorem meridian_action_ms3 (S : Finset ℂ) (ρ δ θ : ℝ) :
    directionalAction S ρ δ (meridianUnit θ)=
      -(∫ r in (0:ℝ)..angularExit S θ, physicalMassDensity ρ r (angularField S θ r))-
        (∫ r in δ..angularExit S θ, gnomonicRayDirichlet ρ S θ r)+log δ⁻¹/(2*π)+coreShift/π := by
  simp only [directionalAction,directionDerivative_meridian,angularExit,directionField,angularField,gnomonicRayDirichlet]
  rfl

/-- Copy of `configuration_geodesic_lower` with the exact-square cost `rayMetricCostTight3`. -/
theorem configuration_geodesic_lower_tight3 {N : ℕ} (p : Point) (hN : 0<N) {X : Configuration N}
    (hx : Function.Injective X) (hs : Separated X (2/sqrt N)) :
    (∑ i, cellSectorAction (siteSet X i (densityScale N))) - N*log (densityScale N) -
      (N:ℝ)*(2*π)*rayMetricCostTight3 N ≤ orderedEnergy X-background*(N:ℝ)^2 := by
  let ρ := densityScale N
  let S (i : Fin N) := siteSet X i ρ
  have hρ : 0<ρ := by unfold ρ densityScale; positivity
  choose M hMp hM using angularField_uniform_apex hN hs
  let δ (ε : ℝ) := ρ*tan ε
  have hδ := cutoff_tendsTo_ms3 hρ
  have hδsmall : ∀ᶠ ε in 𝓝[>] (0:ℝ), δ ε∈Ioc 0 physicalInradius := by
    apply hδ.eventually
    filter_upwards [self_mem_nhdsWithin (s := Ioi (0:ℝ)),mem_nhdsWithin_of_mem_nhds (Iio_mem_nhds physicalInradius_pos)] with r hr hR
    exact ⟨hr,(show r<physicalInradius from hR).le⟩
  obtain ⟨D,hD,hl⟩ := placed_gnomonic_comparison p hN hx hs
  let U (ε : ℝ) := ∑ i, innerError coreShift (M i) (δ ε)
  have hU : Tendsto U (𝓝[>] 0) (𝓝 0) := by
    unfold U δ
    simpa only [Finset.sum_const_zero,Function.comp_apply] using (tendsto_finsetSum Finset.univ (fun i _ => (innerError_tendsTo_zero coreShift (M i)).comp hδ))
  have hcost := innerMassCost_tendsTo_zero.comp hδ
  have hlog := radial_cutoff_log hρ
  have hmain := ((tendsto_const_nhds (x := -placedMassSum X)).sub hD).sub ((tendsto_const_nhds (x := (N:ℝ))).mul hlog)
  have hlim := ((hmain.add_const (2*(N:ℝ)*coreShift)).add ((tendsto_const_nhds (x := 2*π)).mul hU)).add
    ((tendsto_const_nhds (x := (N:ℝ)*(2*π))).mul hcost) |>.add_const ((N:ℝ)*(2*π)*rayMetricCostTight3 N)
  have he : ∀ᶠ ε in 𝓝[>] (0:ℝ),
      (∑ i,cellSectorAction (S i)) ≤ -placedMassSum X-(gnomonicDirichletSum X (δ ε)-(N:ℝ)*log ε⁻¹)-
        (N:ℝ)*(log (δ ε)-log ε)+2*(N:ℝ)*coreShift+(2*π)*U ε+
        ((N:ℝ)*(2*π))*innerMassCost (δ ε)+(N:ℝ)*(2*π)*rayMetricCostTight3 N := by
    filter_upwards [hδsmall,eventually_gnomonic_dirichlet_integrable p hN hx hs] with ε hcut hI
    let mass (i : Fin N) (θ : ℝ) := ∫ r in (0:ℝ)..angularExit (S i) θ, physicalMassDensity ρ r (angularField (S i) θ r)
    let dir (i : Fin N) (θ : ℝ) := ∫ r in δ ε..angularExit (S i) θ, gnomonicRayDirichlet ρ (S i) θ r
    have hiM (i : Fin N) : IntegrableOn (mass i) (Ioo (-π) π) := gnomonic_mass_integrable p hN hx hs i
    have hiD (i : Fin N) : IntegrableOn (dir i) (Ioo (-π) π) := hI i
    have hconst (c : ℝ) : IntegrableOn (fun _ : ℝ => c) (Ioo (-π) π) := integrableOn_const measure_Ioo_lt_top.ne
    have hconstInt (c : ℝ) : (∫ _ : ℝ in Ioo (-π) π, c)=2*π*c := by
      rw [←integral_Ioc_eq_integral_Ioo,←intervalIntegral.integral_of_le (by linarith [pi_pos] : -π≤π),intervalIntegral.integral_const]
      rw [smul_eq_mul]
      ring
    have hcomp (i : Fin N) : cellSectorAction (S i) ≤
        -(∫ t in Ioo (-π) π,mass i t)-(∫ t in Ioo (-π) π,dir i t)+log (δ ε)⁻¹+2*coreShift+
          (2*π)*(innerError coreShift (M i) (δ ε)+innerMassCost (δ ε)+rayMetricCostTight3 N) := by
      have hi₁ : IntegrableOn (fun t => -mass i t-dir i t) (Ioo (-π) π) := (hiM i).neg.sub (hiD i)
      have hi₂ : IntegrableOn (fun t => -mass i t-dir i t+log (δ ε)⁻¹/(2*π)) (Ioo (-π) π) := hi₁.add (hconst _)
      have hint : IntegrableOn (fun t => -mass i t-dir i t+log (δ ε)⁻¹/(2*π)+coreShift/π) (Ioo (-π) π) := hi₂.add (hconst _)
      have hf := cell_sector_action_lower_tight3 hN hs i hcut
        (fun t => hM i t (δ ε) hcut.1 (hcut.2.trans (min_le_left ..)))
        (by simp only [meridian_action_ms3]; exact hint)
      dsimp only at hf
      simp_rw [meridian_action_ms3] at hf
      change cellSectorAction (S i) ≤ (∫ θ in Ioo (-π) π, -mass i θ-dir i θ+log (δ ε)⁻¹/(2*π)+coreShift/π)+_ at hf
      rw [integral_add hi₂ (hconst (coreShift/π)),integral_add hi₁ (hconst (log (δ ε)⁻¹/(2*π))),
        integral_sub (f := fun t => -mass i t) (hiM i).neg (hiD i),integral_neg,hconstInt,hconstInt] at hf
      convert hf using 1; field_simp [pi_ne_zero]
    have hh := Finset.sum_le_sum (s := Finset.univ) (fun i _ => hcomp i)
    simp only [Finset.sum_add_distrib,Finset.sum_sub_distrib,Finset.sum_neg_distrib,←Finset.mul_sum,
      Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul] at hh
    change _ ≤ - (∑ i,∫ θ in Ioo (-π) π,mass i θ)-((∑ i,∫ θ in Ioo (-π) π,dir i θ)-_)-_+_+_+_+_
    dsimp only [U]
    simp only [Real.log_inv] at hh ⊢
    linarith only [hh]
  have h := le_of_tendsto_of_tendsto tendsto_const_nhds hlim he
  simpa only [mul_zero,add_zero] using
    (show (∑ i,cellSectorAction (S i))-(N:ℝ)*log ρ-(N:ℝ)*(2*π)*rayMetricCostTight3 N ≤ orderedEnergy X-background*(N:ℝ)^2 by
      change 2*N*(coreShift-log ρ)-placedMassSum X-D≤_ at hl
      linarith only [h,hl])

end SphericalLogEnergy.MetricBudget
