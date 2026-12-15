import LowerBound.KeptMargin
import LowerBound.MetricBudgetSector3

/-!
# B3b with the sharp-capped metric budget (smaller additive constant)

K-audit §5.2 step 5, first part (`tasks/E-in/K-audit.md` §1, notes `tasks/E-in/K2b-lean.md` §4). Drop-in
replacements for the kept-margin bounds of `Paper2.KeptMargin` / `KeptMarginTight` / `KeptMarginTight2`, with the
Dirichlet metric-transfer budget `214.255` (`Paper2.MetricBudgetRay3`: exact squares, caps, and the sharper
boundary-correction and harmonic bounds `|δ| ≤ 0.902`, `|b − 2δ tanθ| ≤ 12.93` of `Paper2.TrialBoundsSharp`;
mass budget `32.09` from the value bound `|u| ≤ −log r + 2.93`). Same hypotheses,
same shape; only the numeral changes. Same trial field, no certificate (H1-free), as in `KeptMargin`.

| theorem | constant here | `KeptMarginTight2` | `KeptMarginTight` | `KeptMargin` |
| --- | --- | --- | --- | --- |
| `orderedEnergy_kept_lower_tight3` | `246.345` | `267882.079` | `2425729.739` | `4817906.184` |
| `orderedEnergy_calibrated_lower_kept_tight3` | `246.932` | `267882.666` | `2425730.326` | `4817906.771` |
| `minimumEnergy_kept_tight3` | `246.932` | `267882.666` | `2425730.326` | `4817906.771` |
| `minimumEnergy_kept_half_tight3` (D_N units) | `123.466` | `133941.333` | `1212865.163` | `2408953.3855` |

Here `246.345 = 214.255 + 32.09` (Dirichlet + mass transfer) and `246.932 = 246.345 + 0.587`
(area excess). Vendored files and the other `Paper2` modules are not modified.
-/

noncomputable section
open Set Real Finset
open scoped Classical
namespace SphericalLogEnergy.KeptMargin
open SphericalLogEnergy SphericalLogEnergy.Sector SphericalLogEnergy.MetricBudget

private theorem injective_of_separated_t3 {N : ℕ} {X : Configuration N} (hN : 0<N) (hs : Separated X (2/sqrt N)) :
    Function.Injective X := by
  have hsep : 0<2/sqrt (N:ℝ) := by positivity
  intro i j he
  by_contra hn
  have hh := hs i j hn
  rw [he,dist_self] at hh
  linarith

/-- **Kept-margin lower bound, exact area term, exact-square metric budget** (no certificate):
`orderedEnergy X − baseline N ≥ Σ f + |γ|·#lost + |α|(N − Σ A_i) − 246.345`.
Drop-in for `orderedEnergy_kept_lower` (constant `4817906.184`). -/
theorem orderedEnergy_kept_lower_tight3 {N : ℕ} (hN : 3≤N) {X : Configuration N} (hs : Separated X (2/sqrt N)) :
    baseline N - 246.345 + marginSum X + (-facetCoefficient)*lostFacets X
      + (-edgePressure)*areaDefect X ≤ orderedEnergy X := by
  have hN₀ : 0<N := by omega
  have hx := injective_of_separated_t3 hN₀ hs
  let p := X ⟨0,hN₀⟩
  have hc := configuration_sector_identity hN₀ hs
  have he := configuration_geodesic_lower_tight3 p hN₀ hx hs
  have hcost := all_ray_metric_cost_tight3 hN₀
  have hbase := scaled_constant hN₀
  obtain ⟨-, -, hγ⟩ := coefficient_bounds
  unfold baseline
  linarith only [hc,he,hcost,hbase,hγ]

/-- Drop-in for `orderedEnergy_calibrated_lower_kept` (constant `4817906.771`):
`orderedEnergy X − baseline N ≥ Σ f + |γ|·#lost − 246.932`. -/
theorem orderedEnergy_calibrated_lower_kept_tight3 {N : ℕ} (hN : 3≤N) {X : Configuration N}
    (hs : Separated X (2/sqrt N)) :
    baseline N - 246.932 + marginSum X + (-facetCoefficient)*lostFacets X ≤ orderedEnergy X := by
  have hN₀ : 0<N := by omega
  have h := orderedEnergy_kept_lower_tight3 hN hs
  have hA := area_term_ge (X ⟨0,hN₀⟩) hN (injective_of_separated_t3 hN₀ hs) hs
  linarith

/-- Drop-in for `minimumEnergy_kept` (constant `4817906.771`), for a minimiser:
`minimumEnergy N − baseline N ≥ Σ f + |γ|·#lost − 246.932`. -/
theorem minimumEnergy_kept_tight3 {N : ℕ} (hN : 3≤N) {X : Configuration N} (hm : IsMinimizer X) :
    marginSum X + (-facetCoefficient)*lostFacets X - 246.932 ≤ minimumEnergy N - baseline N := by
  have hs : Separated X (2/sqrt N) := by
    intro i j hij
    apply le_trans _ (minimizer_separation hN hm i j hij)
    apply div_le_div_of_nonneg_left (by norm_num) (sqrt_pos.mpr ?_) (sqrt_le_sqrt (by linarith))
    have : (3:ℝ) ≤ N := by exact_mod_cast hN
    linarith
  rw [hm.minimumEnergy_eq]
  linarith [orderedEnergy_calibrated_lower_kept_tight3 hN hs]


end SphericalLogEnergy.KeptMargin
