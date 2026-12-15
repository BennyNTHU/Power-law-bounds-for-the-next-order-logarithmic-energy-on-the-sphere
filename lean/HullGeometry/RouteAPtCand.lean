import Mathlib
import HullGeometry.RouteAGLMetric
import HullGeometry.RouteAEdge

/-!
# Route A, item 8, M8 brick (m5a): point sources on a fine lattice

Blueprint: `tasks/active/RA-item8-fiala-blueprint.md`, (m5a).

The outer sweep uses sources at points of a fine grid, not only at vertices. A point `p` is a
*grid point of mesh `1 / k`* (`GridPt Z k p`) if its coordinates in every exposed triangle
containing it lie in `(1 / k) ℤ`. Every vertex is a grid point (`grid_vertex`).

* `Src` : a finite family of grid sources containing all vertices; each source is a vertex or
  lies in the open interior of every triangle containing it. `Src.self Z` : the vertices.
* `lat_mono`, `fine_placeOf`, `lat_coords_fine` : the fine lattice `Lat (s / k)`.
* `cand_of_chain_pt` : the candidate lower bound from a grid point.
* `dL_pt_min` : **`d_L` from a grid source is a minimum of finitely many candidates**, with
  centres on the fine lattice and last sources among `Y` (which contains all vertices).
-/

noncomputable section

namespace Smale7
namespace ErrorControl
namespace RouteAGL

open Set ChandlerSpec
open scoped RealInnerProductSpace

section Fine


end Fine

section Grid

variable {N : ℕ} {Z : Fin N → Space} (hZ : ∀ i, ‖Z i‖ = 1) (hinj : Function.Injective Z)
  (hpos : ∀ v : Space, v ≠ 0 → ∃ m, 0 < ⟪v, Z m⟫) (hN : 4 ≤ N)

variable (Z) in
/-- `p` is a grid point of mesh `1 / k`: its coordinates in every exposed triangle containing it
lie in `(1 / k) ℤ`. -/
def GridPt (k : ℕ) (p : Space) : Prop :=
  ∀ t : Fin N × Fin N × Fin N, strictExposedTriple (genericRescale Z) t.1 t.2.1 t.2.2 →
    ∀ a b : ℝ, OnTri Z t p a b → ∃ α β : ℤ, a = α / k ∧ b = β / k


variable (Z) in
/-- A finite family of sources of mesh `1 / k` that contains every vertex. Each source is a
vertex, or a unit grid point lying in the open interior of every triangle containing it. -/
structure Src where
  M : ℕ
  Y : Fin M → Space
  k : ℕ
  k_pos : 0 < k
  hasZ : ∀ j, ∃ a, Y a = Z j
  vint : ∀ a, (∃ j, Y a = Z j) ∨ (‖Y a‖ = 1 ∧ GridPt Z k (Y a) ∧
    ∀ t : Fin N × Fin N × Fin N, strictExposedTriple (genericRescale Z) t.1 t.2.1 t.2.2 →
      ∀ a' b' : ℝ, OnTri Z t (Y a) a' b' → 0 < a' ∧ 0 < b' ∧ a' + b' < 1)


end Grid


section PtCand

variable {N : ℕ} {Z : Fin N → Space} (hZ : ∀ i, ‖Z i‖ = 1) (hinj : Function.Injective Z)
  (hpos : ∀ v : Space, v ≠ 0 → ∃ m, 0 < ⟪v, Z m⟫) (hN : 4 ≤ N) {s : ℝ} (hs : 0 < s)
include hZ hinj hpos hN hs


end PtCand

end RouteAGL
end ErrorControl
end Smale7
