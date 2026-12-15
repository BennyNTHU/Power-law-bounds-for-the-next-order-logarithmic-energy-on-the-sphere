import Mathlib
import LowerBound.S3Hess
import LowerBound.S3Null
import LowerBound.S3Sph
import LowerBound.S3Fan
import LowerBound.S3Lift
import LowerBound.S3Cnt
import LowerBound.S3Dev
import LowerBound.S3Main

/-!
# S3Egregium: Theorem 4.4 of L-Eg in the spherical-angle form (node N10)

Tree L3-lean, wave 3, node N10 (`tasks/E-in/S3-lean-blueprint.md` §2 N10 and §3 S-B, S-D; paper
`tasks/E-in/L-Eg.md` §4.4 with the fixes of `tasks/E-in/L-Eg-review.md`; notes
`tasks/E-in/W3-egregium-lean.md`). No H1 except in the last two theorems (which only plug this node
into `S3Main`). Namespace `SphericalLogEnergy.Strain.Egregium`.

Route (lattice units, cut-off radius `r = R/(10ρ₀)`, `ψ = (1 − |ξ|²/r²)₊³`):
* N6 (`Lift.liftDichotomy_holds`) gives either the case-(A′) term or a map `E` with the star property
  on the lattice disk of radius `R/(8ρ₀)`; N7 (`Dev.devInjective_holds`) makes `E` injective on
  `R/(8ρ₀) − 1 ≥ r + 2`. `CapData` bundles this (plus `ρ₀ ≤ 1/100`, `ρ₀²r ≤ 1/100`).
* Exact identity (spherical form of (4.1)): `Σ_τ Σ_{ξ∈τ} ψ_ξ (A_τ(ξ) − π/3) = 0` (`total_zero`):
  `vertex_sum` (N3 `Σ_{t∋v} A_t(v) = 2π`, star property, `deg = 6`) and `regroup` (stars ↔ triangles).
* Split `A − π/3 = (A − α) + L(ε̃) + (α − π/3 − L(ε̃))` with clamped strains `ε̃` (`epsL`):
  `(A − α)` ≥ `(3/50)ρ₀²` on good triangles (N2), excess `≥ 0` and `|A − α| ≤ π` on bad ones
  (`lhs_tri`); the remainder by N9 (`null_quad`, `Cs = 4`; `null_bad`) (`tri_bounds`); the linear part
  by Lemma 4.2 (`rhombus_identity`, `H_le`), Cauchy–Schwarz and `card_edges_le` (`linear_part`).
* Counting: `Σ_τ Σ_j ψ = 6 Σ_ξ ψ ≥ 6·0.42·(3/4)(r − 1)²` (`sum_psi_tri`, `sum_psiL_ge`, hexagon),
  `Σ_e ε̃_e² ≤ 3X` (`sum_epsL_sq_le`), `X ≤ 6 S̃(𝒯(y,R))` (`sum_mt_le`, fibres in a lattice star).
* `S3Consts` (`final_arith`, `CapData.main`): `X ≥ 1.155·10⁻⁶(ρ₀²r³)²` or `X ≥ 6·10⁻⁶ρ₀²r³`.

Main results.
* **`egregium_holds : EgregiumStatement (1/15) (1/10^13) (1/10^9)`** (no hypothesis), and
  `egregium_of` (the same from `LiftDichotomyStatement (1/15) (1/8)` and `DevInjectiveStatement`).
* K1 (`tasks/E-in/K1-lean.md`): **`egregium_holds_wide : EgregiumStatement (1/15) (3.3·10⁻¹⁴) (4.54·10⁻⁹)`**
  (cut-off `r = (999/1000)·R/(8ρ₀)`, the widest that N6's `κ = 1/8` allows; `final_arith_wide` re-balanced so
  that both branches give the same optimal cap scale), via `CapData.ineqs` / `CapData.main_wide`.
* **`dN_lower_L3_explicit`** (H1 only): `∀ N ≥ 1.36·10¹⁴, D_N ≥ 1.28·10⁻¹⁶·N^{1/3} − 124` (`λ = 57`);
  `dN_lower_L3_explicit_smallN`: `∀ N ≥ 1.23·10¹², D_N ≥ 7.5·10⁻¹⁸·N^{1/3} − 124` (`λ = 26`).
* `dN_lower_L3_final`, `dN_lower_L3_final_exists`: the eventual forms, `c = cL3 57 (3.3·10⁻¹⁴) (4.54·10⁻⁹)`.

Standard axioms only.
-/

noncomputable section

open Finset Real
open scoped RealInnerProductSpace EuclideanGeometry

namespace SphericalLogEnergy.Strain.Egregium

open SphericalLogEnergy.Strain
open SphericalLogEnergy.Strain.Lattice
open Smale7.ErrorControl.RouteAGL (triAt MemT region)

/-! ## Lattice bookkeeping (decidable offset facts) -/

lemma dir_eq_latDir : dir = latDir := rfl

/-- The two other vertices of the `k`-th star triangle, seen from the centre. -/
lemma star_opp (k : Fin 6) :
    (sOff k + off (sCol k) (jOf k + 1) = dir k ∧ sOff k + off (sCol k) (jOf k + 2) = dir (k + 1)) ∨
    (sOff k + off (sCol k) (jOf k + 1) = dir (k + 1) ∧ sOff k + off (sCol k) (jOf k + 2) = dir k) := by
  fin_cases k <;> decide

lemma kOf_jOf (k : Fin 6) : kOf (sCol k) (jOf k) = k := by fin_cases k <;> decide

lemma jOf_kOf (c : Fin 2) (j : Fin 3) : jOf (kOf c j) = j := by
  fin_cases c <;> fin_cases j <;> decide

lemma starTri_triV (τ : LTri) (j : Fin 3) : starTri (triV τ j) (kOf τ.2 j) = τ := by
  obtain ⟨h1, h2⟩ := kOf_spec τ.2 j
  obtain ⟨ξ, c⟩ := τ
  simp only [starTri, triV, h1, h2]
  ext <;> simp

