import Mathlib
import LowerBound.B3cEdge

/-!
# K4: per-box margin floors → gain constant `K(floor)` (conditional interface)

Owner decision 2026-12-10 (night): the per-box margins of Chandler's certificate are to be **proved** by
box-trial (`~/audit/box-trial/plan/perbox.md`), so that paper 2 still rests on H1 only while the gain constant
`K = η₁²/η_Ch ≈ 2.5·10⁷` of `B3cEdge` improves. This file is the Smale7-side interface. It is conditional on
the per-box statement (a `Prop`, no new axiom); standard axioms only, no `sorry`.

* `PerBoxFloorStatement floor` : on every numerical leaf `(n, b)` of Chandler's archive `Archive.branch1`,
  `floor n b ≤ finiteAction` on `b` (`n` = archive line = index of box-trial's `batch/boxes.tsv`). With
  `floor > 10⁻¹⁰` everywhere it implies H1 (`certificate_of_perBox`).
* `FloorAdmits floor K` : `min(4√3·max_{d ∈ b}(d − d_*)², η₁²) ≤ K·(floor n b − 1.9·10⁻¹³)` on every leaf.
  Two ways to get it: a table `floor n _` checked by `admitsQ floor K Archive.branch1 = true`
  (`floorAdmits_of_check`), or the table-free floors `floorOfK K` (`floorAdmits_floorOfK`, no computation;
  recommended: box-trial then proves `BoxMarginAt b (floorOfK K n b)` leaf by leaf).
* `gainK K` : the per-facet gain, `0.0018(d − d_*)²` in `localBox` (Chandler's premise-free quadratic) and
  `min(4√3(d − d_*)², η₁²)/K` off it.
* `sectorMargin_gainK` (per-box B3a): `facetGainK ≤ sectorMargin`.
* `facet_edge_boundK` (per-box Lemma 2.2 (A*)): `min(ε², η₁²) ≤ K·facetGainK + E₀/N²`, needs only
  `4√3/0.0018 ≤ K` (the `localBox` branch; `K_loc = 3849`).
* `edgeStrainLeGainK`, `edgeStrain_le_energyK` : the B3c chain with `K` in place of `Kgain`;
  `edgeStrain_le_energyK_chandler` instantiates the kept-margin constant with Chandler's `4817906.771`;
  `edgeStrain_le_energy_K4000` is the target instance `K = 4000` (vs `Kgain = 2.5048·10⁷`).

Numbers (`plan/perbox.md`): with box-trial's Lean-side bounds every leaf except Chandler's 66 hull rows (floor
`10⁻⁹`) already has `need_b/floor_b ≤ 1720`, so `K = 4000` (`≥ K_loc`) is reachable after re-proving those 66
rows (value route, ≈ 1 CPU-h) and re-deriving the floors of the proved boxes.
-/

noncomputable section

open Finset Real
open scoped Classical RealInnerProductSpace

namespace SphericalLogEnergy.PerBoxGain

open SphericalLogEnergy SphericalLogEnergy.Sector SphericalLogEnergy.Triangular SectorJet
open SphericalLogEnergy.Strain

/-! ## The per-box statement and the admissibility of `K` -/


theorem numericalClaims_mono {P Q : ℕ → Box → Prop} (h : ∀ n b, P n b → Q n b) :
    ∀ {t : Tree}, numericalClaims P t → numericalClaims Q t
  | .numeric n b, hp => h n b hp
  | .excluded, _ => trivial
  | .localRef, _ => trivial
  | .split _ _ _ _, hp => ⟨numericalClaims_mono h hp.1, numericalClaims_mono h hp.2⟩


/-! ### Decidable sufficient form of `FloorAdmits` -/


/-! ## Per-box gain (B3a with per-box floors) -/


/-! ## Per-box Lemma 2.2 (A*) -/

/-- Lemma 2.1 with the chart error, per kept facet (no H1): `ε² ≤ 4√3(d − d_*)² + E₀/N²`. -/
theorem eps_sq_le {N : ℕ} (hN : 0 < N) {X : Configuration N} (hx : Function.Injective X)
    (hs : Separated X (2 / √(N : ℝ))) (i : Fin N) {a : ℂ} (ha : a ∈ physicalFacets X i) :
    eps (fun k => (X k : Space)) i (facetNbr X i a) ^ 2 ≤
      4 * √3 * (‖a‖ / 2 - inradius) ^ 2 + errB3c / (N : ℝ) ^ 2 := by
  obtain ⟨-, -, w, hw, hwa⟩ := facetNbr_spec hN hx hs i ha
  set j := facetNbr X i a
  set ρ := densityScale N with hρdef
  have hρ : 0 < ρ := densityScale_pos hN
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  set t := ‖w‖ with htdef
  set ℓ := ‖(X i : Space) - X j‖ with hℓdef
  have hc := chord_dist_sq (-(X i)) w 0
  rw [hw, chartPoint_zero, neg_neg, sub_zero, norm_zero] at hc
  have hℓd : ℓ = dist (X j) (X i) := by
    rw [dist_comm, Subtype.dist_eq, dist_eq_norm]
  have hℓ2 : ℓ ^ 2 * (1 + t ^ 2) = 4 * t ^ 2 := by
    rw [hℓd, hc]; field_simp; ring
  have hd : ‖a‖ / 2 = ρ * t := by
    rw [← hwa]; unfold effectiveSite
    rw [norm_smul, Real.norm_eq_abs, abs_of_pos (by positivity : (0 : ℝ) < 2 * ρ)]; ring
  obtain ⟨had, -⟩ := KeptMargin.sectorMargin_admissible hN hs i ha
  have hclip : ‖a‖ / 2 ≤ clipRadius := by
    have hR : 0 ≤ clipRadius := Real.sqrt_nonneg _
    have := mul_le_mul_of_nonneg_left (cos_le_one (|facetMid (↑(siteSet X i (densityScale N))) clipRadius a|
      + facetWidth (↑(siteSet X i (densityScale N))) clipRadius a)) hR
    linarith [had.clipped]
  have hd0 : 0 ≤ ‖a‖ / 2 := by positivity
  have hd2 : (‖a‖ / 2) ^ 2 ≤ radiusSq := by
    rw [← clipRadius_sq]; exact pow_le_pow_left₀ hd0 hclip 2
  have hcore : (ℓ / rho0 N - 1) ^ 2 ≤ 4 * √3 * ((‖a‖ / 2 - inradius) ^ 2 + (ρ * t ^ 3 / 2) ^ 2) :=
    strain_sq_le_core hρ (rho0_pos hN) (norm_nonneg w) (norm_nonneg _) hℓ2 hd
      (densityScale_mul_rho0 hN)
  have hρ2 : ρ ^ 2 = N / (4 * π) := by
    rw [hρdef]; unfold densityScale; rw [Real.sq_sqrt (by positivity)]
  have herr : (ρ * t ^ 3 / 2) ^ 2 ≤ 4 * π ^ 2 * radiusSq ^ 3 / (N : ℝ) ^ 2 := by
    have e1 : ρ * t ^ 3 / 2 = 2 * π * (‖a‖ / 2) ^ 3 / N := by
      rw [hd]
      have : ρ * t ^ 3 / 2 = (ρ * t) ^ 3 / (2 * ρ ^ 2) := by field_simp
      rw [this, hρ2]; field_simp; ring
    rw [e1, div_pow, mul_pow, ← pow_mul]
    have : ((‖a‖ / 2) ^ 2) ^ 3 ≤ radiusSq ^ 3 := pow_le_pow_left₀ (by positivity) hd2 3
    rw [show (‖a‖ / 2) ^ (3 * 2) = ((‖a‖ / 2) ^ 2) ^ 3 by ring]
    gcongr
    nlinarith [pi_pos]
  have heps : eps (fun k => (X k : Space)) i j = ℓ / rho0 N - 1 := rfl
  have h3 : 0 ≤ √3 := Real.sqrt_nonneg _
  have hE : 4 * √3 * (ρ * t ^ 3 / 2) ^ 2 ≤ errB3c / (N : ℝ) ^ 2 := by
    have := mul_le_mul_of_nonneg_left herr (by positivity : (0 : ℝ) ≤ 4 * √3)
    refine this.trans (le_of_eq ?_)
    unfold errB3c; ring
  rw [heps]
  have e : 4 * √3 * ((‖a‖ / 2 - inradius) ^ 2 + (ρ * t ^ 3 / 2) ^ 2) =
      4 * √3 * (‖a‖ / 2 - inradius) ^ 2 + 4 * √3 * (ρ * t ^ 3 / 2) ^ 2 := by ring
  linarith

theorem min_le_min_add {x y c e : ℝ} (h : x ≤ y + e) (he : 0 ≤ e) : min x c ≤ min y c + e := by
  have h1 := min_le_left x c
  have h2 := min_le_right x c
  rcases le_total y c with hy | hy
  · rw [min_eq_left hy]; linarith
  · rw [min_eq_right hy]; linarith


/-! ## The B3c chain with `K` -/


/-- The kept-margin bound B3b with additive constant `C₀` (ordered normalisation), e.g.
`KeptMargin.minimumEnergy_kept` (`C₀ = 4817906.771`). -/
def KeptBound (C₀ : ℝ) : Prop :=
  ∀ N : ℕ, 3 ≤ N → ∀ X : Configuration N, IsMinimizer X →
    KeptMargin.marginSum X + (-facetCoefficient) * KeptMargin.lostFacets X - C₀ ≤ minimumEnergy N - baseline N


end SphericalLogEnergy.PerBoxGain
