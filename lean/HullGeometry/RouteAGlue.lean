import Mathlib
import HullGeometry.RouteAGLMetric
import HullGeometry.RouteAPtCand
import HullGeometry.RouteAEdge

/-!
# Route A, item 8, M6 brick (d1): gluing the triangle identities to Lemma GB

Blueprint: `tasks/active/RA-item8-fiala-blueprint.md`, "(d) design v2", (D5).

* `card_triAt`: the number of triangles of `𝒯` at a vertex `j` is `surfDeg Z j` (each edge at
  `j` lies in exactly two triangles, each triangle at `j` has two edges at `j`).
* `sum_verts_below`: `Σ_T #{corners V of T : f(V) < u} = Σ_{j : f(Z j) < u} surfDeg Z j`.
* `gauss_bonnet`: **Lemma GB** at a level `u ≠ f(Z j)`,
  `Θ(u) = 2π χ_glue(u) − ω(u)`, where `Θ` is the total turning of the level fronts (arcs, interior
  germs, edge germs `β − π/2` per chart), `ω(u) = Σ_{f(Z j) < u} (2π − surfDeg Z j · π/3)`.
-/

noncomputable section

namespace Smale7
namespace ErrorControl
namespace RouteAGL

open Set Real MeasureTheory ChandlerSpec
open scoped RealInnerProductSpace

/-! ### Vertices of the triangles of `𝒯` -/

section Deg

variable {N : ℕ}

/-- `j` is a vertex of `T`. -/
def MemT (j : Fin N) (T : Fin N × Fin N × Fin N) : Prop := T.1 = j ∨ T.2.1 = j ∨ T.2.2 = j

open Classical in
/-- The triangles of `𝒯` at the vertex `j`. -/
def triAt (Z : Fin N → Space) (j : Fin N) : Finset (Fin N × Fin N × Fin N) :=
  (surfTri Z).filter (MemT j)

open Classical in
/-- A sum over the vertices of a triangle with distinct vertices. -/
theorem sum_memT {T : Fin N × Fin N × Fin N} (h1 : T.1 < T.2.1) (h2 : T.2.1 < T.2.2)
    {M : Type*} [AddCommMonoid M] (g : Fin N → M) :
    ∑ j, (if MemT j T then g j else 0) = g T.1 + g T.2.1 + g T.2.2 := by
  rw [← Finset.sum_filter]
  have e : Finset.univ.filter (fun j => MemT j T) = {T.1, T.2.1, T.2.2} := by
    ext j
    simp only [MemT, Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_insert,
      Finset.mem_singleton]
    constructor <;> rintro (h | h | h) <;> simp [h]
  rw [e, Finset.sum_insert, Finset.sum_insert, Finset.sum_singleton, add_assoc]
  · simpa using h2.ne
  · simp only [Finset.mem_insert, Finset.mem_singleton, not_or]
    exact ⟨h1.ne, (h1.trans h2).ne⟩

/-- The third vertex of a triangle with two given vertices `j`, `k`. -/
def third (j k : Fin N) (T : Fin N × Fin N × Fin N) : Fin N :=
  if T.1 ≠ j ∧ T.1 ≠ k then T.1 else if T.2.1 ≠ j ∧ T.2.1 ≠ k then T.2.1 else T.2.2

theorem third_eq {j k w : Fin N} {T : Fin N × Fin N × Fin N} (hjk : j ≠ k) (hjw : j ≠ w)
    (hkw : k ≠ w) (h1 : T.1 < T.2.1) (h2 : T.2.1 < T.2.2)
    (hx : T.1 = j ∨ T.1 = k ∨ T.1 = w) (hy : T.2.1 = j ∨ T.2.1 = k ∨ T.2.1 = w)
    (hz : T.2.2 = j ∨ T.2.2 = k ∨ T.2.2 = w) :
    third j k T = w ∧ MemT j T ∧ MemT k T ∧ MemT w T := by
  obtain ⟨x, y, z⟩ := T
  simp only at h1 h2 hx hy hz
  have hxy := h1.ne
  have hyz := h2.ne
  have hxz := (h1.trans h2).ne
  have hyx := hxy.symm
  have hzy := hyz.symm
  have hzx := hxz.symm
  unfold third MemT
  simp only
  rcases hx with rfl | rfl | rfl <;> rcases hy with rfl | rfl | rfl <;>
    rcases hz with rfl | rfl | rfl <;> simp_all

