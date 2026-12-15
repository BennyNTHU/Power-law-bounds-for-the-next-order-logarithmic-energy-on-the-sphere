import Mathlib
import HullGeometry.RouteAGL

/-!
# Route A, item 7: the lattice metric `d_L` and the distance comparison

Let `V : ι → Space` be unit vectors and `Tri` a finite family of triangles `t = (i, j, k)`.
The closed spherical triangle `region V t` is the radial projection of the planar triangle
`conv(V i, V j, V k)`; a point of it is described by barycentric coordinates `(a, b)`
(`OnTri`).  Each triangle carries the flat metric of the equilateral triangle `Δ_s`.

`d_L` is defined as the infimum, over *chains* `x = y₀, y₁, …, y_m = y` in which consecutive
points lie in a common triangle of `Tri`, of the sum of the flat distances `|p_k − q_k|` in
`Δ_s` (`Chain`, `Chain.cost`, `dL`).  This is the length metric of the polyhedral surface obtained
by gluing the flat triangles (a polygonal path in a flat triangle is shortest when straight),
and it needs no theory of rectifiable curves.

Main results (round distance = `InnerProductGeometry.angle`):

* `chain_lower` / `dL_lower` (lower bound of `lem:dist`): for every chain,
  `∠(x, y) ≤ e^{0.011}·cost + D·#(bad triangles used)`, where `D` bounds the round diameter of
  bad triangles; hence `∠(x, y) ≤ e^{0.011} d_L(x, y) + D n_T`.
* `dL_upper` (upper bound of `lem:dist`): if `Tri` covers the sphere, then for unit `z, w`,
  not antipodal, `d_L(z, w) ≤ e^{0.011} ∠(z, w) + a_N · #(bad triangles meeting the arc)`.
* `bad_diam` : a triangle with chord edges `≤ E ≤ 0.1` has round diameter `≤ 1.01 E`.
-/

noncomputable section

namespace Smale7
namespace ErrorControl
namespace RouteAGL

open Real ChandlerSpec InnerProductGeometry
open scoped RealInnerProductSpace

/-! ## Round distance -/

theorem angle_unit {x y : Space} (hx : ‖x‖ = 1) (hy : ‖y‖ = 1) :
    angle x y = arccos ⟪x, y⟫ := by
  unfold InnerProductGeometry.angle; rw [hx, hy]; simp


/-! ## Triangles, chains and `d_L` -/

section Chains

variable {ι : Type*} (V : ι → Space) (Tri : Finset (ι × ι × ι)) (s : ℝ)

/-- The point of the planar triangle `t` with barycentric coordinates `(1 - a - b, a, b)`. -/
def Bary (t : ι × ι × ι) (a b : ℝ) : Space := bary (V t.1) (V t.2.1) (V t.2.2) a b

/-- `p` is the radial projection of the point `(a, b)` of the planar triangle `t`. -/
def OnTri (t : ι × ι × ι) (p : Space) (a b : ℝ) : Prop :=
  0 ≤ a ∧ 0 ≤ b ∧ a + b ≤ 1 ∧ p = ‖Bary V t a b‖⁻¹ • Bary V t a b

/-- The closed spherical triangle. -/
def region (t : ι × ι × ι) : Set Space := {p | ∃ a b, OnTri V t p a b}


variable {V Tri s}


/-! ## Points of triangles -/


variable (V) in
/-- Triangles whose planar points are never `0` (true for small triangles near the sphere). -/
def NonDeg (t : ι × ι × ι) : Prop := ∀ a b, 0 ≤ a → 0 ≤ b → a + b ≤ 1 → Bary V t a b ≠ 0


/-! ## Good steps: flat length versus round distance -/

variable (hV : ∀ i, ‖V i‖ = 1)
include hV


/-! ## Lower bound of `lem:dist` -/


end Chains

/-! ## Greedy subdivision of an interval by finitely many closed sets -/


/-! ## Great-circle arcs -/


section ArcProps

variable {z e : Space} (hz : ‖z‖ = 1) (he : ‖e‖ = 1) (hze : ⟪z, e⟫ = 0)
include hz he hze


end ArcProps

/-! ## Closedness of the spherical triangles -/

section Upper

variable {ι : Type*} {V : ι → Space} {Tri : Finset (ι × ι × ι)} {s : ℝ}


/-! ## Upper bound of `lem:dist` -/

variable (hV : ∀ i, ‖V i‖ = 1)
include hV


end Upper

end RouteAGL
end ErrorControl
end Smale7
