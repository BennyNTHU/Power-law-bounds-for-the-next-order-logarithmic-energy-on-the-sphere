import Mathlib
import HullGeometry.RouteAHull

/-!
# Route A, gap S: `lem:dist` on the weakly exposed triangles, counted by bad vertices

`ChandlerSpec.badTri` counts only *strictly* exposed triangles.  When four or more points are
cocircular, a hull face is a polygon and its triangles are only weakly exposed.  The Chandler-side
fix is in `Paper2/RouteAHcov.lean` (`weak_strict`, `weak_triangle_good`): a weakly
exposed triple at a core-good cell is strict and `0.01`-good, so `ChandlerSpec.GapVStatement`
now also covers every vertex of a weak bad triangle (`ChandlerSpec.weakBadTri`).

A face with `k` cocircular points has `C(k,3)` weakly exposed triples, so the number of bad
*triangles* is no longer linear in the number of bad *cells*.  This file therefore counts the
error terms of `lem:dist` by bad vertices:

* `Chain.append`, `dL_triangle` : concatenation; `d_L` satisfies the triangle inequality.
* `chain_lower_v` : `∠(x,y) ≤ e^{0.011} cost + 2r · #(bad first vertices used)`, if every
  triangle with a bad first vertex `v` lies within round distance `r` of `v` (surgery keyed by
  the first vertex).
* `dL_upper_v` : `d_L(z,w) ≤ e^{0.011} ∠(z,w) + 2s · #(bad first vertices meeting the arc)`
  (surgery through the vertex `v`, two flat steps of length `≤ s`).
* `triGood_swap12`, `triGood_swap23`, `triGood_perm` : `0.01`-goodness does not depend on the
  vertex order.
* `rotate_face`, `hull_cover_distinct` : the *distinct* weakly exposed triples cover the sphere.
* `dist_weak` : `lem:dist` on `weakTri Z` with vertex counts (`r = 2ρ`).
* `good_of_not_weakBad` : a weakly exposed triple outside `weakBadTri` is `0.01`-good in its
  own vertex order.
-/

noncomputable section

namespace Smale7
namespace ErrorControl
namespace RouteAGL

open Real ChandlerSpec InnerProductGeometry
open scoped RealInnerProductSpace

/-! ## Concatenation and the triangle inequality -/

section Append

variable {ι : Type*} {V : ι → Space} {Tri : Finset (ι × ι × ι)} {s : ℝ}


variable (hV : ∀ i, ‖V i‖ = 1)
include hV

theorem vertex_onTri (t : ι × ι × ι) : OnTri V t (V t.1) 0 0 := by
  refine ⟨le_rfl, le_rfl, by norm_num, ?_⟩
  have e : Bary V t 0 0 = V t.1 := by simp [Bary, bary]
  rw [e, hV, inv_one, one_smul]

theorem vertex_mem_region (t : ι × ι × ι) : V t.1 ∈ region V t := ⟨0, 0, vertex_onTri hV t⟩


end Append

/-! ## Lower bound keyed by the first vertex -/

section Vertex

variable {ι : Type*} {V : ι → Space} {Tri : Finset (ι × ι × ι)} {s : ℝ}
variable (hV : ∀ i, ‖V i‖ = 1)
include hV


end Vertex

/-! ## `0.01`-goodness does not depend on the vertex order -/

section Perm

variable {s : ℝ} {xi xj xk : Space}


variable (hs : s ≠ 0)
include hs


end Perm

/-! ## Covering by distinct weakly exposed triples -/

section Distinct

variable {ι : Type*} [Fintype ι] {Z : ι → Space}

