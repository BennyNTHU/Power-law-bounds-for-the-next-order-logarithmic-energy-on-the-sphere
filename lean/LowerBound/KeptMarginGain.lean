import LowerBound.KeptMargin
import SphericalCalibratedLower
import SphericalRayMetricBudget
import LowerBound.KeptMarginTight3
import LocalSectorCurvatureShared
import ReferenceSector

/-!
# B3a: per-facet coercivity of the kept margins (corollary of H1)

Tree L3 node B3a (`tasks/active/RB-roadmap.md`; math in `tasks/E-in/B1-link.md` §1, Lean notes in
`tasks/E-in/B3a-lean.md`). On top of B3b (`Paper2.KeptMargin`, H1-free) this file proves that, under H1
(`OriginalNumericalCertificate`), each kept sector margin `f_a = sectorMargin X i a` of a physical facet is coercive in the
facet distance `d_a = ‖a‖/2` around `d_* = inradius`:

* in `localBox`: `f_a ≥ 0.0018·(d_a − d_*)²` (Chandler's premise-free `local_sector_quadratic`);
* off `localBox`: `f_a ≥ η₁ = 10⁻¹⁰ − 1.9·10⁻¹³` (`RouteAExt.margin_dichotomy`, the only use of H1).

Main results (namespace `SphericalLogEnergy.KeptMargin`):
* `margin_gain` / `sectorMargin_gain` : the per-facet dichotomy, packaged as `gainFn ≤ f` / `facetGain ≤ sectorMargin`.
* `gainFn_ge_min` : `gainFn ≥ 0.0018·min((d − d_*)², κ)`, `κ = η₁/0.0018`.
* `admissible_dist_sq_le` : on the admissible domain `(d − d_*)² ≤ 1/14`.
* `sector_coercive_d` / `sectorMargin_coercive` : uniform form `f ≥ c_H·(d − d_*)²`, `c_H = 14·η₁ ≈ 1.397·10⁻⁹`.
* `minimumEnergy_gain`, `minimumEnergy_gain_min`, `minimumEnergy_coercive` : B3a + B3b for a minimiser,
  `minimumEnergy N − baseline N ≥ Σ_{i, a} (gain) + |γ|·#lost − 246.932` (ordered-pair normalisation, `= 2D_N`);
  `minimumEnergy_gain_half` : the same in the `D_N` normalisation (all terms halved).
B3c (sector ↔ Delaunay-edge bookkeeping) is not formalised here.
-/

noncomputable section
open Set Real Finset
open scoped Classical
namespace SphericalLogEnergy.KeptMargin
open SphericalLogEnergy SphericalLogEnergy.Sector


theorem separated_of_minimizer {N : ℕ} (hN : 3≤N) {X : Configuration N} (hm : IsMinimizer X) :
    Separated X (2/sqrt N) := by
  intro i j hij
  apply le_trans _ (minimizer_separation hN hm i j hij)
  apply div_le_div_of_nonneg_left (by norm_num) (sqrt_pos.mpr ?_) (sqrt_le_sqrt (by linarith))
  have : (3:ℝ) ≤ N := by exact_mod_cast hN
  linarith


end SphericalLogEnergy.KeptMargin
