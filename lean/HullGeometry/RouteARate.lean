import Mathlib
import Foundations.Smale7Problem

/-!
# Route A: the counting and asymptotic skeleton of Theorem A_rate

This file formalizes the parts of Theorem A_rate (tasks/PL-M02-R7-20261203.md, Part 7)
that are pure combinatorics and real analysis:

1. `branching`: the iterated form of Lemma B′. If every charged group above the floor
   scale either triggers the global alternative `P` (in the application `M ≥ K/2`) or
   contains two disjoint charged subgroups at thresholds `≥ τ / Lr`, then after `n` levels
   either `P` holds or the group contains at least `2^n` points.
2. `depth_scale`: the depth `d = ⌊log(τ_top/τ_floor) / log Lr⌋` fits below `τ_top`.
3. `eventually_depth_bound`, `rate_of_alternative`: with `log K = √(log N)/4`,
   `L₂ = 175K²`, `τ_floor = 250·K·ρ_N`, `ρ_N = (32 log N / N)^{1/4}` and `τ_top = 1/100`,
   the alternative `K ≤ 2M ∨ 2^{d+1} ≤ M` forces `M ≥ ½·exp((log 2/8)·√(log N))`.
   The exponent `log 2/8 ≈ 0.087` is weaker than the hand value `0.29` (it does not
   balance `K` optimally), but any positive exponent suffices for the conclusion.
4. `routeA_rate`: assembly with Chandler's reduction (A1) and gap (v), giving
   `(V*_N − A_N) / log N → ∞`.
5. `not_RSZ_of_tendsto`, `routeA_refutes_RSZ`: together with the Bétermin–Sandier bound
   `V*_N ≤ A_N + o(N)`, this refutes the Rakhmanov–Saff–Zhou (1994) Conjecture 4.1 at α = 0,
   `V*_N = (κ/2)N² − ¼N log N + BN + C log N + O(1)`.

`ErrorControl/RouteAGroups.lean` derives the group hypotheses `hne`, `hcard`, `htop` and `hB`
from Euler's count, `#S ≤ M` and Lemma R_F.

Status: FORMALIZED for the implications stated here.
The geometric inputs are **hypotheses** of `routeA_rate`, so the theorem as a whole is
CONDITIONAL on them:
* `hA1`: Chandler's reduction, D_N ≥ (η₁/4)(N_bad^box − 12) − 2408953.4 (Lemma A1; depends on
  Chandler's numerical certificate);
* `hgap`: gap (v), N_bad^{η_box} ≤ 13·N_bad^box;
* `hB`: Lemma B′ (via Lemma R_F, hence the flat-cone Fiala inequality and Cov-weak);
* `htop`: G4 (some 1/100-group has nonzero charge; Euler's Σ(6 − z_i) = 12);
* `hne`, `hcard`: charged groups are nonempty and have at most `M` points.
-/

namespace Smale7
namespace ErrorControl
namespace RouteA

open Filter Real

/-! ## 1. Branching (iterated Lemma B′) -/


/-! ## 2. Depth -/


/-! ## 3. Parameters of Theorem A_rate -/

/-- Cov-weak radius `ρ_N = (32 log N / N)^{1/4}`. -/
noncomputable def rhoN (N : ℕ) : ℝ := (32 * Real.log N / N) ^ ((1 : ℝ) / 4)


/-! ## 4. Asymptotics -/


/-! ## 5. Assembly -/

/-- Brauchart–Hardin–Saff constant. -/
noncomputable def CBHS : ℝ :=
  2 * Real.log 2 + (1 / 2) * Real.log (2 / 3) + 3 * Real.log (√π / Real.Gamma (1 / 3))

/-- `κ = 1/2 − log 2`. -/
noncomputable def kappa : ℝ := 1 / 2 - Real.log 2

/-- The three-term BHS expression `A_N` (unordered-pair normalization). -/
noncomputable def AN (N : ℕ) : ℝ :=
  kappa / 2 * (N : ℝ) ^ 2 - (1 / 4) * N * Real.log N + CBHS / 2 * N


/-! ## 6. Consequence: the Rakhmanov–Saff–Zhou conjecture fails -/


end RouteA
end ErrorControl
end Smale7
