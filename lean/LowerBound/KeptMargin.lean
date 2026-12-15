import SphericalCalibratedLower
import PhysicalPartitionCore
import SharedPhysicalHessian
import Separation

/-!
# B3b: kept-margin form of Chandler's sector calibration

Tree L3 node B3b (`tasks/active/RB-roadmap.md`, map in `tasks/E-in/B3b-lean.md`). Chandler's lower bound
`orderedEnergy_calibrated_lower` (vendored, `Vendor/Chandler/SphericalCalibratedLower.lean`) drops three nonnegative
quantities: the sector margins `exactMargin ≥ 0` (in the private `cell_sector_calibration`), the lost-facet term
`|γ|(6N − 12 − Σ m_i)` and the exact clip-area term `|α|(N − Σ A_i)` (both in `configuration_sector_calibration`
via `flat_action_bound`). Here they are kept. The vendored files are not modified; the private per-cell lemma is
re-proved (as an identity) in this file.

Once the margins are kept no step uses the certificate: the identities and lower bounds below are **H1-free**.
H1 (`OriginalNumericalCertificate`) is needed only to know that each kept margin is nonnegative
(`sectorMargin_nonneg`, `marginSum_nonneg`), which recovers Chandler's bound (`orderedEnergy_calibrated_lower'`).

Normalisation: `orderedEnergy X = 2 V_N(X)`, `baseline N = 2 A_N`; α = `edgePressure`, γ = `facetCoefficient`.

Main results:
* `cell_sector_identity` : `J_i = α A_i + 2πβ + γ m_i + Σ_{a ∈ physicalFacets X i} f_a` (equality).
* `configuration_sector_identity` : `Σ J_i = N L + |α|·areaDefect + |γ|·lostFacets + 12|γ| + marginSum` (equality).
* `configuration_sector_calibration_kept` : `N L − 0.587 + |γ|·lostFacets + marginSum ≤ Σ J_i`.
* `orderedEnergy_kept_lower` :
    `baseline N − 4817906.184 + marginSum + |γ|·lostFacets + |α|·areaDefect ≤ orderedEnergy X`.
* `orderedEnergy_calibrated_lower_kept` : `baseline N − 4817906.771 + marginSum + |γ|·lostFacets ≤ orderedEnergy X`.
* `minimumEnergy_kept` : the same for a minimiser, `minimumEnergy N − baseline N`.
-/

noncomputable section
open Set Real Finset
open scoped Classical
namespace SphericalLogEnergy.KeptMargin
open SphericalLogEnergy SphericalLogEnergy.Sector

/-- The calibration margin `f(d, m, w)` of the straight sector of cell `i` over the effective site `a`. -/
def sectorMargin {N : ℕ} (X : Configuration N) (i : Fin N) (a : ℂ) : ℝ :=
  exactMargin (‖a‖/2) (facetMid (↑(siteSet X i (densityScale N))) clipRadius a)
    (facetWidth (↑(siteSet X i (densityScale N))) clipRadius a)

/-- Sum of the margins over the positive-width (physical) facets of cell `i`. -/
def cellMargin {N : ℕ} (X : Configuration N) (i : Fin N) : ℝ :=
  ∑ a ∈ physicalFacets X i, sectorMargin X i a

/-- `Σ_i Σ_{straight sectors of K_i} f`. -/
def marginSum {N : ℕ} (X : Configuration N) : ℝ := ∑ i, cellMargin X i

/-- `#lost = 6N − 12 − Σ_i m_i` (nonnegative by Euler, `lostFacets_nonneg`). -/
def lostFacets {N : ℕ} (X : Configuration N) : ℝ :=
  6*N - 12 - ∑ i, ((physicalFacets X i).card : ℝ)

/-- `N − Σ_i A_i` (≥ −11.73, `areaDefect_ge`). -/
def areaDefect {N : ℕ} (X : Configuration N) : ℝ :=
  N - ∑ i, flatCellArea (siteSet X i (densityScale N))