lemma triV_starTri_jOf (ξ : Pt) (k : Fin 6) : triV (starTri ξ k) (jOf k) = ξ := by
  rw [triV_starTri, jOf_spec, add_zero]

/-- The endpoints of edge `j` of a triangle are its other two vertices. -/
lemma edge_ends_off (c : Fin 2) (j : Fin 3) :
    (eoff c j + eu j = off c (j + 1) ∧ eoff c j + ew j = off c (j + 2)) ∨
    (eoff c j + eu j = off c (j + 2) ∧ eoff c j + ew j = off c (j + 1)) := by
  fin_cases c <;> fin_cases j <;> decide

lemma edge_ends (τ : LTri) (j : Fin 3) :
    (edgeU (triE τ j) = triV τ (j + 1) ∧ edgeW (triE τ j) = triV τ (j + 2)) ∨
    (edgeU (triE τ j) = triV τ (j + 2) ∧ edgeW (triE τ j) = triV τ (j + 1)) := by
  have hU : edgeU (triE τ j) = τ.1 + (eoff τ.2 j + eu j) := by simp [edgeU, triE, add_assoc]
  have hW : edgeW (triE τ j) = τ.1 + (eoff τ.2 j + ew j) := by simp [edgeW, triE, add_assoc]
  rw [hU, hW]
  simp only [triV]
  rcases edge_ends_off τ.2 j with ⟨a, b⟩ | ⟨a, b⟩
  · left; rw [a, b]; exact ⟨rfl, rfl⟩
  · right; rw [a, b]; exact ⟨rfl, rfl⟩

/-- The up-triangle of an edge has its vertices among the rhombus vertices. -/
lemma triOf0_off (k j : Fin 3) : ∃ i, -eoff 0 k + off 0 j = rOff k i := by
  fin_cases k <;> fin_cases j <;> decide

lemma triV_triOf0 (e : LEdge) (j : Fin 3) : ∃ i, triV (triOf e 0) j = rhV e i := by
  obtain ⟨i, hi⟩ := triOf0_off e.2 j
  refine ⟨i, ?_⟩
  rw [rhV_eq, ← hi]
  simp only [triV, triOf, sub_eq_add_neg, add_assoc]

/-- Integer norm form. -/
def nf (ξ : Pt) : ℤ := ξ.1 ^ 2 + ξ.1 * ξ.2 + ξ.2 ^ 2

lemma normSq_latC_nf (ξ : Pt) : ‖latC ξ‖ ^ 2 = (nf ξ : ℝ) := by
  rw [normSq_latC, nf]; push_cast; ring

lemma norm_latC_le_of_nf {ξ : Pt} {m : ℤ} (h : nf ξ ≤ m ^ 2) (hm : 0 ≤ m) :
    ‖latC ξ‖ ≤ m := by
  have h1 : ‖latC ξ‖ ^ 2 ≤ (m : ℝ) ^ 2 := by
    rw [normSq_latC_nf]; exact_mod_cast h
  exact abs_le_of_sq_le_sq' h1 (by exact_mod_cast hm) |>.2

lemma rOff_diam (k : Fin 3) (i i' : Fin 4) : nf (rOff k i - rOff k i') ≤ 2 ^ 2 := by
  fin_cases k <;> fin_cases i <;> fin_cases i' <;> decide

