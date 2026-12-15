import Mathlib
import HullGeometry.RouteATri

/-!
# Route A, item 8, milestone M2: the edges of `𝒯`

Blueprint: `tasks/active/RA-item8-fiala-blueprint.md`.

* `onTri_swap12`, `onTri_swap23`, `flatPos_swap12`, `flatPos_swap23` : reordering the vertices
  of a triangle changes the flat positions by an isometry of `ℂ` (a symmetry of the
  equilateral triangle).
* `PermPlaced`, `permPlaced_of_mem`, `step_of_perm` : any reordering of the vertices of a
  triangle is placed by an isometry; steps transfer between vertex orders.
* `generic_edge_meet` : two triangles of `𝒯` on a common edge `ij` meet only along that edge.
* `generic_edge_int` : a triangle of `𝒯` through a point of the open edge `ij` of a triangle
  of `𝒯` has `i` and `j` among its vertices.
* `rhombusPos`, `rhombus_ext` : the rhombus chart of an edge (one triangle in flat position, the
  other reflected across the edge) extends isometrically across every triangle of `𝒯` near the
  edge.
* `sorted_of_strict`, `surf_dL_le_step` : steps in a triangle of `𝒯` in any vertex order bound
  `d_L` over `surfTri`.
* `surf_edge_dist` : **M2, edge case.** Near a point of an open edge, `d_L` over `surfTri` is the
  planar distance in the rhombus chart.
-/

noncomputable section

namespace Smale7
namespace ErrorControl
namespace RouteAGL

open Real ChandlerSpec
open scoped RealInnerProductSpace ComplexConjugate

/-! ## Vertex permutations and symmetries of the flat triangle -/

section Perm

variable {ι : Type*} {V : ι → Space}


theorem strict_of_mem {Z : ι → Space} {x y z : ι} (ht : strictExposedTriple Z x y z) {i j : ι}
    (hi : i = x ∨ i = y ∨ i = z) (hj : j = x ∨ j = y ∨ j = z) (hij : i ≠ j) :
    ∃ w, strictExposedTriple Z i j w ∧ (x = i ∨ x = j ∨ x = w) ∧ (y = i ∨ y = j ∨ y = w) ∧
      (z = i ∨ z = j ∨ z = w) := by
  rcases hi with rfl | rfl | rfl <;> rcases hj with rfl | rfl | rfl
  · exact absurd rfl hij
  · exact ⟨z, ht, by simp⟩
  · exact ⟨y, strict_swap23 ht, by simp⟩
  · exact ⟨z, strict_swap12 ht, by simp⟩
  · exact absurd rfl hij
  · exact ⟨x, strict_swap23 (strict_swap12 ht), by simp⟩
  · exact ⟨y, strict_swap12 (strict_swap23 ht), by simp⟩
  · exact ⟨x, strict_swap12 (strict_swap23 (strict_swap12 ht)), by simp⟩
  · exact absurd rfl hij

end Perm


/-! ## Edges of `𝒯` -/

section Edges

variable {ι : Type*} [Fintype ι] {Z : ι → Space} (hZ : ∀ i, ‖Z i‖ = 1)
  (hinj : Function.Injective Z) (hpos : ∀ v : Space, v ≠ 0 → ∃ m, 0 < ⟪v, Z m⟫) (h4 : Has4 ι)
include hZ hinj hpos h4


section Rhombus

variable {i j k₁ k₂ : ι} (h1 : strictExposedTriple (genericRescale Z) i j k₁)
  (h2 : strictExposedTriple (genericRescale Z) i j k₂) (hk : k₁ ≠ k₂) (s : ℝ)
include h1 h2 hk


end Rhombus

end Edges

/-! ## Distances from an edge point, on `surfTri` -/

section SurfEdge

variable {N : ℕ} {Z : Fin N → Space} (hZ : ∀ i, ‖Z i‖ = 1) (hinj : Function.Injective Z)
  (hpos : ∀ v : Space, v ≠ 0 → ∃ m, 0 < ⟪v, Z m⟫) (hN : 4 ≤ N)
include hZ hinj hpos hN

omit hZ hinj hpos hN in
/-- Every triangle of `𝒯` appears in `surfTri` in increasing order. -/
theorem sorted_of_strict {i j k : Fin N} (h : strictExposedTriple (genericRescale Z) i j k) :
    ∃ x y z : Fin N, (x, y, z) ∈ surfTri Z ∧ (x = i ∨ x = j ∨ x = k) ∧ (y = i ∨ y = j ∨ y = k) ∧
      (z = i ∨ z = j ∨ z = k) := by
  have done : ∀ {x y z : Fin N}, x < y → y < z → strictExposedTriple (genericRescale Z) x y z →
      (x = i ∨ x = j ∨ x = k) → (y = i ∨ y = j ∨ y = k) → (z = i ∨ z = j ∨ z = k) →
      ∃ x y z : Fin N, (x, y, z) ∈ surfTri Z ∧ (x = i ∨ x = j ∨ x = k) ∧
        (y = i ∨ y = j ∨ y = k) ∧ (z = i ∨ z = j ∨ z = k) :=
    fun h1 h2 h hx hy hz => ⟨_, _, _, mem_surfTri.mpr ⟨h1, h2, h⟩, hx, hy, hz⟩
  obtain ⟨hij, hjk, hik, -⟩ := id h
  rcases lt_or_gt_of_ne hij with a | a <;> rcases lt_or_gt_of_ne hjk with b | b <;>
    rcases lt_or_gt_of_ne hik with c | c
  · exact done a b h (by simp) (by simp) (by simp)
  · exact absurd (a.trans (b.trans c)) (lt_irrefl _)
  · exact done c b (strict_swap23 h) (by simp) (by simp) (by simp)
  · exact done c a (strict_swap12 (strict_swap23 h)) (by simp) (by simp) (by simp)
  · exact done a c (strict_swap12 h) (by simp) (by simp) (by simp)
  · exact done b c (strict_swap23 (strict_swap12 h)) (by simp) (by simp) (by simp)
  · exact absurd (b.trans (a.trans c)) (lt_irrefl _)
  · exact done b a (strict_swap12 (strict_swap23 (strict_swap12 h))) (by simp) (by simp)
      (by simp)


end SurfEdge

end RouteAGL
end ErrorControl
end Smale7
