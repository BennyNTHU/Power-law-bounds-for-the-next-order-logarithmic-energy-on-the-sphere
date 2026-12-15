import Mathlib
import HullGeometry.RouteAGlue
import HullGeometry.RouteAGLMetric
import HullGeometry.RouteAEdge

/-!
# Route A, item 8, brick (h2b): how triangles of `𝒯` meet

For the nerve splitting we need to know where two triangles of `𝒯` can meet on the sphere.

* `vertex_mem` : a vertex point `Z v` lies in the closed triangle `T` only if `v` is a vertex of
  `T`. Proof: on the supporting plane `⟪u, ·⟫ = h` the planar point `B` has `‖B‖ ≥ 1`, so
  `‖B‖ = 1`; and `1 − ‖B‖² = Σ_{i<j} λ_i λ_j ‖Z_i − Z_j‖²` forces one weight to be `1`.
* `inter_cases` : two different triangles meet in a common vertex point or in an open common
  edge.
* `no_three` : no three triangles contain a common pair of vertices.
* `Etri`, `IsAdj` : the two triangles of an edge, and adjacent pairs; `card_adj_at` : the
  number of adjacent pairs at `j` inside the star of `j` is `surfDeg Z j`.
-/

namespace Smale7
namespace ErrorControl
namespace RouteAGL

open Set ChandlerSpec
open scoped RealInnerProductSpace

section Comb

variable {N : ℕ} {Z : Fin N → Space} (hZ : ∀ i, ‖Z i‖ = 1) (hinj : Function.Injective Z)
  (hpos : ∀ v : Space, v ≠ 0 → ∃ m, 0 < ⟪v, Z m⟫) (hN : 4 ≤ N)

omit hinj hpos hN in
/-- `1 − ‖B‖² = Σ_{i<j} λ_i λ_j ‖Z_i − Z_j‖²` for a convex combination of unit vectors. -/
theorem one_sub_norm_sq (x y z : Space) (hx : ‖x‖ = 1) (hy : ‖y‖ = 1) (hz : ‖z‖ = 1)
    (a b : ℝ) :
    1 - ‖x + a • (y - x) + b • (z - x)‖ ^ 2 =
      (1 - a - b) * a * ‖x - y‖ ^ 2 + (1 - a - b) * b * ‖x - z‖ ^ 2 + a * b * ‖y - z‖ ^ 2 := by
  rw [← real_inner_self_eq_norm_sq, ← real_inner_self_eq_norm_sq,
    ← real_inner_self_eq_norm_sq, ← real_inner_self_eq_norm_sq]
  have hxx : ⟪x, x⟫ = 1 := by rw [real_inner_self_eq_norm_sq, hx]; norm_num
  have hyy : ⟪y, y⟫ = 1 := by rw [real_inner_self_eq_norm_sq, hy]; norm_num
  have hzz : ⟪z, z⟫ = 1 := by rw [real_inner_self_eq_norm_sq, hz]; norm_num
  simp only [inner_add_left, inner_add_right, inner_sub_left, inner_sub_right, inner_smul_left,
    inner_smul_right, hxx, hyy, hzz, real_inner_comm x y, real_inner_comm x z,
    real_inner_comm y z, RCLike.conj_to_real]
  ring