variable {Z : Fin N → Space} (hZ : ∀ i, ‖Z i‖ = 1) (hinj : Function.Injective Z)
  (hpos : ∀ v : Space, v ≠ 0 → ∃ m, 0 < ⟪v, Z m⟫) (hN : 4 ≤ N)
include hZ hinj hpos hN

omit hZ hinj hpos hN in
/-- Two vertices of a triangle of `𝒯` span an edge of `𝒯`. -/
theorem pair_of_memT {T : Fin N × Fin N × Fin N} (hT : T ∈ surfTri Z) {j k : Fin N}
    (hj : MemT j T) (hk : MemT k T) (hjk : j ≠ k) :
    ∃ w, strictExposedTriple (genericRescale Z) j k w ∧ (T.1 = j ∨ T.1 = k ∨ T.1 = w) ∧
      (T.2.1 = j ∨ T.2.1 = k ∨ T.2.1 = w) ∧ (T.2.2 = j ∨ T.2.2 = k ∨ T.2.2 = w) := by
  have ht := (mem_surfTri.mp hT).2.2
  have hj' : j = T.1 ∨ j = T.2.1 ∨ j = T.2.2 := by
    rcases hj with h | h | h <;> simp [h]
  have hk' : k = T.1 ∨ k = T.2.1 ∨ k = T.2.2 := by
    rcases hk with h | h | h <;> simp [h]
  obtain ⟨w, hw, a, b, c⟩ := strict_of_mem ht hj' hk' hjk
  exact ⟨w, hw, by rcases a with h | h | h <;> simp [h], by rcases b with h | h | h <;> simp [h],
    by rcases c with h | h | h <;> simp [h]⟩

