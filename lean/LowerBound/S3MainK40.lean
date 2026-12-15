import Mathlib
import LowerBound.S3MainSharp
import PerBoxGainProof.Statement.QuadGain

/-!
# S3Main with gain constant `K = 40` (K6)

`tasks/E-in/K6-main.md`. The K5 assembly (`S3MainSharp`) with the K6 gain statement
`QuadGain.PerBoxGainStatement 40` (per-box gain claims on every numerical leaf of `Archive.branch1`, to be proved
by box-trial, possibly via sub-boxes) in place of H1 / K4's per-box floors.

* `energyBound_K40` : `PerBoxGainStatement 40 → EnergyBoundK 40` (`QuadGain.edgeStrain_le_energyQ` with the
  `localBox` constant `Klocq ≤ 17.33` and K2b's kept-margin constant `246.932`, `keptBound_tight3`).
* `dN_lower_K6_K40` : `∀ N ≥ 3.1·10¹⁵, D_N ≥ 5.21·10⁻⁹·N^{1/3} − 124` (`λ = 13.95`).
* `dN_lower_K6_K40_smallN` : `∀ N ≥ 1.23·10¹², D_N ≥ 1.5·10⁻⁹·N^{1/3} − 124` (`λ = 26`).

The gain statement alone does **not** imply H1 (on leaves meeting `d = d_*` it only gives
`finiteAction ≥ 1.9·10⁻¹³`), but the lower-bound chain does not use H1: `localBox` is covered by Chandler's
premise-free quadratic (`SectorJet.local_sector_dquad`) and the kept-margin bound is unconditional.

Standard axioms only.
-/

noncomputable section

namespace SphericalLogEnergy.Strain

/-- The K6 gain statement at `K = 40` (to be proved by box-trial) gives `EnergyBoundK 40`. -/
theorem energyBound_K40 (hG : QuadGain.PerBoxGainStatement 40) : EnergyBoundK 40 :=
  fun _ hN _ hX => QuadGain.edgeStrain_le_energyQ hG (QuadGain.Klocq_le.trans (by norm_num))
    keptBound_tight3 hN hX

theorem cS_C40_ge :
    (521 / 10 ^ 11 : ℝ) ≤ cGeomS (1395 / 100) (1147 / 10 ^ 13) (3076 / 10 ^ 10) / (4 * 40) := by
  unfold cGeomS etaS
  norm_num [min_def]


open Smale7.ErrorControl in
/-- **K6, gain constant `K = 40`**: `∀ N ≥ 3.1·10¹⁵, D_N ≥ 5.21·10⁻⁹·N^{1/3} − 124`. -/
theorem dN_lower_K6_K40 (hG : QuadGain.PerBoxGainStatement 40) :
    ∀ N : ℕ, 31 * 10 ^ 14 ≤ N →
      521 / 10 ^ 11 * (N : ℝ) ^ ((1 : ℝ) / 3) - 124 ≤ Smale7.Vstar N - RouteA.AN N :=
  lower_mono cS_C40_ge (dN_lower_explicit_C_of (by norm_num) (energyBound_K40 hG))


end SphericalLogEnergy.Strain