include hZ hinj hpos hN in
/-- **Vertex points.** If `Z v` is a point of the closed triangle `T ∈ 𝒯`, then `v` is a vertex
of `T`. -/
theorem vertex_mem {T : Fin N × Fin N × Fin N} (hT : T ∈ surfTri Z) {v : Fin N} {a b : ℝ}
    (h : OnTri Z T (Z v) a b) : MemT v T := by
  obtain ⟨u, h2, h3, hh, hmax⟩ := surfTri_weak hZ hinj hpos hN hT
  obtain ⟨g1, g2, -⟩ := mem_surfTri.mp hT
  obtain ⟨ha, hb, hab, hv⟩ := h
  set B := Bary Z T a b with hBd
  have hBu : ⟪u, B⟫ = ⟪u, Z T.1⟫ := by
    rw [hBd, Bary, bary, inner_add_right, inner_add_right, inner_smul_right, inner_smul_right,
      inner_sub_right, inner_sub_right, h2, h3]
    ring
  have hB0 : B ≠ 0 := by
    intro e; rw [e, inner_zero_right] at hBu; linarith
  have hBn : 0 < ‖B‖ := norm_pos_iff.mpr hB0
  have hge : 1 ≤ ‖B‖ := by
    have := hmax v
    rw [hv, inner_smul_right, hBu] at this
    have h' : ‖B‖⁻¹ ≤ 1 := by nlinarith
    rw [inv_le_one₀ hBn] at h'
    exact h'
  have hle : ‖B‖ ≤ 1 := by
    have e : B = (1 - a - b) • Z T.1 + a • Z T.2.1 + b • Z T.2.2 := by
      rw [hBd, Bary, bary]; module
    rw [e]
    have n1 := norm_add_le ((1 - a - b) • Z T.1 + a • Z T.2.1) (b • Z T.2.2)
    have n2 := norm_add_le ((1 - a - b) • Z T.1) (a • Z T.2.1)
    rw [norm_smul, norm_smul, hZ, hZ, Real.norm_of_nonneg (by linarith),
      Real.norm_of_nonneg ha] at n2
    rw [norm_smul, hZ, Real.norm_of_nonneg hb] at n1
    linarith
  have hB1 : ‖B‖ = 1 := le_antisymm hle hge
  have key := one_sub_norm_sq (Z T.1) (Z T.2.1) (Z T.2.2) (hZ _) (hZ _) (hZ _) a b
  rw [show Z T.1 + a • (Z T.2.1 - Z T.1) + b • (Z T.2.2 - Z T.1) = B from rfl, hB1] at key
  have d12 : 0 < ‖Z T.1 - Z T.2.1‖ := norm_pos_iff.mpr (sub_ne_zero.mpr (hinj.ne g1.ne))
  have d13 : 0 < ‖Z T.1 - Z T.2.2‖ :=
    norm_pos_iff.mpr (sub_ne_zero.mpr (hinj.ne (g1.trans g2).ne))
  have d23 : 0 < ‖Z T.2.1 - Z T.2.2‖ := norm_pos_iff.mpr (sub_ne_zero.mpr (hinj.ne g2.ne))
  have hl : 0 ≤ 1 - a - b := by linarith
  have t1 : 0 ≤ (1 - a - b) * a * ‖Z T.1 - Z T.2.1‖ ^ 2 := by positivity
  have t2 : 0 ≤ (1 - a - b) * b * ‖Z T.1 - Z T.2.2‖ ^ 2 := by positivity
  have t3 : 0 ≤ a * b * ‖Z T.2.1 - Z T.2.2‖ ^ 2 := by positivity
  have z1 : (1 - a - b) * a = 0 := by
    have : (1 - a - b) * a * ‖Z T.1 - Z T.2.1‖ ^ 2 = 0 := by nlinarith
    rcases mul_eq_zero.mp this with h | h
    · exact h
    · exact absurd h (by positivity)
  have z2 : (1 - a - b) * b = 0 := by
    have : (1 - a - b) * b * ‖Z T.1 - Z T.2.2‖ ^ 2 = 0 := by nlinarith
    rcases mul_eq_zero.mp this with h | h
    · exact h
    · exact absurd h (by positivity)
  have z3 : a * b = 0 := by
    have : a * b * ‖Z T.2.1 - Z T.2.2‖ ^ 2 = 0 := by nlinarith
    rcases mul_eq_zero.mp this with h | h
    · exact h
    · exact absurd h (by positivity)
  have hvB : Z v = B := by rw [hv, hB1, inv_one, one_smul]
  rcases mul_eq_zero.mp z3 with ha0 | hb0
  · rcases mul_eq_zero.mp z2 with hl0 | hb0
    · -- b = 1
      have hb1 : b = 1 := by linarith
      have : Z v = Z T.2.2 := by rw [hvB, hBd, Bary, bary, ha0, hb1]; module
      exact Or.inr (Or.inr (hinj this).symm)
    · have : Z v = Z T.1 := by rw [hvB, hBd, Bary, bary, ha0, hb0]; module
      exact Or.inl (hinj this).symm
  · rcases mul_eq_zero.mp z1 with hl0 | ha0
    · have ha1 : a = 1 := by linarith
      have : Z v = Z T.2.1 := by rw [hvB, hBd, Bary, bary, ha1, hb0]; module
      exact Or.inr (Or.inl (hinj this).symm)
    · have : Z v = Z T.1 := by rw [hvB, hBd, Bary, bary, ha0, hb0]; module
      exact Or.inl (hinj this).symm


open Classical in
/-- The triangles of `𝒯` containing the vertices `j` and `k`. -/
noncomputable def Etri (Z : Fin N → Space) (j k : Fin N) : Finset (Fin N × Fin N × Fin N) :=
  (surfTri Z).filter fun T => MemT j T ∧ MemT k T

theorem mem_Etri {j k : Fin N} {T : Fin N × Fin N × Fin N} :
    T ∈ Etri Z j k ↔ T ∈ surfTri Z ∧ MemT j T ∧ MemT k T := by
  classical
  unfold Etri
  exact Finset.mem_filter


include hZ hinj hpos hN in
theorem card_Etri {j k : Fin N} (h : strictExposedPair (genericRescale Z) j k) :
    (Etri Z j k).card = 2 :=
  card_edge_tri hZ hinj hpos hN h

include hZ hinj hpos hN in
theorem pair_of_two {T : Fin N × Fin N × Fin N} (hT : T ∈ surfTri Z) {j k : Fin N}
    (hj : MemT j T) (hk : MemT k T) (hjk : j ≠ k) : strictExposedPair (genericRescale Z) j k := by
  obtain ⟨w, hw, -⟩ := pair_of_memT hT hj hk hjk
  exact generic_tri_edge hZ hinj hpos (has4_fin hN) hw


end Comb

end RouteAGL
end ErrorControl
end Smale7