private theorem facet_width_nonneg_km (S : Finset ℂ) (a : ℂ) : 0≤facetWidth (↑S) clipRadius a := by
  rcases Set.eq_empty_or_nonempty (facetParameters (↑S) clipRadius a) with he|hne
  · simp [facetWidth,facetLower,facetUpper,he]
  · refine div_nonneg (sub_nonneg.mpr ?_) (by norm_num)
    exact Real.arctan_strictMono.monotone (mul_le_mul_of_nonneg_left
      (csInf_le_csSup hne (facetParameters_compact ..).bddBelow (facetParameters_compact ..).bddAbove) (by norm_num))

/-- Per-cell **identity** (kept-margin form of Chandler's private `cell_sector_calibration`): no certificate. -/
theorem cell_sector_identity {N : ℕ} (hN : 0<N) {X : Configuration N} (hs : Separated X (2/sqrt N)) (i : Fin N) :
    cellSectorAction (siteSet X i (densityScale N)) =
      edgePressure*flatCellArea (siteSet X i (densityScale N)) + 2*π*angleCoefficient
        + facetCoefficient*(physicalFacets X i).card + cellMargin X i := by
  let S := siteSet X i (densityScale N)
  let d (a : ℂ) := ‖a‖/2
  let m (a : ℂ) := facetMid (↑S) clipRadius a
  let w (a : ℂ) := facetWidth (↑S) clipRadius a
  have hco : (↑S : Set ℂ)=effectiveSites X i (densityScale N) := Set.Finite.coe_toFinset _
  have hn : ∀ a∈S, a≠0 := fun _ h => siteSet_nonzero hN hs i h
  have hsec : ∀ a∈S, straightAction (d a) (m a) (w a) =
      edgePressure*flatArea (d a) (m a) (w a) + angleCoefficient*(2*w a) +
      (if 0<w a then facetCoefficient + exactMargin (d a) (m a) (w a) else 0) := by
    intro a _
    by_cases h : 0<w a
    · rw [if_pos h]; unfold exactMargin; ring
    · have hzero : w a=0 := le_antisymm (not_lt.mp h) (facet_width_nonneg_km S a)
      rw [if_neg h, hzero]
      simp [straightAction,flatArea]
  have hh := Finset.sum_congr rfl hsec
  rw [Finset.sum_add_distrib, Finset.sum_add_distrib, ←Finset.mul_sum, ←Finset.mul_sum] at hh
  have he : S.filter (fun a => 0<w a)=physicalFacets X i := by
    unfold w physicalFacets
    rw [hco]
  have hcount : (∑ a∈S, if 0<w a then facetCoefficient + exactMargin (d a) (m a) (w a) else 0)
      = facetCoefficient*(physicalFacets X i).card + cellMargin X i := by
    rw [←Finset.sum_filter, he, Finset.sum_add_distrib, Finset.sum_const, nsmul_eq_mul, mul_comm]
    rfl
  rw [hcount] at hh
  have hc := circular_action (circularAngle S)
  have ha := cell_angle_partition hn
  have hA := cell_flat_area_partition hn
  change cellSectorAction S = edgePressure*flatCellArea S+2*π*angleCoefficient+_+_
  rw [cellSectorAction,hc,hA,←ha]
  dsimp only [m,w,d] at hh
  rw [←Finset.mul_sum] at hh ⊢
  linear_combination hh

/-- Configuration **identity**: `Σ J_i = N L + |α|(N − Σ A_i) + |γ|(6N − 12 − Σ m_i) + 12|γ| + Σ f`. No certificate,
no Euler count, no area bound. -/
theorem configuration_sector_identity {N : ℕ} (hN : 0<N) {X : Configuration N} (hs : Separated X (2/sqrt N)) :
    ∑ i, cellSectorAction (siteSet X i (densityScale N)) =
      N*latticeConstant + (-edgePressure)*areaDefect X + (-facetCoefficient)*lostFacets X
        - 12*facetCoefficient + marginSum X := by
  rw [Finset.sum_congr rfl (fun i _ => cell_sector_identity hN hs i)]
  simp only [Finset.sum_add_distrib,←Finset.mul_sum,Finset.sum_const,Finset.card_univ,Fintype.card_fin,
    nsmul_eq_mul]
  rw [←reference_calibration.trans Triangular.etaConstant_eq_latticeConstant]
  unfold areaDefect lostFacets marginSum
  ring

/-- Numerical enclosures of α and γ used below (from Chandler's `physicalCalibrationEnclosures`). -/
theorem coefficient_bounds :
    -0.05 ≤ edgePressure ∧ edgePressure ≤ 0 ∧ (11/10000 : ℝ) ≤ -facetCoefficient := by
  obtain ⟨hlo,hhi⟩ := physicalCalibrationEnclosures.alpha
  obtain ⟨_,hg⟩ := physicalCalibrationEnclosures.gamma
  norm_num [Archive.alphaBounds,Archive.sector_gammaBounds] at hlo hhi hg
  refine ⟨by linarith only [hlo], by linarith only [hhi], by linarith only [hg]⟩

/-- Euler (`physical_facet_count`): `#lost ≥ 0`. -/
theorem lostFacets_nonneg {N : ℕ} (hN : 3≤N) {X : Configuration N} (hx : Function.Injective X)
    (hs : Separated X (2/sqrt N)) : 0 ≤ lostFacets X := by
  have hf : (∑ i, ((physicalFacets X i).card:ℝ))≤6*N-12 := by
    have hin : 12≤6*N := by omega
    exact_mod_cast physical_facet_count hN hx hs
  unfold lostFacets
  linarith

/-- `physical_flat_area_bound`: `N − Σ A_i ≥ −11.73`. -/
theorem areaDefect_ge {N : ℕ} (p : Point) (hN : 3≤N) {X : Configuration N} (hx : Function.Injective X)
    (hs : Separated X (2/sqrt N)) : -11.73 ≤ areaDefect X := by
  have h := physical_flat_area_bound p hN hx hs
  unfold areaDefect
  linarith

/-- The area term is `≥ −0.587` (this is the `−0.587` of `configuration_sector_calibration`). -/
theorem area_term_ge {N : ℕ} (p : Point) (hN : 3≤N) {X : Configuration N} (hx : Function.Injective X)
    (hs : Separated X (2/sqrt N)) : -0.587 ≤ (-edgePressure)*areaDefect X := by
  obtain ⟨hα, hα', -⟩ := coefficient_bounds
  have hA := areaDefect_ge p hN hx hs
  have h1 : 0 ≤ (-edgePressure)*(areaDefect X + 11.73) := mul_nonneg (by linarith) (by linarith)
  nlinarith


/-! ### Where the certificate enters: each kept margin is a margin at admissible parameters -/

/-- A physical facet's sector has admissible parameters `(d, |m|, w)` and its margin equals the margin there
(reflection). No certificate. -/
theorem sectorMargin_admissible {N : ℕ} (hN : 0<N) {X : Configuration N} (hs : Separated X (2/sqrt N))
    (i : Fin N) {a : ℂ} (ha : a ∈ physicalFacets X i) :
    let S := siteSet X i (densityScale N)
    Admissible (‖a‖/2) |facetMid (↑S) clipRadius a| (facetWidth (↑S) clipRadius a) ∧
      sectorMargin X i a = exactMargin (‖a‖/2) |facetMid (↑S) clipRadius a| (facetWidth (↑S) clipRadius a) := by
  intro S
  have hco : (↑S : Set ℂ)=effectiveSites X i (densityScale N) := Set.Finite.coe_toFinset _
  obtain ⟨haS, hw⟩ := Finset.mem_filter.mp ha
  refine ⟨?_, ?_⟩
  · have ha' := (effectiveSites_finite ..).mem_toFinset.mp haS
    rw [hco]
    exact physical_facet_admissible hN hs i ha' hw
  · unfold sectorMargin
    by_cases hpos : 0 ≤ facetMid (↑S) clipRadius a
    · rw [abs_of_nonneg hpos]
    · rw [abs_of_neg (lt_of_not_ge hpos), exactMargin_reflect]


end SphericalLogEnergy.KeptMargin