/-- Rotation of a supporting plane through `Z i`, `Z j` (possibly equal) about the line
`Z i Z j`, given a direction `v ⊥ u, Z j − Z i` in which some point rises. -/
theorem rotate_core {i j : ι} {u v : Space} (hu : u ≠ 0) (hij : ⟪u, Z j⟫ = ⟪u, Z i⟫)
    (hmax : ∀ m, ⟪u, Z m⟫ ≤ ⟪u, Z i⟫) (hvu : ⟪v, u⟫ = 0) (hvj : ⟪v, Z j⟫ = ⟪v, Z i⟫)
    (hrise : ∃ m, ⟪v, Z i⟫ < ⟪v, Z m⟫) :
    ∃ (u' : Space) (k : ι), u' ≠ 0 ∧ Z k ≠ Z i ∧ Z k ≠ Z j ∧ ⟪u', Z j⟫ = ⟪u', Z i⟫ ∧
      ⟪u', Z k⟫ = ⟪u', Z i⟫ ∧ ∀ m, ⟪u', Z m⟫ ≤ ⟪u', Z i⟫ := by
  classical
  set S := Finset.univ.filter (fun m => ⟪v, Z i⟫ < ⟪v, Z m⟫) with hS
  have hSne : S.Nonempty := by
    obtain ⟨m, hm⟩ := hrise; exact ⟨m, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hm⟩⟩
  let r : ι → ℝ := fun m => (⟪u, Z i⟫ - ⟪u, Z m⟫) / (⟪v, Z m⟫ - ⟪v, Z i⟫)
  obtain ⟨k, hkS, hkmin⟩ := S.exists_min_image r hSne
  have hk := (Finset.mem_filter.mp hkS).2
  have hdk : 0 < ⟪v, Z k⟫ - ⟪v, Z i⟫ := by linarith
  set t := r k with ht
  have ht0 : 0 ≤ t := div_nonneg (sub_nonneg.mpr (hmax k)) hdk.le
  have hin : ∀ x, ⟪u + t • v, x⟫ = ⟪u, x⟫ + t * ⟪v, x⟫ := fun x => by
    rw [inner_add_left, real_inner_smul_left]
  refine ⟨u + t • v, k, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro h0
    have := hin u
    rw [h0, inner_zero_left, hvu, mul_zero, add_zero] at this
    exact hu (inner_self_eq_zero.mp this.symm)
  · intro h; rw [h] at hk; exact lt_irrefl _ hk
  · intro h; rw [h, hvj] at hk; exact lt_irrefl _ hk
  · rw [hin, hin, hij, hvj]
  · rw [hin, hin]
    have : t * (⟪v, Z k⟫ - ⟪v, Z i⟫) = ⟪u, Z i⟫ - ⟪u, Z k⟫ := by
      rw [ht]; exact div_mul_cancel₀ _ hdk.ne'
    linarith
  · intro m
    rw [hin, hin]
    by_cases hm : ⟪v, Z i⟫ < ⟪v, Z m⟫
    · have hmS : m ∈ S := Finset.mem_filter.mpr ⟨Finset.mem_univ _, hm⟩
      have hle : t ≤ r m := hkmin m hmS
      have hdm : 0 < ⟪v, Z m⟫ - ⟪v, Z i⟫ := by linarith
      have := (le_div_iff₀ hdm).mp hle
      linarith
    · push Not at hm
      have := mul_le_mul_of_nonneg_left (sub_nonpos.mpr hm) ht0
      linarith [hmax m]

variable (hpos : ∀ v : Space, v ≠ 0 → ∃ m, 0 < ⟪v, Z m⟫)
include hpos

/-- A supporting plane through `Z i`, `Z j` (possibly equal) can be rotated about the line
`Z i Z j` until it also passes through a third point `Z k ∉ {Z i, Z j}`. -/
theorem rotate_face {i j : ι} {u : Space} (hu : u ≠ 0) (hij : ⟪u, Z j⟫ = ⟪u, Z i⟫)
    (hmax : ∀ m, ⟪u, Z m⟫ ≤ ⟪u, Z i⟫) :
    ∃ (u' : Space) (k : ι), Z k ≠ Z i ∧ Z k ≠ Z j ∧ ⟪u', Z j⟫ = ⟪u', Z i⟫ ∧
      ⟪u', Z k⟫ = ⟪u', Z i⟫ ∧ 0 < ⟪u', Z i⟫ ∧ ∀ m, ⟪u', Z m⟫ ≤ ⟪u', Z i⟫ := by
  classical
  -- a direction orthogonal to `u` and to `Z j − Z i`
  set K := Submodule.span ℝ ({u, Z j - Z i} : Set Space) with hK
  have hKtop : K ≠ ⊤ := by
    intro htop
    have h2 : ({u, Z j - Z i} : Set Space).toFinset.card ≤ 2 := by
      rw [Set.toFinset_insert, Set.toFinset_singleton]
      exact (Finset.card_insert_le _ _).trans (by simp)
    have h1 : Module.finrank ℝ K ≤ 2 :=
      (finrank_span_le_card (R := ℝ) ({u, Z j - Z i} : Set Space)).trans h2
    rw [htop, finrank_top, finrank_euclideanSpace, Fintype.card_fin] at h1
    omega
  have hort : Kᗮ ≠ ⊥ := by rwa [Ne, Submodule.orthogonal_eq_bot_iff]
  obtain ⟨v, hv, hv0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hort
  have hvu : ⟪v, u⟫ = 0 :=
    Submodule.inner_left_of_mem_orthogonal (Submodule.subset_span (by simp)) hv
  have hvd : ⟪v, Z j - Z i⟫ = 0 :=
    Submodule.inner_left_of_mem_orthogonal (Submodule.subset_span (by simp)) hv
  have hvj : ⟪v, Z j⟫ = ⟪v, Z i⟫ := by rw [inner_sub_right] at hvd; linarith
  have finish : ∀ v' : Space, ⟪v', u⟫ = 0 → ⟪v', Z j⟫ = ⟪v', Z i⟫ →
      (∃ m, ⟪v', Z i⟫ < ⟪v', Z m⟫) → ∃ (u' : Space) (k : ι), Z k ≠ Z i ∧ Z k ≠ Z j ∧
        ⟪u', Z j⟫ = ⟪u', Z i⟫ ∧ ⟪u', Z k⟫ = ⟪u', Z i⟫ ∧ 0 < ⟪u', Z i⟫ ∧
          ∀ m, ⟪u', Z m⟫ ≤ ⟪u', Z i⟫ := by
    intro v' h1 h2 h3
    obtain ⟨u', k, hu', hki, hkj, e1, e2, hle⟩ := rotate_core hu hij hmax h1 h2 h3
    obtain ⟨m, hm⟩ := hpos u' hu'
    exact ⟨u', k, hki, hkj, e1, e2, lt_of_lt_of_le hm (hle m), hle⟩
  by_cases hr : ∃ m, ⟪v, Z i⟫ < ⟪v, Z m⟫
  · exact finish v hvu hvj hr
  · apply finish (-v) (by rw [inner_neg_left, hvu, neg_zero])
      (by rw [inner_neg_left, inner_neg_left, hvj])
    by_contra hr'
    push Not at hr hr'
    obtain ⟨m1, hm1⟩ := hpos v hv0
    obtain ⟨m2, hm2⟩ := hpos (-v) (neg_ne_zero.mpr hv0)
    have a1 := hr m1
    have a2 := hr' m2
    have b1 := hr m2
    have b2 := hr' m1
    rw [inner_neg_left, inner_neg_left] at a2 b2
    rw [inner_neg_left] at hm2
    linarith

/-- From a supporting plane through `Z i`, `Z j` and a point `Z i + β(Z j − Z i)`, a distinct
weakly exposed triple whose spherical triangle contains its radial projection. -/
theorem cover_from_segment {i j : ι} {u : Space} (hu : u ≠ 0) (hij : ⟪u, Z j⟫ = ⟪u, Z i⟫)
    (hmax : ∀ m, ⟪u, Z m⟫ ≤ ⟪u, Z i⟫) {β : ℝ} (hβ0 : 0 ≤ β) (hβ1 : β ≤ 1) :
    ∃ k₁ k₂ k₃ : ι, weakExposedTriple Z k₁ k₂ k₃ ∧ ∃ a b : ℝ, 0 ≤ a ∧ 0 ≤ b ∧ a + b ≤ 1 ∧
      Bary Z (k₁, k₂, k₃) a b = Z i + β • (Z j - Z i) := by
  by_cases hZ : Z j = Z i
  · obtain ⟨u₁, k₁, hk₁, -, -, e₁, h₁, hle₁⟩ := rotate_face hpos hu hij hmax
    have hu₁ : u₁ ≠ 0 := by rintro rfl; simp at h₁
    obtain ⟨u₂, k₂, hk₂i, hk₂1, e₂, e₂', h₂, hle₂⟩ := rotate_face hpos hu₁ e₁ hle₁
    refine ⟨i, k₁, k₂, ⟨fun h => hk₁ (by rw [h]), fun h => hk₂1 (by rw [h]),
      fun h => hk₂i (by rw [h]), u₂, e₂, e₂', h₂, hle₂⟩, 0, 0, le_rfl, le_rfl, by norm_num, ?_⟩
    simp [Bary, bary, hZ]
  · obtain ⟨u', k, hki, hkj, e1, e2, h0, hle⟩ := rotate_face hpos hu hij hmax
    refine ⟨i, j, k, ⟨fun h => hZ (by rw [h]), fun h => hkj (by rw [h]),
      fun h => hki (by rw [h]), u', e1, e2, h0, hle⟩, β, 0, hβ0, le_rfl, by linarith, ?_⟩
    simp [Bary, bary]

/-- **Covering by distinct weakly exposed triples.** -/
theorem hull_cover_distinct_R {R : ℝ} (hZ : ∀ i, ‖Z i‖ ≤ R) {p : Space} (hp : ‖p‖ = 1) :
    ∃ k₁ k₂ k₃ : ι, weakExposedTriple Z k₁ k₂ k₃ ∧ p ∈ region Z (k₁, k₂, k₃) := by
  obtain ⟨t, ⟨u, h1, h2, h0, hmax⟩, a, b, ha, hb, hab, hpB⟩ := hull_cover_R hZ hpos hp
  have hu : u ≠ 0 := by rintro rfl; simp at h0
  -- reduce to a segment `Z i + β (Z j − Z i)` on the face
  have key : ∃ i j : ι, ∃ β : ℝ, ⟪u, Z j⟫ = ⟪u, Z i⟫ ∧ (∀ m, ⟪u, Z m⟫ ≤ ⟪u, Z i⟫) ∧
      0 ≤ β ∧ β ≤ 1 ∧ Bary Z t a b = Z i + β • (Z j - Z i) ∨
      weakExposedTriple Z t.1 t.2.1 t.2.2 := by
    by_cases d12 : Z t.2.1 = Z t.1
    · refine ⟨t.1, t.2.2, b, Or.inl ⟨h2, hmax, hb, by linarith, ?_⟩⟩
      simp [Bary, bary, d12]
    by_cases d13 : Z t.2.2 = Z t.1
    · refine ⟨t.1, t.2.1, a, Or.inl ⟨h1, hmax, ha, by linarith, ?_⟩⟩
      simp [Bary, bary, d13]
    by_cases d23 : Z t.2.2 = Z t.2.1
    · refine ⟨t.1, t.2.1, a + b, Or.inl ⟨h1, hmax, by linarith, hab, ?_⟩⟩
      simp only [Bary, bary, d23, add_smul]; abel
    · exact ⟨t.1, t.1, 0, Or.inr ⟨fun h => d12 (by rw [h]), fun h => d23 (by rw [h]),
        fun h => d13 (by rw [h]), u, h1, h2, h0, hmax⟩⟩
  obtain ⟨i, j, β, hcase | hweak⟩ := key
  · obtain ⟨hij, hmx, hβ0, hβ1, hB⟩ := hcase
    obtain ⟨k₁, k₂, k₃, hw, a', b', ha', hb', hab', hB'⟩ :=
      cover_from_segment hpos hu hij hmx hβ0 hβ1
    refine ⟨k₁, k₂, k₃, hw, a', b', ha', hb', hab', ?_⟩
    rw [hB', ← hB]; exact hpB
  · exact ⟨t.1, t.2.1, t.2.2, hweak, a, b, ha, hb, hab, hpB⟩


end Distinct

/-! ## `lem:dist` on the distinct weakly exposed triangles -/

section Weak

variable {ι : Type*} [Fintype ι] {Z : ι → Space}


omit [Fintype ι] in
theorem weakExposed_of_triple {t : ι × ι × ι} (h : weakExposedTriple Z t.1 t.2.1 t.2.2) :
    WeakExposed Z t := by
  obtain ⟨-, -, -, u, h1, h2, h0, hle⟩ := h
  exact ⟨u, h1, h2, h0, hle⟩


end Weak


/-! ## Localized versions for Lemma R_F -/

section LocalV

variable {ι : Type*} [Fintype ι] {V : ι → Space} {Tri : Finset (ι × ι × ι)} {s : ℝ}
variable (hV : ∀ i, ‖V i‖ = 1)
include hV


end LocalV


end RouteAGL
end ErrorControl
end Smale7
