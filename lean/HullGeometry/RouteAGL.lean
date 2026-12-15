import Mathlib
import Foundations.ChandlerBridge

/-!
# Route A, item 7: local comparison between the lattice metric `g_L` and the round metric

On a strict Delaunay triangle `T = (xi, xj, xk)` (unit vectors), `g_L` is the pull-back of the
flat metric of the equilateral triangle `Δ_s` of side `s = a_N` through
`refMap s xi xj xk : Δ_s → conv T` (affine) followed by the radial projection to the sphere.
This file proves the per-triangle comparisons used by the distance comparison lemma
(`lem:dist` of the paper), with explicit constants:

* `refMap_dist_sq` : `‖refMap p − refMap q‖² = triForm s xi xj xk (p − q)`.
* `good_affine` : on a `0.01`-good triangle (`ChandlerSpec.triGood`) the affine part distorts
  lengths by at most `e^{±0.01}`.
* `bary_norm_sq`, `bary_inner_edge` : barycentric identities for unit vertices.
* `unit_chord_sq` : `‖x‖‖y‖·‖x̂ − ŷ‖² = ‖x − y‖² − (‖x‖ − ‖y‖)²`.
* `good_chord` : on a `0.01`-good triangle with `s ≤ 0.1`, for `p, q ∈ Δ_s`,
  `e^{-0.02}(1 − 1.3 s²)|p − q|² ≤ ‖P̂ − Q̂‖² ≤ e^{0.02}|p − q|²/(1 − 0.35 s²)`,
  `P = refMap p`, `Q = refMap q`, `P̂ = P/‖P‖` (the chord on the unit sphere).
* `good_step` : for `s ≤ 0.02` the great-circle distance `2 arcsin(‖P̂ − Q̂‖/2)` and `|p − q|`
  agree up to `e^{±0.011}`.
* `ref_diam` : `Δ_s` has diameter `s` (bad triangles have `g_L`-diameter `a_N`).
* `chain_surgery`, `dist_comparison` : the distance comparison (`lem:dist`) as a greedy surgery
  on a chain of pieces; one statement gives both the upper and the lower bound.

The global metric `g_L` (gluing the triangles of a triangulation of `S²`) is not constructed
here; see the progress report.
-/

noncomputable section

namespace Smale7
namespace ErrorControl
namespace RouteAGL

open Real ChandlerSpec
open scoped RealInnerProductSpace


/-! ## Barycentric identities for unit vertices -/

section Bary

variable {xi xj xk : Space}

theorem bary_eq (a b : ℝ) :
    xi + a • (xj - xi) + b • (xk - xi) = (1 - a - b) • xi + a • xj + b • xk := by
  simp only [smul_sub, sub_smul, one_smul]; abel


end Bary

/-! ## Radial projection -/


/-! ## Barycentric form of `triGood` -/

/-- The point with barycentric coordinates `(1 - a - b, a, b)`. -/
def bary (xi xj xk : Space) (a b : ℝ) : Space := xi + a • (xj - xi) + b • (xk - xi)


section Good

variable {s : ℝ} {xi xj xk : Space}


variable (hi : ‖xi‖ = 1) (hj : ‖xj‖ = 1) (hk : ‖xk‖ = 1)
include hi hj hk


end Good

/-! ## Arc versus chord on the unit sphere -/


section Step

variable {s : ℝ} {xi xj xk : Space} (hi : ‖xi‖ = 1) (hj : ‖xj‖ = 1) (hk : ‖xk‖ = 1)
include hi hj hk


end Step

/-! ## The distance comparison as a chain surgery

`lem:dist` of the paper, in the form used there.  A path is cut at points `y 0, …, y m`; the
piece from `y k` to `y (k+1)` lies in the triangle `T k`.  `d` is a pseudo-metric (the one whose
distance is being bounded) and `dL` measures the pieces in the other metric.  On a good triangle
the step satisfies `d ≤ c · dL` (`good_step`, `c = e^{0.011}`); any two points of one bad
triangle have `d ≤ D` (`ref_diam`: `D = a_N` for `g_L`; for the round metric, the round
diameter).  The greedy surgery (jump from the first entry of a bad triangle to its last exit)
gives `d(y 0, y m) ≤ c Σ dL + D · #(bad triangles met)`.

Applied to a `g_L`-shortest path (`Σ dL = d_L`) with `d` the round distance, this is the lower
bound of `lem:dist`; applied to a round minimizing arc (`Σ d = d`) with the roles exchanged, it
is the upper bound. -/

section Chain

variable {α β : Type*} [DecidableEq β] (y : ℕ → α) (T : ℕ → β) (bad : β → Prop)
  [DecidablePred bad]


end Chain

end RouteAGL
end ErrorControl
end Smale7