/-- Rhombus vertices are within lattice distance `2` of each other. -/
lemma norm_rhV_sub_le (e : LEdge) (i i' : Fin 4) : ‖latC (rhV e i - rhV e i')‖ ≤ 2 := by
  have : rhV e i - rhV e i' = rOff e.2 i - rOff e.2 i' := by rw [rhV_eq, rhV_eq]; abel
  rw [this]
  exact_mod_cast norm_latC_le_of_nf (rOff_diam e.2 i i') (by norm_num)

lemma dir_ne_zero (k : Fin 6) : dir k ≠ 0 := by fin_cases k <;> decide


lemma dir_pair_inj {k k' : Fin 6} (h1 : dir k = dir k' ∨ dir k = dir (k' + 1))
    (h2 : dir (k + 1) = dir k' ∨ dir (k + 1) = dir (k' + 1)) : k = k' := by
  revert h1 h2; revert k k'; decide

lemma exists_rOff_zero (k : Fin 3) : ∃ i, rOff k i = 0 := by fin_cases k <;> decide

lemma off_inj (c : Fin 2) {i j : Fin 3} (h : off c i = off c j) : i = j := by
  revert h; revert i j; fin_cases c <;> decide

lemma triV_inj (τ : LTri) {i j : Fin 3} (h : triV τ i = triV τ j) : i = j :=
  off_inj τ.2 (by simpa [triV] using h)

lemma norm_triV_le (τ : LTri) (i j : Fin 3) :
    ‖latC (triV τ i)‖ ≤ ‖latC (triV τ j)‖ + 1 := by
  have h := norm_latC_triV_sub_le τ i j
  rw [latC_sub] at h
  have := norm_sub_norm_le (latC (triV τ i)) (latC (triV τ j))
  linarith

lemma norm_rhV_le (e : LEdge) (i i' : Fin 4) :
    ‖latC (rhV e i)‖ ≤ ‖latC (rhV e i')‖ + 2 := by
  have h := norm_rhV_sub_le e i i'
  rw [latC_sub] at h
  have := norm_sub_norm_le (latC (rhV e i)) (latC (rhV e i'))
  linarith

/-! ## Finite lattice disks and the domain sets -/

lemma coord_bound {ξ : Pt} {B : ℝ} (h : ‖latC ξ‖ < B) :
    |(ξ.1 : ℝ)| < 2 * B ∧ |(ξ.2 : ℝ)| < 2 * B := by
  have hB : 0 < B := lt_of_le_of_lt (norm_nonneg _) h
  have h2 : ‖latC ξ‖ ^ 2 < B ^ 2 := by
    have := norm_nonneg (latC ξ); nlinarith
  rw [normSq_latC] at h2
  constructor
  · apply abs_lt_of_sq_lt_sq _ (by linarith)
    nlinarith [sq_nonneg ((ξ.1 : ℝ) + 2 * ξ.2)]
  · apply abs_lt_of_sq_lt_sq _ (by linarith)
    nlinarith [sq_nonneg (2 * (ξ.1 : ℝ) + ξ.2)]

/-- Lattice points in the open disk of radius `B` (lattice units). -/
def ballF (B : ℝ) : Finset Pt :=
  ((Icc (-⌈2 * B⌉) ⌈2 * B⌉) ×ˢ (Icc (-⌈2 * B⌉) ⌈2 * B⌉)).filter fun ξ => ‖latC ξ‖ < B

lemma int_mem_Icc_of_abs {a : ℤ} {B : ℝ} (h : |(a : ℝ)| < 2 * B) :
    a ∈ Icc (-⌈2 * B⌉) ⌈2 * B⌉ := by
  rw [abs_lt] at h
  have hc := Int.le_ceil (2 * B)
  rw [Finset.mem_Icc]
  constructor
  · have : ((-⌈2 * B⌉ : ℤ) : ℝ) < a := by push_cast; linarith
    exact_mod_cast this.le
  · have : (a : ℝ) < ⌈2 * B⌉ := by linarith
    exact_mod_cast this.le

lemma mem_ballF {B : ℝ} {ξ : Pt} : ξ ∈ ballF B ↔ ‖latC ξ‖ < B := by
  unfold ballF
  rw [Finset.mem_filter, Finset.mem_product]
  constructor
  · exact fun h => h.2
  · intro h
    obtain ⟨h1, h2⟩ := coord_bound h
    exact ⟨⟨int_mem_Icc_of_abs h1, int_mem_Icc_of_abs h2⟩, h⟩

/-- Lattice triangles with all vertices in the disk of radius `B`. -/
def triDom (B : ℝ) : Finset LTri :=
  ((ballF B ×ˢ (univ : Finset (Fin 6))).image fun p => starTri p.1 p.2).filter
    fun τ => ∀ j, ‖latC (triV τ j)‖ < B

lemma mem_triDom {B : ℝ} {τ : LTri} : τ ∈ triDom B ↔ ∀ j, ‖latC (triV τ j)‖ < B := by
  unfold triDom
  rw [Finset.mem_filter]
  refine ⟨fun h => h.2, fun h => ⟨?_, h⟩⟩
  rw [Finset.mem_image]
  exact ⟨(triV τ 0, kOf τ.2 0), Finset.mem_product.2 ⟨mem_ballF.2 (h 0), Finset.mem_univ _⟩,
    starTri_triV τ 0⟩

/-- Lattice edges with all rhombus vertices in the disk of radius `B`. -/
def edgeDom (B : ℝ) : Finset LEdge :=
  (ballF B ×ˢ (univ : Finset (Fin 3))).filter fun e => ∀ i, ‖latC (rhV e i)‖ < B

lemma mem_edgeDom {B : ℝ} {e : LEdge} : e ∈ edgeDom B ↔ ∀ i, ‖latC (rhV e i)‖ < B := by
  unfold edgeDom
  rw [Finset.mem_filter, Finset.mem_product]
  refine ⟨fun h => h.2, fun h => ⟨⟨?_, Finset.mem_univ _⟩, h⟩⟩
  obtain ⟨i, hi⟩ := exists_rOff_zero e.2
  have := h i
  rw [rhV_eq, hi, add_zero] at this
  exact mem_ballF.2 this

/-- **Regrouping** of vertex-weighted triangle sums by vertex stars: if `F τ j` vanishes unless
vertex `j` of `τ` lies in the disk of radius `r`, then the sum over triangles in the disk of radius
`B ≥ r + 1` equals the sum over the stars of the points of the `r`-disk. -/
theorem regroup {r B : ℝ} (hrB : r + 1 ≤ B) (F : LTri → Fin 3 → ℝ)
    (hF : ∀ τ j, ¬ ‖latC (triV τ j)‖ < r → F τ j = 0) :
    ∑ τ ∈ triDom B, ∑ j, F τ j = ∑ ξ ∈ ballF r, ∑ k, F (starTri ξ k) (jOf k) := by
  classical
  rw [← Finset.sum_product', ← Finset.sum_product']
  set S := (triDom B ×ˢ (univ : Finset (Fin 3))).filter fun p => ‖latC (triV p.1 p.2)‖ < r
  have h1 : ∑ p ∈ triDom B ×ˢ (univ : Finset (Fin 3)), F p.1 p.2 = ∑ p ∈ S, F p.1 p.2 := by
    symm
    apply Finset.sum_subset (Finset.filter_subset _ _)
    intro p hp hpS
    apply hF
    intro hlt
    exact hpS (Finset.mem_filter.2 ⟨hp, hlt⟩)
  rw [h1]
  apply Finset.sum_nbij' (fun p => (triV p.1 p.2, kOf p.1.2 p.2)) (fun q => (starTri q.1 q.2, jOf q.2))
  · intro p hp
    have hp' := Finset.mem_filter.1 (Finset.mem_coe.1 hp)
    exact Finset.mem_coe.2 (Finset.mem_product.2 ⟨mem_ballF.2 hp'.2, Finset.mem_univ _⟩)
  · intro q hq
    have hq' := mem_ballF.1 (Finset.mem_product.1 (Finset.mem_coe.1 hq)).1
    refine Finset.mem_coe.2 (Finset.mem_filter.2 ⟨Finset.mem_product.2 ⟨mem_triDom.2 fun j => ?_,
      Finset.mem_univ _⟩, ?_⟩)
    · have := norm_triV_le (starTri q.1 q.2) j (jOf q.2)
      rw [triV_starTri_jOf] at this
      linarith
    · simp only [triV_starTri_jOf]; exact hq'
  · intro p _
    simp only [starTri_triV, jOf_kOf]
  · intro q _
    have h := triV_starTri_jOf q.1 q.2
    simp only [starTri] at h ⊢
    rw [h, kOf_jOf]
  · intro p _
    simp only [starTri_triV, jOf_kOf]

/-! ## Triangles of `T` with a given vertex set -/

section Transfer

variable {N : ℕ} {Z : Fin N → Space}

lemma sphAngle_comm (u x w : Space) : sphAngle u x w = sphAngle w x u := by
  unfold sphAngle; exact InnerProductGeometry.angle_comm _ _

lemma sideStrain_comm (ρ : ℝ) (p q : Space) : sideStrain ρ p q = sideStrain ρ q p := by
  unfold sideStrain; rw [norm_sub_rev]

lemma strainSq_swap13 (ρ : ℝ) (u v w : Space) : strainSq ρ w v u = strainSq ρ u v w := by
  unfold strainSq; rw [sideStrain_comm ρ w u]; ring

lemma pair_cases {v p q a b : Fin N} (h : ({v, a, b} : Finset (Fin N)) = {v, p, q}) (hav : a ≠ v)
    (hbv : b ≠ v) (hab : a ≠ b) : (a = p ∧ b = q) ∨ (a = q ∧ b = p) := by
  have ha : a ∈ ({v, p, q} : Finset (Fin N)) := h ▸ (by simp)
  have hb : b ∈ ({v, p, q} : Finset (Fin N)) := h ▸ (by simp)
  have hp : p ∈ ({v, a, b} : Finset (Fin N)) := h.symm ▸ (by simp)
  have hq : q ∈ ({v, a, b} : Finset (Fin N)) := h.symm ▸ (by simp)
  simp only [Finset.mem_insert, Finset.mem_singleton] at ha hb hp hq
  rcases ha with ha | ha | ha
  · exact absurd ha hav
  · rcases hb with hb | hb | hb
    · exact absurd hb hbv
    · exact absurd (ha.trans hb.symm) hab
    · exact Or.inl ⟨ha, hb⟩
  · rcases hb with hb | hb | hb
    · exact absurd hb hbv
    · exact Or.inr ⟨ha, hb⟩
    · exact absurd (ha.trans hb.symm) hab

/-- A triangle of `T` with vertex set `{v, p, q}`: its angles at `v` and its strain, in terms of
`p, q`. -/
theorem transfer {t : Fin N × Fin N × Fin N} (ht : t ∈ T Z) {v p q : Fin N}
    (h : triVerts t = {v, p, q}) :
    MemT v t ∧ sphAngleAt Z t v = sphAngle (Z p) (Z v) (Z q) ∧
      chordAngleAt Z t v = ∠ (Z p) (Z v) (Z q) ∧
      triSq Z t = strainSq (rho0 N) (Z p) (Z v) (Z q) := by
  have hv : MemT v t := Fan.memT_iff.2 (by rw [h]; simp)
  obtain ⟨ha, hb, hab, hs⟩ := Fan.opp_spec (Z := Z) ht hv
  have hsq := strainSq_at_eq_triSq ht hv
  refine ⟨hv, ?_⟩
  unfold sphAngleAt chordAngleAt
  rcases pair_cases (hs.symm.trans h) ha hb hab with ⟨e1, e2⟩ | ⟨e1, e2⟩
  · rw [e1, e2] at hsq ⊢; exact ⟨rfl, rfl, hsq.symm⟩
  · rw [e1, e2] at hsq ⊢
    refine ⟨sphAngle_comm _ _ _, EuclideanGeometry.angle_comm _ _ _, ?_⟩
    rw [← hsq, strainSq_swap13]

lemma vertex_mem_region' (hZ : HullConfig Z) (t : Fin N × Fin N × Fin N) : Z t.1 ∈ region Z t := by
  refine ⟨0, 0, le_rfl, le_rfl, by norm_num, ?_⟩
  have e : Smale7.ErrorControl.RouteAGL.Bary Z t 0 0 = Z t.1 := by
    simp [Smale7.ErrorControl.RouteAGL.Bary, Smale7.ErrorControl.RouteAGL.bary]
  rw [e, hZ.2.1, inv_one, one_smul]

end Transfer

/-! ## The lattice picture of a cap: angles and strains of the image triangles -/

section Geo

variable {N : ℕ} (Z : Fin N → Space) (E : Pt → Fin N)

/-- Position on the sphere of vertex `j` of the lattice triangle `τ`. -/
def pt (τ : LTri) (j : Fin 3) : Space := Z (E (triV τ j))

/-- Spherical angle at vertex `j` of the image of `τ`. -/
def Asph (τ : LTri) (j : Fin 3) : ℝ := sphAngle (pt Z E τ (j + 1)) (pt Z E τ j) (pt Z E τ (j + 2))

/-- Chord angle at vertex `j` of the image of `τ`. -/
def Ach (τ : LTri) (j : Fin 3) : ℝ := ∠ (pt Z E τ (j + 1)) (pt Z E τ j) (pt Z E τ (j + 2))

/-- `|ε|²` of the image of `τ`. -/
def sq (τ : LTri) : ℝ := strainSq (rho0 N) (pt Z E τ 0) (pt Z E τ 1) (pt Z E τ 2)

/-- Truncated strain `min(|ε|², η₁²)` of the image of `τ`. -/
def mt (τ : LTri) : ℝ := min (sq Z E τ) (etaS ^ 2)

/-- Clamp to `[−η₁, η₁]`. -/
def clampS (x : ℝ) : ℝ := max (-etaS) (min x etaS)

/-- Clamped edge strain of the image of the lattice edge `e`. -/
def epsL (e : LEdge) : ℝ := clampS (sideStrain (rho0 N) (Z (E (edgeU e))) (Z (E (edgeW e))))

lemma clampS_abs (x : ℝ) : |clampS x| ≤ etaS := by
  unfold clampS; have := etaS_pos
  rw [abs_le]; constructor
  · exact le_max_left _ _
  · exact max_le (by linarith) (min_le_right _ _)

lemma clampS_of_abs {x : ℝ} (h : |x| ≤ etaS) : clampS x = x := by
  unfold clampS; rw [abs_le] at h
  rw [min_eq_left h.2, max_eq_right h.1]

lemma clampS_sq_le (x : ℝ) : clampS x ^ 2 ≤ min (x ^ 2) (etaS ^ 2) := by
  have h1 := clampS_abs x
  have he := etaS_pos
  refine le_min ?_ ?_
  · unfold clampS
    rcases le_total x etaS with h | h
    · rw [min_eq_left h]
      rcases le_total (-etaS) x with h' | h'
      · rw [max_eq_right h']
      · rw [max_eq_left h']; nlinarith
    · rw [min_eq_right h, max_eq_right (by linarith)]; nlinarith
  · have := sq_abs (clampS x)
    nlinarith [abs_nonneg (clampS x)]

lemma epsL_triE (τ : LTri) (j : Fin 3) :
    epsL Z E (triE τ j) = clampS (sideStrain (rho0 N) (pt Z E τ (j + 1)) (pt Z E τ (j + 2))) := by
  unfold epsL pt
  rcases edge_ends τ j with ⟨a, b⟩ | ⟨a, b⟩
  · rw [a, b]
  · rw [a, b, sideStrain_comm]


lemma Asph_sum (hu : ∀ i, ‖Z i‖ = 1) (τ : LTri) :
    π ≤ Asph Z E τ 0 + Asph Z E τ 1 + Asph Z E τ 2 := by
  have := sphAngle_sum_ge_pi (hu (E (triV τ 0))) (hu (E (triV τ 1))) (hu (E (triV τ 2)))
  have e : Asph Z E τ 1 = sphAngle (pt Z E τ 0) (pt Z E τ 1) (pt Z E τ 2) := sphAngle_comm _ _ _
  rw [e]; exact this


/-- On a good image triangle the clamped strains are the true ones, and the deviation of the
chord angles from the linearised ones is the sum of the quadratic remainders. -/
theorem good_identity (ψ : Pt → ℝ) {τ : LTri} (hg : sq Z E τ ≤ etaS ^ 2) :
    ∑ j, ψ (triV τ j) * (Ach Z E τ j - π / 3) - linSum ψ (epsL Z E) τ =
      ψ (triV τ 0) * quadRem (rho0 N) (pt Z E τ 1) (pt Z E τ 0) (pt Z E τ 2) +
      ψ (triV τ 1) * quadRem (rho0 N) (pt Z E τ 0) (pt Z E τ 1) (pt Z E τ 2) +
      ψ (triV τ 2) * quadRem (rho0 N) (pt Z E τ 0) (pt Z E τ 2) (pt Z E τ 1) := by
  set ρ := rho0 N
  set p0 := pt Z E τ 0
  set p1 := pt Z E τ 1
  set p2 := pt Z E τ 2
  have hsq : sideStrain ρ p0 p2 ^ 2 + sideStrain ρ p1 p0 ^ 2 + sideStrain ρ p1 p2 ^ 2 ≤ etaS ^ 2 := hg
  have k : ∀ x : ℝ, x ^ 2 ≤ etaS ^ 2 → |x| ≤ etaS := fun x hx => by
    have := sq_le_sq.1 hx; rwa [abs_of_pos etaS_pos] at this
  have c02 : clampS (sideStrain ρ p0 p2) = sideStrain ρ p0 p2 :=
    clampS_of_abs (k _ (by nlinarith [sq_nonneg (sideStrain ρ p1 p0), sq_nonneg (sideStrain ρ p1 p2)]))
  have c10 : clampS (sideStrain ρ p1 p0) = sideStrain ρ p1 p0 :=
    clampS_of_abs (k _ (by nlinarith [sq_nonneg (sideStrain ρ p0 p2), sq_nonneg (sideStrain ρ p1 p2)]))
  have c12 : clampS (sideStrain ρ p1 p2) = sideStrain ρ p1 p2 :=
    clampS_of_abs (k _ (by nlinarith [sq_nonneg (sideStrain ρ p1 p0), sq_nonneg (sideStrain ρ p0 p2)]))
  have e0 : epsL Z E (triE τ 0) = sideStrain ρ p1 p2 := by
    rw [epsL_triE]; exact c12
  have e1 : epsL Z E (triE τ 1) = sideStrain ρ p0 p2 := by
    rw [epsL_triE]; show clampS (sideStrain ρ p2 p0) = _; rw [sideStrain_comm]; exact c02
  have e2 : epsL Z E (triE τ 2) = sideStrain ρ p1 p0 := by
    rw [epsL_triE]; show clampS (sideStrain ρ p0 p1) = _; rw [sideStrain_comm]; exact c10
  have a0 : Ach Z E τ 0 = ∠ p1 p0 p2 := rfl
  have a1 : Ach Z E τ 1 = ∠ p0 p1 p2 := EuclideanGeometry.angle_comm _ _ _
  have a2 : Ach Z E τ 2 = ∠ p0 p2 p1 := rfl
  have h01 : (0 : Fin 3) + 1 = 1 := rfl
  have h02 : (0 : Fin 3) + 2 = 2 := rfl
  have h11 : (1 : Fin 3) + 1 = 2 := rfl
  have h12 : (1 : Fin 3) + 2 = 0 := rfl
  have h21 : (2 : Fin 3) + 1 = 0 := rfl
  have h22 : (2 : Fin 3) + 2 = 1 := rfl
  simp only [Fin.sum_univ_three, linSum, linAt, h01, h02, h11, h12, h21, h22, e0, e1, e2, a0, a1, a2]
  unfold quadRem linA
  rw [sideStrain_comm ρ p2 p0, sideStrain_comm ρ p2 p1, sideStrain_comm ρ p0 p1]
  ring

end Geo

/-! ## Per-triangle inequalities (pure real arithmetic) -/


/-- `|Σ_j ψ_j L_j| ≤ 0.24·o` for linearised angles of clamped strains. -/
theorem linSum_abs_le (ψ : Pt → ℝ) (ε : LEdge → ℝ) (hε : ∀ e, |ε e| ≤ etaS) (τ : LTri) {o : ℝ}
    (ho1 : |ψ (triV τ 1) - ψ (triV τ 0)| ≤ o) (ho2 : |ψ (triV τ 2) - ψ (triV τ 0)| ≤ o) :
    |linSum ψ ε τ| ≤ 6 / 25 * o := by
  have ho : 0 ≤ o := (abs_nonneg _).trans ho1
  have hs := Lattice.sqrt3_bounds
  have hs0 := Lattice.sqrt3_pos
  have hL : ∀ j, |linAt ε τ j| ≤ 3 / 25 := by
    intro j
    unfold linAt
    rw [abs_div, abs_of_pos hs0, div_le_iff₀ hs0]
    have a := hε (triE τ j); have b := hε (triE τ (j + 1)); have c := hε (triE τ (j + 2))
    unfold etaS at a b c
    rw [abs_le] at a b c ⊢
    constructor <;> nlinarith
  have hsum : linAt ε τ 0 + linAt ε τ 1 + linAt ε τ 2 = 0 := by
    unfold linAt
    have h01 : (0 : Fin 3) + 1 = 1 := rfl
    have h02 : (0 : Fin 3) + 2 = 2 := rfl
    have h11 : (1 : Fin 3) + 1 = 2 := rfl
    have h12 : (1 : Fin 3) + 2 = 0 := rfl
    have h21 : (2 : Fin 3) + 1 = 0 := rfl
    have h22 : (2 : Fin 3) + 2 = 1 := rfl
    rw [h01, h02, h11, h12, h21, h22]; ring
  have hid : linSum ψ ε τ = (ψ (triV τ 1) - ψ (triV τ 0)) * linAt ε τ 1 +
      (ψ (triV τ 2) - ψ (triV τ 0)) * linAt ε τ 2 := by
    unfold linSum; rw [Fin.sum_univ_three]
    have : linAt ε τ 0 = -(linAt ε τ 1 + linAt ε τ 2) := by linarith
    rw [this]; ring
  rw [hid]
  calc _ ≤ |(ψ (triV τ 1) - ψ (triV τ 0)) * linAt ε τ 1| +
        |(ψ (triV τ 2) - ψ (triV τ 0)) * linAt ε τ 2| := abs_add_le _ _
    _ ≤ o * (3 / 25) + o * (3 / 25) := by
        rw [abs_mul, abs_mul]
        exact add_le_add (mul_le_mul ho1 (hL 1) (abs_nonneg _) ho)
          (mul_le_mul ho2 (hL 2) (abs_nonneg _) ho)
    _ = 6 / 25 * o := by ring

/-! ## A defect-free cap in lattice form -/

/-- The data of case (B) of Lemma 4.1, on the lattice disk of radius `r + 2`. -/
structure CapData {N : ℕ} (Z : Fin N → Space) (E : Pt → Fin N) (y : Space) (R r : ℝ) : Prop where
  hZ : HullConfig Z
  hr : 100 ≤ r
  hρ : rho0 N ≤ 1 / 100
  hρr : rho0 N ^ 2 * r ≤ 1 / 100
  hinj : Set.InjOn E {ξ | ‖latC ξ‖ < r + 2}
  hstar : ∀ ξ : Pt, ‖latC ξ‖ < r + 2 → InnerProductGeometry.angle (Z (E ξ)) y < R ∧ LatStar Z E ξ
  hfree : CapDefectFree Z y R

section CapSec

variable {N : ℕ} {Z : Fin N → Space} {E : Pt → Fin N} {y : Space} {R r : ℝ}

lemma CapData.pt_ne (D : CapData Z E y R r) {τ : LTri} (hτ : τ ∈ triDom (r + 2)) {i j : Fin 3}
    (hij : i ≠ j) : pt Z E τ i ≠ pt Z E τ j := by
  intro h
  have hm := mem_triDom.1 hτ
  have := D.hinj (hm i) (hm j) (D.hZ.2.2.1 h)
  exact hij (triV_inj τ this)

/-- The image of a lattice triangle of the domain is a triangle of `𝒯(y, R)`. -/
theorem CapData.image_tri (D : CapData Z E y R r) {τ : LTri} (hτ : τ ∈ triDom (r + 2)) :
    ∃ t ∈ capTris Z y R, triVerts t = {E (triV τ 0), E (triV τ 1), E (triV τ 2)} := by
  classical
  have hmem := mem_triDom.1 hτ
  set ξ := triV τ 0 with hξ
  set k := kOf τ.2 0
  have hτk : starTri ξ k = τ := starTri_triV τ 0
  have hj : jOf k = 0 := jOf_kOf _ _
  have hP : ∀ j, triV τ j = ξ + (sOff k + off (sCol k) j) := fun j => by
    conv_lhs => rw [← hτk]
    rw [triV_starTri]
  have hset : ({E ξ, E (ξ + latDir k), E (ξ + latDir (k + 1))} : Finset (Fin N)) =
      {E ξ, E (triV τ 1), E (triV τ 2)} := by
    rw [← dir_eq_latDir, hP 1, hP 2]
    rcases star_opp k with ⟨a, b⟩ | ⟨a, b⟩ <;> rw [hj] at a b
    · have a' : sOff k + off (sCol k) 1 = dir k := a
      have b' : sOff k + off (sCol k) 2 = dir (k + 1) := b
      rw [a', b']
    · have a' : sOff k + off (sCol k) 1 = dir (k + 1) := a
      have b' : sOff k + off (sCol k) 2 = dir k := b
      rw [a', b', Finset.pair_comm]
  have hL := (D.hstar ξ (hmem 0)).2
  unfold LatStar at hL
  have hin : ({E ξ, E (ξ + latDir k), E (ξ + latDir (k + 1))} : Finset (Fin N)) ∈
      (triAt Z (E ξ)).image triVerts := by
    rw [hL]; exact Finset.mem_image_of_mem _ (Finset.mem_univ k)
  obtain ⟨t, ht, htv⟩ := Finset.mem_image.1 hin
  have htT : t ∈ T Z := (Fan.mem_triAt_iff.1 ht).1
  refine ⟨t, ?_, htv.trans hset⟩
  refine Finset.mem_filter.2 ⟨htT, Z t.1, vertex_mem_region' D.hZ t, ?_⟩
  have h1 : t.1 ∈ triVerts t := by simp [triVerts]
  rw [htv, hset] at h1
  simp only [Finset.mem_insert, Finset.mem_singleton] at h1
  rcases h1 with h | h | h <;> rw [h]
  · exact (D.hstar _ (hmem 0)).1
  · exact (D.hstar _ (hmem 1)).1
  · exact (D.hstar _ (hmem 2)).1


lemma norm_add_dir_lt {ξ : Pt} {r : ℝ} (h : ‖latC ξ‖ < r) (k : Fin 6) :
    ‖latC (ξ + dir k)‖ < r + 1 := by
  rw [latC_add]
  have := norm_add_le (latC ξ) (latC (dir k))
  rw [norm_latC_dir] at this
  linarith

lemma Asph_star (ξ : Pt) (k : Fin 6) :
    Asph Z E (starTri ξ k) (jOf k) =
      sphAngle (Z (E (ξ + dir k))) (Z (E ξ)) (Z (E (ξ + dir (k + 1)))) := by
  unfold Asph pt
  rw [triV_starTri_jOf, triV_starTri, triV_starTri]
  rcases star_opp k with ⟨a, b⟩ | ⟨a, b⟩
  · rw [a, b]
  · rw [a, b, sphAngle_comm]

/-- **Vertex identity** (no vertex defect, N3, plus the star property): at a lattice point of the
`r`-disk, the six spherical angles of the image star sum to `2π`. -/
theorem CapData.vertex_sum (D : CapData Z E y R r) {ξ : Pt} (hξ : ‖latC ξ‖ < r) :
    ∑ k, Asph Z E (starTri ξ k) (jOf k) = 2 * π := by
  classical
  have hξ2 : ‖latC ξ‖ < r + 2 := by linarith
  have hn : ∀ k, ‖latC (ξ + dir k)‖ < r + 2 := fun k => by
    have := norm_add_dir_lt hξ k; linarith
  set S : Fin 6 → Finset (Fin N) := fun k => {E ξ, E (ξ + dir k), E (ξ + dir (k + 1))} with hS
  have hL := (D.hstar ξ hξ2).2
  unfold LatStar at hL
  rw [← dir_eq_latDir] at hL
  have hex : ∀ k, ∃ t ∈ triAt Z (E ξ), triVerts t = S k := fun k => by
    have : S k ∈ (triAt Z (E ξ)).image triVerts := by
      rw [hL]; exact Finset.mem_image_of_mem _ (Finset.mem_univ k)
    exact Finset.mem_image.1 this
  choose tk htk htkv using hex
  -- `S` is injective
  have hEeq : ∀ k (η : Pt), ‖latC η‖ < r + 2 → E (ξ + dir k) = E η → ξ + dir k = η :=
    fun k η hη h => D.hinj (hn k) hη h
  have hmemS : ∀ k k', E (ξ + dir k) ∈ S k' → dir k = dir k' ∨ dir k = dir (k' + 1) := by
    intro k k' h
    simp only [hS, Finset.mem_insert, Finset.mem_singleton] at h
    rcases h with h | h | h
    · exact absurd (add_eq_left.1 (hEeq k ξ hξ2 h)) (dir_ne_zero k)
    · exact Or.inl (add_left_cancel (hEeq k _ (hn k') h))
    · exact Or.inr (add_left_cancel (hEeq k _ (hn (k' + 1)) h))
  have hSinj : Function.Injective S := by
    intro k k' h
    apply dir_pair_inj
    · exact hmemS k k' (h ▸ (by simp [hS]))
    · exact hmemS (k + 1) k' (h ▸ (by simp [hS]))
  have htinj : Function.Injective tk := by
    intro k k' h
    apply hSinj
    rw [← htkv k, ← htkv k', h]
  -- the six image triangles are all the triangles at `E ξ`
  have hdeg : deg Z (E ξ) = 6 := D.hfree _ (D.hstar ξ hξ2).1
  have hcard : (triAt Z (E ξ)).card = 6 := by
    have := deg_eq_card_triAt D.hZ (E ξ)
    rw [hdeg] at this; exact_mod_cast this
  have himg : (Finset.univ : Finset (Fin 6)).image tk = triAt Z (E ξ) := by
    apply Finset.eq_of_subset_of_card_le
    · intro t ht
      obtain ⟨k, -, rfl⟩ := Finset.mem_image.1 ht
      exact htk k
    · rw [hcard, Finset.card_image_of_injective _ htinj]; simp
  have hsum := Fan.sum_sphAngle D.hZ (E ξ)
  rw [← himg, Finset.sum_image fun a _ b _ h => htinj h] at hsum
  rw [← hsum]
  refine Finset.sum_congr rfl fun k _ => ?_
  have htT : tk k ∈ T Z := (Fan.mem_triAt_iff.1 (htk k)).1
  rw [Asph_star, (transfer htT (htkv k)).2.1]

/-- **The exact identity** `Σ_τ Σ_{ξ∈τ} ψ_ξ (A_τ(ξ) − π/3) = 0` (spherical form of (4.1)). -/
theorem CapData.total_zero (D : CapData Z E y R r) (ψ : Pt → ℝ)
    (hψ : ∀ ξ, ¬ ‖latC ξ‖ < r → ψ ξ = 0) :
    ∑ τ ∈ triDom (r + 2), ∑ j, ψ (triV τ j) * (Asph Z E τ j - π / 3) = 0 := by
  rw [regroup (r := r) (by linarith) _ (fun τ j h => by rw [hψ _ h, zero_mul])]
  apply Finset.sum_eq_zero
  intro ξ hξ
  simp only [triV_starTri_jOf]
  rw [← Finset.mul_sum, Finset.sum_sub_distrib, D.vertex_sum (mem_ballF.1 hξ)]
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  ring

/-- `Σ_τ Σ_{ξ∈τ} ψ_ξ = 6 Σ_ξ ψ_ξ`. -/
theorem sum_psi_tri {r : ℝ} (ψ : Pt → ℝ) (hψ : ∀ ξ, ¬ ‖latC ξ‖ < r → ψ ξ = 0) :
    ∑ τ ∈ triDom (r + 2), ∑ j, ψ (triV τ j) = 6 * ∑ ξ ∈ ballF r, ψ ξ := by
  rw [regroup (r := r) (by linarith) _ (fun τ j h => hψ _ h)]
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun ξ _ => ?_
  simp only [triV_starTri_jOf, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  norm_num

/-- The cut-off of S3Hess on the unit lattice. -/
def psiL (r : ℝ) (ξ : Pt) : ℝ := psi r (lpos 1 ξ)

lemma psiL_eq_zero {r : ℝ} (hr : 0 < r) {ξ : Pt} (h : ¬ ‖latC ξ‖ < r) : psiL r ξ = 0 :=
  psi_eq_zero hr (by rw [lpos_one]; exact not_lt.1 h)

lemma psiL_osc {r : ℝ} (hr : 0 < r) (τ : LTri) (i j : Fin 3) :
    |psiL r (triV τ i) - psiL r (triV τ j)| ≤ 1.72 / r := by
  have := osc_tri_le (Ψ := psi r) zero_le_one (by positivity) (psi_lipschitz hr) τ i j
  rw [mul_one] at this; exact this

lemma sideStrain_sq_le_sq (τ : LTri) (j : Fin 3) :
    sideStrain (rho0 N) (pt Z E τ (j + 1)) (pt Z E τ (j + 2)) ^ 2 ≤ sq Z E τ := by
  unfold sq strainSq
  have a := sq_nonneg (sideStrain (rho0 N) (pt Z E τ 0) (pt Z E τ 2))
  have b := sq_nonneg (sideStrain (rho0 N) (pt Z E τ 1) (pt Z E τ 0))
  have c := sq_nonneg (sideStrain (rho0 N) (pt Z E τ 1) (pt Z E τ 2))
  fin_cases j
  · show sideStrain (rho0 N) (pt Z E τ 1) (pt Z E τ 2) ^ 2 ≤ _; linarith
  · show sideStrain (rho0 N) (pt Z E τ 2) (pt Z E τ 0) ^ 2 ≤ _
    rw [sideStrain_comm]; linarith
  · show sideStrain (rho0 N) (pt Z E τ 0) (pt Z E τ 1) ^ 2 ≤ _
    rw [sideStrain_comm]; linarith

lemma epsL_sq_le (τ : LTri) (j : Fin 3) : epsL Z E (triE τ j) ^ 2 ≤ mt Z E τ := by
  rw [epsL_triE]
  exact (clampS_sq_le _).trans (min_le_min_right _ (sideStrain_sq_le_sq τ j))

lemma mt_nonneg (τ : LTri) : 0 ≤ mt Z E τ :=
  le_min (strainSq_nonneg _ _ _ _) (sq_nonneg _)


lemma exists_of_mem_tri {N : ℕ} {E : Pt → Fin N} {τ : LTri} {v : Fin N}
    (h : v ∈ ({E (triV τ 0), E (triV τ 1), E (triV τ 2)} : Finset (Fin N))) :
    ∃ j, v = E (triV τ j) := by
  simp only [Finset.mem_insert, Finset.mem_singleton] at h
  rcases h with h | h | h
  · exact ⟨0, h⟩
  · exact ⟨1, h⟩
  · exact ⟨2, h⟩


/-- The linear part (Lemma 4.2 + Cauchy–Schwarz + edge count):
`|Σ_τ L_τ| ≤ (2/√3)(6/r²)·B` with `B = Σ_e |ε̃_e|`, `B² ≤ 11.7(r+2)²·Σ_e ε̃_e²`. -/
theorem linear_part {r : ℝ} (hr : 48 ≤ r) :
    |∑ τ ∈ triDom (r + 2), linSum (psiL r) (epsL Z E) τ| ≤
      2 / √3 * 1 ^ 2 * (6 / r ^ 2) * ∑ e ∈ edgeDom (r + 2), |epsL Z E e| ∧
    (∑ e ∈ edgeDom (r + 2), |epsL Z E e|) ^ 2 ≤
      11.7 * (r + 2) ^ 2 / 1 ^ 2 * ∑ e ∈ edgeDom (r + 2), epsL Z E e ^ 2 := by
  have hr0 : 0 < r := by linarith
  constructor
  · rw [rhombus_identity (psiL r) (epsL Z E) (triDom (r + 2)) (edgeDom (r + 2))
      (fun τ j h => mem_triDom.2 fun i => by
        have h' : ‖latC (triV τ j)‖ < r := by
          by_contra hc; exact h (psiL_eq_zero hr0 hc)
        have := norm_triV_le τ i j; linarith)
      (fun e i h => mem_edgeDom.2 fun i' => by
        have h' : ‖latC (rhV e i)‖ < r := by
          by_contra hc; exact h (psiL_eq_zero hr0 hc)
        have := norm_rhV_le e i' i; linarith)]
    rw [Finset.mul_sum]
    refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun e _ => ?_)
    rw [abs_mul, mul_comm]
    exact mul_le_mul_of_nonneg_right (H_le (psi_secondDiff hr0) 1 e) (abs_nonneg _)
  · have hcs := sq_sum_le_card_mul_sum_sq (s := edgeDom (r + 2)) (f := fun e => |epsL Z E e|)
    simp only [sq_abs] at hcs
    have hc := card_edges_le (ρ := 1) (r := r + 2) one_pos (by linarith) (edgeDom (r + 2))
      (fun e he => ⟨0, by rw [lpos_one]; exact (mem_edgeDom.1 he 0).le⟩)
    refine hcs.trans (mul_le_mul_of_nonneg_right hc ?_)
    exact Finset.sum_nonneg fun _ _ => sq_nonneg _

/-! ## `S3Consts`: the final arithmetic of Theorem 4.4 -/


theorem CapData.mt_sum_nonneg (D : CapData Z E y R r) : 0 ≤ ∑ τ ∈ triDom (r + 2), mt Z E τ :=
  Finset.sum_nonneg fun τ _ => mt_nonneg τ


end CapSec

/-! ## N10 discharged -/


end SphericalLogEnergy.Strain.Egregium