open Classical in
/-- **Each edge of `𝒯` lies in exactly two triangles of `𝒯`.** -/
theorem card_edge_tri {j k : Fin N} (h : strictExposedPair (genericRescale Z) j k) :
    ((surfTri Z).filter fun T => MemT j T ∧ MemT k T).card = 2 := by
  obtain ⟨k₁, k₂, hk12, h1, h2, huniq⟩ := generic_edge_two_tri hZ hinj hpos (has4_fin hN) h
  have hjk : j ≠ k := h.1
  have dist : ∀ {w}, strictExposedTriple (genericRescale Z) j k w → j ≠ w ∧ k ≠ w :=
    fun hw => ⟨hw.2.2.1, hw.2.1⟩
  rw [← Finset.card_pair hk12]
  refine Finset.card_bij (fun T _ => third j k T) ?_ ?_ ?_
  · intro T hT
    obtain ⟨hTs, hj, hk⟩ := Finset.mem_filter.mp hT
    obtain ⟨w, hw, a, b, c⟩ := pair_of_memT hTs hj hk hjk
    obtain ⟨h1, h2, -⟩ := mem_surfTri.mp hTs
    rw [(third_eq hjk (dist hw).1 (dist hw).2 h1 h2 a b c).1]
    rcases huniq w hw with rfl | rfl <;> simp
  · intro T hT T' hT' e
    have e' : third j k T = third j k T' := e
    obtain ⟨hTs, hj, hk⟩ := Finset.mem_filter.mp hT
    obtain ⟨hTs', hj', hk'⟩ := Finset.mem_filter.mp hT'
    obtain ⟨w, hw, a, b, c⟩ := pair_of_memT hTs hj hk hjk
    obtain ⟨w', hw', a', b', c'⟩ := pair_of_memT hTs' hj' hk' hjk
    obtain ⟨h1, h2, -⟩ := mem_surfTri.mp hTs
    obtain ⟨h1', h2', -⟩ := mem_surfTri.mp hTs'
    have E := third_eq hjk (dist hw).1 (dist hw).2 h1 h2 a b c
    have E' := third_eq hjk (dist hw').1 (dist hw').2 h1' h2' a' b' c'
    have ww : w' = w := by rw [← E.1, ← E'.1]; exact e'.symm
    subst ww
    have back : ∀ m, MemT m T → m = T.1 ∨ m = T.2.1 ∨ m = T.2.2 := fun m h => by
      rcases h with h | h | h <;> simp [h]
    have key : ∀ m, (m = j ∨ m = k ∨ m = w') → m = T.1 ∨ m = T.2.1 ∨ m = T.2.2 := by
      rintro m (rfl | rfl | rfl)
      · exact back _ E.2.1
      · exact back _ E.2.2.1
      · exact back _ E.2.2.2
    have := sorted_eq h1 h2 h1' h2' (by
      intro m hm
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hm
      rcases hm with rfl | rfl | rfl
      · exact key _ a'
      · exact key _ b'
      · exact key _ c')
    exact this.symm
  · intro m hm
    have hm' : strictExposedTriple (genericRescale Z) j k m := by
      rcases Finset.mem_insert.mp hm with rfl | hm
      · exact h1
      · rw [Finset.mem_singleton.mp hm]; exact h2
    obtain ⟨x, y, z, hmem, hx, hy, hz⟩ := sorted_of_strict hm'
    obtain ⟨h1', h2', -⟩ := mem_surfTri.mp hmem
    have := third_eq hjk (dist hm').1 (dist hm').2 h1' h2' hx hy hz
    exact ⟨(x, y, z), Finset.mem_filter.mpr ⟨hmem, this.2.1, this.2.2.1⟩, this.1⟩

open Classical in
/-- **Triangles at a vertex = `surfDeg`.** -/
theorem card_triAt (j : Fin N) : ((triAt Z j).card : ℝ) = surfDeg Z j := by
  classical
  have hdeg : (surfDeg Z j : ℝ) =
      ((Finset.univ.filter fun k => strictExposedPair (genericRescale Z) j k).card : ℝ) := by
    simp only [surfDeg, if_pos hpos, delaunayDeg]
  rw [hdeg]
  -- double count the pairs `(T, k)` with `j, k` vertices of `T`, `k ≠ j`
  have hS1 : ∑ T ∈ surfTri Z, ∑ k, (if MemT j T ∧ MemT k T ∧ k ≠ j then (1 : ℝ) else 0) =
      2 * (triAt Z j).card := by
    rw [triAt, Finset.card_filter, Nat.cast_sum, Finset.mul_sum]
    refine Finset.sum_congr rfl fun T hT => ?_
    obtain ⟨h1, h2, -⟩ := mem_surfTri.mp hT
    by_cases hj : MemT j T
    · have e : ∀ k, (if MemT j T ∧ MemT k T ∧ k ≠ j then (1 : ℝ) else 0) =
          if MemT k T then (if k ≠ j then 1 else 0) else 0 := fun k => by
        by_cases a : MemT k T <;> by_cases b : k ≠ j <;> simp [hj, a, b]
      simp only [e, sum_memT h1 h2, if_pos hj, Nat.cast_one, mul_one]
      have hxy := h1.ne
      have hyz := h2.ne
      have hxz := (h1.trans h2).ne
      rcases hj with h | h | h <;> subst h <;> simp [hxy, hyz, hxz, hxy.symm, hyz.symm,
        hxz.symm] <;> norm_num
    · simp [hj]
  have hS2 : ∑ T ∈ surfTri Z, ∑ k, (if MemT j T ∧ MemT k T ∧ k ≠ j then (1 : ℝ) else 0) =
      2 * (Finset.univ.filter fun k => strictExposedPair (genericRescale Z) j k).card := by
    rw [Finset.sum_comm, Finset.card_filter, Nat.cast_sum, Finset.mul_sum]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [← Finset.sum_filter]
    by_cases hp : strictExposedPair (genericRescale Z) j k
    · have hjk : j ≠ k := hp.1
      have e : (surfTri Z).filter (fun T => MemT j T ∧ MemT k T ∧ k ≠ j) =
          (surfTri Z).filter (fun T => MemT j T ∧ MemT k T) := by
        ext T; simp [hjk.symm]
      rw [e, Finset.sum_const, card_edge_tri hZ hinj hpos hN hp, if_pos hp]
      simp
    · have e : (surfTri Z).filter (fun T => MemT j T ∧ MemT k T ∧ k ≠ j) = ∅ := by
        refine Finset.filter_eq_empty_iff.mpr fun T hT ⟨hj, hk, hkj⟩ => hp ?_
        obtain ⟨w, hw, -⟩ := pair_of_memT hT hj hk (Ne.symm hkj)
        exact generic_tri_edge hZ hinj hpos (has4_fin hN) hw
      rw [e, if_neg hp]
      simp
  have := hS1.symm.trans hS2
  linarith

end Deg

/-! ### Corners of the charts below the level -/

section Verts

variable {N : ℕ} {Z : Fin N → Space} (hZ : ∀ i, ‖Z i‖ = 1) (hinj : Function.Injective Z)
  (hpos : ∀ v : Space, v ≠ 0 → ∃ m, 0 < ⟪v, Z m⟫) (hN : 4 ≤ N) {s : ℝ} (hs : 0 < s)


end Verts

/-! ### Lemma GB -/

section GB

variable {N : ℕ} (Z : Fin N → Space) (s : ℝ) (S : Src Z) (W : Finset (Fin S.M)) (hW : W.Nonempty)
    (oW : Fin S.M →
    NNReal) (u : ℝ)


variable {Z s S W hW oW u}
variable (hZ : ∀ i, ‖Z i‖ = 1) (hinj : Function.Injective Z)
  (hpos : ∀ v : Space, v ≠ 0 → ∃ m, 0 < ⟪v, Z m⟫) (hN : 4 ≤ N) (hs : 0 < s)
include hZ hinj hpos hN hs


end GB

/-! ### Edge points are paired across the two triangles of an edge -/

section Pair


variable {N : ℕ} {Z : Fin N → Space} (hZ : ∀ i, ‖Z i‖ = 1) (hinj : Function.Injective Z)
  (hpos : ∀ v : Space, v ≠ 0 → ∃ m, 0 < ⟪v, Z m⟫) (hN : 4 ≤ N) {s : ℝ} (hs : 0 < s)


include hZ hinj hpos hN hs


end Pair

section PairSum

variable {N : ℕ} (Z : Fin N → Space) (s : ℝ) (S : Src Z) (W : Finset (Fin S.M)) (hW : W.Nonempty)
    (oW : Fin S.M →
    NNReal) (u : ℝ)


variable {Z s S W hW oW u}
variable (hZ : ∀ i, ‖Z i‖ = 1) (hinj : Function.Injective Z)
  (hpos : ∀ v : Space, v ≠ 0 → ∃ m, 0 < ⟪v, Z m⟫) (hN : 4 ≤ N) (hs : 0 < s)
include hZ hinj hpos hN hs


end PairSum

/-! ### The terms of Lemma GB at a generic level -/

section Terms

variable {N : ℕ} {Z : Fin N → Space} (hZ : ∀ i, ‖Z i‖ = 1) (hinj : Function.Injective Z)
  (hpos : ∀ v : Space, v ≠ 0 → ∃ m, 0 < ⟪v, Z m⟫) (hN : 4 ≤ N) {s : ℝ} (hs : 0 < s)
include hZ hinj hpos hN hs


end Terms

end RouteAGL
end ErrorControl
end Smale7
