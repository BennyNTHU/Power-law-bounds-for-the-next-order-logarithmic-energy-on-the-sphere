import Mathlib
import LowerBound.S3Egregium

/-!
# S3Egregium, sharp constants (K5)

Tighter bookkeeping in Theorem 4.4 (node N10; `tasks/E-in/K5-lean.md`). Same route as `S3Egregium`
(`CapData`, `total_zero`, `rhombus_identity`), four losses removed:

* **Injectivity of `τ ↦ E(τ)`** (`ltri_eq_of_verts`, `CapData.sum_mt_le_one`): a lattice triangle is
  determined by its vertex set, `E` is injective on the disk, so `X ≤ S̃(𝒯(y, R))` (was `X ≤ 6 S̃`).
* **Bad triangles in one piece** (`bad_lower`, `CapData.tri_bound2`): on a bad triangle the full
  `Σ_j ψ_j(A_j − π/3)` is `≥ −(2π/3)·o` (spherical angles `≥ 0`, excess `≥ 0`, reference vertex = the one with
  smallest `ψ`), instead of `−2πo` (U1) plus `−(4π/3)o` (U2). Bad-triangle weight
  `400(3cρ² + (2π/3 + 6/25)o)` (was `400(3cρ² + 2πo) + 1800o`).
* **Both triangles of an edge** (`sum_epsL_sq_le_half`): `2Σ_e ε̃_e² ≤ 3X` (was `Σ_e ε̃_e² ≤ 3X`).
* **Layered cut-off mass** (`layers_sum`, `sum_psiL_ge_sharp`): six nested lattice hexagons give
  `Σ_ξ ψ_ξ ≥ 0.6 r²` (was `0.42·(3/4)(r − 1)²`).

The angle gap `cA` of N2 is a parameter (`SphChordGoodStatement cA CA`). Standard axioms only.
-/

noncomputable section

open Finset Real
open scoped RealInnerProductSpace EuclideanGeometry

namespace SphericalLogEnergy.Strain.Egregium

open SphericalLogEnergy.Strain
open SphericalLogEnergy.Strain.Lattice
open Smale7.ErrorControl.RouteAGL (triAt MemT region)

/-! ## A lattice triangle is determined by its vertices -/

lemma sum_off (c : Fin 2) : ∑ j, off c j = if c = 0 then ((1 : ℤ), (1 : ℤ)) else (2, 2) := by
  fin_cases c <;> decide

/-- Two lattice triangles whose vertices of the first lie among those of the second are equal. -/
theorem ltri_eq_of_verts {τ τ' : LTri} (h : ∀ j, ∃ i, triV τ j = triV τ' i) : τ = τ' := by
  classical
  have hsub : univ.image (triV τ) ⊆ univ.image (triV τ') := by
    intro x hx
    obtain ⟨j, -, rfl⟩ := mem_image.1 hx
    obtain ⟨i, hi⟩ := h j
    exact mem_image.2 ⟨i, mem_univ _, hi.symm⟩
  have hc : ∀ σ : LTri, (univ.image (triV σ)).card = 3 := fun σ => by
    rw [card_image_of_injective _ (fun i j h => triV_inj σ h)]; simp
  have heq := eq_of_subset_of_card_le hsub (by rw [hc, hc])
  have hs : ∀ σ : LTri, ∑ x ∈ univ.image (triV σ), x = 3 • σ.1 + ∑ j, off σ.2 j := fun σ => by
    rw [sum_image (fun i _ j _ h => triV_inj σ h)]
    simp only [triV, sum_add_distrib, sum_const, card_univ, Fintype.card_fin]
  have hsum := congrArg (fun S => ∑ x ∈ S, x) heq
  simp only [hs] at hsum
  obtain ⟨⟨a, b⟩, c⟩ := τ
  obtain ⟨⟨a', b'⟩, c'⟩ := τ'
  rw [sum_off, sum_off] at hsum
  fin_cases c <;> fin_cases c' <;> simp [Prod.ext_iff] at hsum ⊢ <;> omega

section CapSharp

variable {N : ℕ} {Z : Fin N → Space} {E : Pt → Fin N} {y : Space} {R r : ℝ}

/-- **The image triangles are distinct**: `X = Σ_τ min(|ε_τ|², η₁²) ≤ S̃(𝒯(y, R))`. -/
theorem CapData.sum_mt_le_one (D : CapData Z E y R r) :
    ∑ τ ∈ triDom (r + 2), mt Z E τ ≤ Str Z (capTris Z y R) := by
  classical
  have : Nonempty (Fin N) := ⟨⟨0, by have := D.hZ.1; omega⟩⟩
  have h := fun τ (hτ : τ ∈ triDom (r + 2)) => D.image_tri hτ
  choose! g hg hgv using h
  set f : Fin N × Fin N × Fin N → ℝ := fun t => min (triSq Z t) (etaS ^ 2)
  have hf0 : ∀ t, 0 ≤ f t := fun t => le_min (triSq_nonneg Z t) (sq_nonneg _)
  have hmt : ∀ τ ∈ triDom (r + 2), mt Z E τ = f (g τ) := by
    intro τ hτ
    have := (transfer (capTris_subset Z y R (hg τ hτ)) (hgv τ hτ)).2.2.2
    simp only [f, mt]
    rw [this, (strainSq_perm _ _ _ _).1]; rfl
  have hinj : Set.InjOn g (triDom (r + 2)) := by
    intro τ hτ τ' hτ' he
    apply ltri_eq_of_verts
    intro j
    have h1 : E (triV τ j) ∈ triVerts (g τ) := by rw [hgv τ hτ]; fin_cases j <;> simp
    rw [he, hgv τ' hτ'] at h1
    obtain ⟨i, hi⟩ := exists_of_mem_tri h1
    exact ⟨i, D.hinj (mem_triDom.1 hτ j) (mem_triDom.1 hτ' i) hi⟩
  have himg : (triDom (r + 2)).image g ⊆ capTris Z y R := by
    intro b hb
    obtain ⟨τ, hτ, rfl⟩ := Finset.mem_image.1 hb
    exact hg τ hτ
  rw [Finset.sum_congr rfl hmt, ← Finset.sum_image hinj]
  exact Finset.sum_le_sum_of_subset_of_nonneg himg fun b _ _ => hf0 b

end CapSharp

/-! ## Bad triangles in one piece -/

/-- On a bad triangle: with spherical angles `≥ 0` (`a_j ≥ −π/3`) and excess `≥ 0` (`Σ a_j ≥ 0`),
`Σ_j ψ_j a_j ≥ −(2π/3)·o` for `ψ ≥ 0` of oscillation `≤ o`. -/
theorem bad_lower {ψ0 ψ1 ψ2 a0 a1 a2 o : ℝ} (h0 : 0 ≤ ψ0) (h1 : 0 ≤ ψ1) (h2 : 0 ≤ ψ2)
    (o01 : |ψ0 - ψ1| ≤ o) (o12 : |ψ1 - ψ2| ≤ o) (o02 : |ψ0 - ψ2| ≤ o)
    (ha0 : -(π / 3) ≤ a0) (ha1 : -(π / 3) ≤ a1) (ha2 : -(π / 3) ≤ a2) (hs : 0 ≤ a0 + a1 + a2) :
    -(2 * π / 3 * o) ≤ ψ0 * a0 + ψ1 * a1 + ψ2 * a2 := by
  rw [abs_le] at o01 o12 o02
  have hπ := Real.pi_pos
  have e : ψ0 * a0 + ψ1 * a1 + ψ2 * a2 =
      ψ0 * (a0 + a1 + a2) + (ψ1 - ψ0) * (a1 + π / 3) + (ψ2 - ψ0) * (a2 + π / 3)
        - π / 3 * ((ψ1 - ψ0) + (ψ2 - ψ0)) := by ring
  have e1 : ψ0 * a0 + ψ1 * a1 + ψ2 * a2 =
      ψ1 * (a0 + a1 + a2) + (ψ0 - ψ1) * (a0 + π / 3) + (ψ2 - ψ1) * (a2 + π / 3)
        - π / 3 * ((ψ0 - ψ1) + (ψ2 - ψ1)) := by ring
  have e2 : ψ0 * a0 + ψ1 * a1 + ψ2 * a2 =
      ψ2 * (a0 + a1 + a2) + (ψ0 - ψ2) * (a0 + π / 3) + (ψ1 - ψ2) * (a1 + π / 3)
        - π / 3 * ((ψ0 - ψ2) + (ψ1 - ψ2)) := by ring
  rcases le_total ψ0 ψ1 with p01 | p01 <;> rcases le_total ψ0 ψ2 with p02 | p02 <;>
    rcases le_total ψ1 ψ2 with p12 | p12
  · rw [e]; nlinarith [mul_nonneg h0 hs, mul_nonneg (sub_nonneg.2 p01) (show 0 ≤ a1 + π / 3 by linarith),
      mul_nonneg (sub_nonneg.2 p02) (show 0 ≤ a2 + π / 3 by linarith)]
  · rw [e]; nlinarith [mul_nonneg h0 hs, mul_nonneg (sub_nonneg.2 p01) (show 0 ≤ a1 + π / 3 by linarith),
      mul_nonneg (sub_nonneg.2 p02) (show 0 ≤ a2 + π / 3 by linarith)]
  · rw [e2]; nlinarith [mul_nonneg h2 hs, mul_nonneg (sub_nonneg.2 p02) (show 0 ≤ a0 + π / 3 by linarith),
      mul_nonneg (sub_nonneg.2 p12) (show 0 ≤ a1 + π / 3 by linarith)]
  · rw [e2]; nlinarith [mul_nonneg h2 hs, mul_nonneg (sub_nonneg.2 p02) (show 0 ≤ a0 + π / 3 by linarith),
      mul_nonneg (sub_nonneg.2 p12) (show 0 ≤ a1 + π / 3 by linarith)]
  · rw [e1]; nlinarith [mul_nonneg h1 hs, mul_nonneg (sub_nonneg.2 p01) (show 0 ≤ a0 + π / 3 by linarith),
      mul_nonneg (sub_nonneg.2 p12) (show 0 ≤ a2 + π / 3 by linarith)]
  · rw [e1]; nlinarith [mul_nonneg h1 hs, mul_nonneg (sub_nonneg.2 p01) (show 0 ≤ a0 + π / 3 by linarith),
      mul_nonneg (sub_nonneg.2 p12) (show 0 ≤ a2 + π / 3 by linarith)]
  · rw [e1]; nlinarith [mul_nonneg h1 hs, mul_nonneg (sub_nonneg.2 p01) (show 0 ≤ a0 + π / 3 by linarith),
      mul_nonneg (sub_nonneg.2 p12) (show 0 ≤ a2 + π / 3 by linarith)]
  · rw [e2]; nlinarith [mul_nonneg h2 hs, mul_nonneg (sub_nonneg.2 p02) (show 0 ≤ a0 + π / 3 by linarith),
      mul_nonneg (sub_nonneg.2 p12) (show 0 ≤ a1 + π / 3 by linarith)]

section CapSharp2

variable {N : ℕ} {Z : Fin N → Space} {E : Pt → Fin N} {y : Space} {R r : ℝ}

/-- `D.good_gap` for any N2 constant `cA`. -/
theorem CapData.good_gap' {cA CA : ℝ} (hSph : SphChordGoodStatement cA CA) (D : CapData Z E y R r)
    {τ : LTri} (hτ : τ ∈ triDom (r + 2)) (hg : sq Z E τ ≤ etaS ^ 2) :
    cA * rho0 N ^ 2 ≤ Asph Z E τ 0 - Ach Z E τ 0 ∧
      cA * rho0 N ^ 2 ≤ Asph Z E τ 1 - Ach Z E τ 1 ∧
      cA * rho0 N ^ 2 ≤ Asph Z E τ 2 - Ach Z E τ 2 := by
  obtain ⟨t, htc, htv⟩ := D.image_tri hτ
  have htT := capTris_subset Z y R htc
  have hcg := hSph N Z D.hZ D.hρ t htT
  refine ⟨?_, ?_, ?_⟩
  · obtain ⟨hv, hs, hc, hq⟩ := transfer htT htv
    have hgood : triSq Z t ≤ etaS ^ 2 := by rw [hq, (strainSq_perm _ _ _ _).1]; exact hg
    have := (hcg hgood _ hv).1
    rw [hs, hc] at this; exact this
  · have htv' : triVerts t = {E (triV τ 1), E (triV τ 2), E (triV τ 0)} := by
      rw [htv]; ext x; simp only [Finset.mem_insert, Finset.mem_singleton]; tauto
    obtain ⟨hv, hs, hc, hq⟩ := transfer htT htv'
    have hgood : triSq Z t ≤ etaS ^ 2 := by rw [hq, strainSq_swap13]; exact hg
    have := (hcg hgood _ hv).1
    rw [hs, hc] at this; exact this
  · have htv' : triVerts t = {E (triV τ 2), E (triV τ 0), E (triV τ 1)} := by
      rw [htv]; ext x; simp only [Finset.mem_insert, Finset.mem_singleton]; tauto
    obtain ⟨hv, hs, hc, hq⟩ := transfer htT htv'
    have hgood : triSq Z t ≤ etaS ^ 2 := by rw [hq, (strainSq_perm _ _ _ _).2]; exact hg
    have := (hcg hgood _ hv).1
    rw [hs, hc] at this; exact this

lemma Asph_nonneg (τ : LTri) (j : Fin 3) : 0 ≤ Asph Z E τ j := by
  unfold Asph sphAngle; exact InnerProductGeometry.angle_nonneg _ _

/-- **Per-triangle bound, bad triangles in one piece** (`o = 1.72/r`):
`cρ²Σ_jψ_j − 400(3cρ² + (2π/3 + 6/25)o)·m_τ ≤ Σ_j ψ_j(A_j − π/3) − L_τ(ε̃)`. -/
theorem CapData.tri_bound2 {cA CA : ℝ} (hSph : SphChordGoodStatement cA CA) (hcA : 0 ≤ cA)
    (D : CapData Z E y R r) {τ : LTri} (hτ : τ ∈ triDom (r + 2)) :
    cA * rho0 N ^ 2 * ∑ j, psiL r (triV τ j) -
        400 * (3 * (cA * rho0 N ^ 2) + (2 * π / 3 + 6 / 25) * (1.72 / r)) * mt Z E τ ≤
      ∑ j, psiL r (triV τ j) * (Asph Z E τ j - π / 3) - linSum (psiL r) (epsL Z E) τ := by
  have hr0 : 0 < r := by linarith [D.hr]
  have hρ0 : 0 < rho0 N := rho0_pos (by have := D.hZ.1; omega)
  have hosc := psiL_osc hr0 τ
  set o := 1.72 / r with ho
  have ho0 : 0 ≤ o := by positivity
  have hψ0 : ∀ j, 0 ≤ psiL r (triV τ j) := fun j => psi_nonneg _ _
  have hψ1 : ∀ j, psiL r (triV τ j) ≤ 1 := fun j => psi_le_one _ _
  have h01 := D.pt_ne hτ (i := 0) (j := 1) (by decide)
  have hc0 : 0 ≤ cA * rho0 N ^ 2 := by positivity
  have hπ := Real.pi_pos
  rcases le_total (sq Z E τ) (etaS ^ 2) with hg | hb
  · -- good triangle
    have hm : mt Z E τ = sq Z E τ := min_eq_left hg
    obtain ⟨g0, g1, g2⟩ := D.good_gap' hSph hτ hg
    have hid := good_identity Z E (psiL r) hg
    have hq := null_quad angleGood_holds hρ0 h01 (ψu := psiL r (triV τ 0))
      (ψv := psiL r (triV τ 1)) (ψw := psiL r (triV τ 2)) (hosc 0 1) (hosc 1 2) hg
    have hsplit : ∑ j, psiL r (triV τ j) * (Asph Z E τ j - π / 3) - linSum (psiL r) (epsL Z E) τ =
        ∑ j, psiL r (triV τ j) * (Asph Z E τ j - Ach Z E τ j) +
          (∑ j, psiL r (triV τ j) * (Ach Z E τ j - π / 3) - linSum (psiL r) (epsL Z E) τ) := by
      simp only [Fin.sum_univ_three]; ring
    rw [hsplit, hid, hm]
    have hsq0 : 0 ≤ sq Z E τ := strainSq_nonneg _ _ _ _
    have hsqd : sq Z E τ = strainSq (rho0 N) (pt Z E τ 0) (pt Z E τ 1) (pt Z E τ 2) := rfl
    rw [← hsqd] at hq
    have hq' := neg_abs_le (psiL r (triV τ 0) * quadRem (rho0 N) (pt Z E τ 1) (pt Z E τ 0) (pt Z E τ 2) +
      psiL r (triV τ 1) * quadRem (rho0 N) (pt Z E τ 0) (pt Z E τ 1) (pt Z E τ 2) +
      psiL r (triV τ 2) * quadRem (rho0 N) (pt Z E τ 0) (pt Z E τ 2) (pt Z E τ 1))
    have hU : cA * rho0 N ^ 2 * ∑ j, psiL r (triV τ j) ≤
        ∑ j, psiL r (triV τ j) * (Asph Z E τ j - Ach Z E τ j) := by
      simp only [Fin.sum_univ_three]
      nlinarith [mul_le_mul_of_nonneg_left g0 (hψ0 0), mul_le_mul_of_nonneg_left g1 (hψ0 1),
        mul_le_mul_of_nonneg_left g2 (hψ0 2)]
    have hK : 2 * 4 * o * sq Z E τ ≤
        400 * (3 * (cA * rho0 N ^ 2) + (2 * π / 3 + 6 / 25) * o) * sq Z E τ := by
      apply mul_le_mul_of_nonneg_right _ hsq0
      have : 0 ≤ 400 * (3 * (cA * rho0 N ^ 2)) := by positivity
      nlinarith [Real.pi_gt_three]
    linarith
  · -- bad triangle
    have hm : mt Z E τ = etaS ^ 2 := min_eq_right hb
    rw [hm]
    have e : 400 * (3 * (cA * rho0 N ^ 2) + (2 * π / 3 + 6 / 25) * o) * etaS ^ 2 =
        3 * (cA * rho0 N ^ 2) + (2 * π / 3 + 6 / 25) * o := by unfold etaS; ring
    rw [e]
    have hs := Asph_sum Z E D.hZ.2.1 τ
    have hb := bad_lower (hψ0 0) (hψ0 1) (hψ0 2) (hosc 0 1) (hosc 1 2) (hosc 0 2)
      (a0 := Asph Z E τ 0 - π / 3) (a1 := Asph Z E τ 1 - π / 3) (a2 := Asph Z E τ 2 - π / 3)
      (by linarith [Asph_nonneg (Z := Z) (E := E) τ 0]) (by linarith [Asph_nonneg (Z := Z) (E := E) τ 1])
      (by linarith [Asph_nonneg (Z := Z) (E := E) τ 2]) (by linarith)
    have hlin := linSum_abs_le (psiL r) (epsL Z E) (fun e => clampS_abs _) τ (hosc 1 0) (hosc 2 0)
    have hl' := le_abs_self (linSum (psiL r) (epsL Z E) τ)
    have hcs : cA * rho0 N ^ 2 * ∑ j, psiL r (triV τ j) ≤ 3 * (cA * rho0 N ^ 2) := by
      simp only [Fin.sum_univ_three]
      nlinarith [mul_le_mul_of_nonneg_left (hψ1 0) hc0, mul_le_mul_of_nonneg_left (hψ1 1) hc0,
        mul_le_mul_of_nonneg_left (hψ1 2) hc0]
    simp only [Fin.sum_univ_three] at hb hcs ⊢
    linarith

end CapSharp2

/-! ## Both triangles of an edge -/

lemma triOf1_off (k j : Fin 3) : ∃ i, -eoff 1 k + off 1 j = rOff k i := by
  fin_cases k <;> fin_cases j <;> decide

lemma triV_triOf (e : LEdge) (s : Fin 2) (j : Fin 3) : ∃ i, triV (triOf e s) j = rhV e i := by
  fin_cases s
  · exact triV_triOf0 e j
  · obtain ⟨i, hi⟩ := triOf1_off e.2 j
    refine ⟨i, ?_⟩
    rw [rhV_eq, ← hi]
    simp only [triV, triOf, sub_eq_add_neg, add_assoc]
    rfl

section EdgeSharp

variable {N : ℕ} {Z : Fin N → Space} {E : Pt → Fin N}

/-- Each lattice edge of the domain lies in two triangles of the domain:
`2 Σ_e ε̃_e² ≤ 3 Σ_τ min(|ε_τ|², η₁²)`. -/
theorem sum_epsL_sq_le_half (B : ℝ) :
    2 * ∑ e ∈ edgeDom B, epsL Z E e ^ 2 ≤ 3 * ∑ τ ∈ triDom B, mt Z E τ := by
  classical
  set φ : LEdge × Fin 2 → LTri × Fin 3 := fun p => inc.symm p
  have hφ : Set.InjOn φ (((edgeDom B) ×ˢ (univ : Finset (Fin 2)) : Finset _) : Set (LEdge × Fin 2)) :=
    fun p _ q _ h => inc.symm.injective h
  have hφe : ∀ p : LEdge × Fin 2, φ p = (triOf p.1 p.2, p.1.2) := fun p => rfl
  have hsub : ((edgeDom B) ×ˢ (univ : Finset (Fin 2))).image φ ⊆ triDom B ×ˢ (univ : Finset (Fin 3)) := by
    intro p hp
    obtain ⟨q, hq, rfl⟩ := Finset.mem_image.1 hp
    rw [hφe]
    refine Finset.mem_product.2 ⟨mem_triDom.2 fun j => ?_, Finset.mem_univ _⟩
    obtain ⟨i, hi⟩ := triV_triOf q.1 q.2 j
    rw [hi]; exact mem_edgeDom.1 (Finset.mem_product.1 hq).1 i
  calc 2 * ∑ e ∈ edgeDom B, epsL Z E e ^ 2
      = ∑ q ∈ (edgeDom B) ×ˢ (univ : Finset (Fin 2)), epsL Z E q.1 ^ 2 := by
        rw [Finset.sum_product]; simp [Finset.mul_sum]
    _ = ∑ p ∈ ((edgeDom B) ×ˢ (univ : Finset (Fin 2))).image φ, epsL Z E (triE p.1 p.2) ^ 2 := by
        rw [Finset.sum_image hφ]
        refine Finset.sum_congr rfl fun q _ => ?_
        rw [hφe]; simp only [triE_triOf]
    _ ≤ ∑ p ∈ triDom B ×ˢ (univ : Finset (Fin 3)), epsL Z E (triE p.1 p.2) ^ 2 :=
        Finset.sum_le_sum_of_subset_of_nonneg hsub fun _ _ _ => sq_nonneg _
    _ = ∑ τ ∈ triDom B, ∑ k, epsL Z E (triE τ k) ^ 2 := Finset.sum_product _ _ _
    _ ≤ ∑ τ ∈ triDom B, ∑ _k : Fin 3, mt Z E τ :=
        Finset.sum_le_sum fun τ _ => Finset.sum_le_sum fun k _ => epsL_sq_le τ k
    _ = 3 * ∑ τ ∈ triDom B, mt Z E τ := by
        rw [Finset.mul_sum]; simp

end EdgeSharp

/-! ## Layered cut-off mass -/

/-- Nested layers `(H, a)`: on `H`, `f ≥ A + a` (cumulative level). -/
def LayerOK (f : Pt → ℝ) : ℝ → List (Finset Pt × ℝ) → Prop
  | _, [] => True
  | A, (H, a) :: L => (∀ ξ ∈ H, A + a ≤ f ξ) ∧ LayerOK f (A + a) L

theorem layer_step (S H : Finset Pt) (hH : H ⊆ S) (f : Pt → ℝ) (A a : ℝ) (ha : 0 ≤ a)
    (hf : ∀ ξ ∈ H, A + a ≤ f ξ) :
    a * H.card + ∑ ξ ∈ S, max (f ξ - (A + a)) 0 ≤ ∑ ξ ∈ S, max (f ξ - A) 0 := by
  have hpt : ∀ ξ, max (f ξ - A) 0 = min (max (f ξ - A) 0) a + max (f ξ - (A + a)) 0 := by
    intro ξ
    simp only [max_def, min_def]
    split_ifs <;> linarith
  have hmin0 : ∀ ξ, 0 ≤ min (max (f ξ - A) 0) a := fun ξ => le_min (le_max_right _ _) ha
  have h1 : a * H.card ≤ ∑ ξ ∈ S, min (max (f ξ - A) 0) a := by
    calc a * H.card = ∑ _ξ ∈ H, a := by rw [Finset.sum_const, nsmul_eq_mul, mul_comm]
      _ = ∑ ξ ∈ H, min (max (f ξ - A) 0) a := by
          refine Finset.sum_congr rfl fun ξ hξ => ?_
          rw [min_eq_right]
          exact le_max_of_le_left (by linarith [hf ξ hξ])
      _ ≤ ∑ ξ ∈ S, min (max (f ξ - A) 0) a :=
          Finset.sum_le_sum_of_subset_of_nonneg hH fun ξ _ _ => hmin0 ξ
  rw [Finset.sum_congr rfl fun ξ _ => hpt ξ, Finset.sum_add_distrib]
  linarith

/-- **Layer-cake lower bound**: `Σ_i a_i·#H_i ≤ Σ_S max(f − A, 0)` for nested layers. -/
theorem layers_sum (S : Finset Pt) (f : Pt → ℝ) :
    ∀ (L : List (Finset Pt × ℝ)) (A : ℝ), (∀ p ∈ L, p.1 ⊆ S ∧ 0 ≤ p.2) → LayerOK f A L →
      (L.map fun p => p.2 * (p.1.card : ℝ)).sum ≤ ∑ ξ ∈ S, max (f ξ - A) 0
  | [], A, _, _ => by
      simp only [List.map_nil, List.sum_nil]
      exact Finset.sum_nonneg fun _ _ => le_max_right _ _
  | (H, a) :: L, A, hL, hok => by
      have ih := layers_sum S f L (A + a) (fun p hp => hL p (List.mem_cons_of_mem _ hp)) hok.2
      have h0 := hL (H, a) List.mem_cons_self
      have hs := layer_step S H h0.1 f A a h0.2 hok.1
      simp only [List.map_cons, List.sum_cons]
      linarith

/-- `ψ_r ≥ (1 − t²)³` on the hexagon of radius `⌊t r⌋`. -/
lemma hex_level {r t : ℝ} (hr : 0 < r) (ht0 : 0 ≤ t) (ht1 : t ≤ 1) :
    ∀ ξ ∈ hex ⌊t * r⌋₊, (1 - t ^ 2) ^ 3 ≤ psiL r ξ := by
  intro ξ hξ
  have h1 := norm_latC_le_of_mem_hex hξ
  have h2 : (⌊t * r⌋₊ : ℝ) ≤ t * r := Nat.floor_le (mul_nonneg ht0 hr.le)
  unfold psiL psi
  rw [lpos_one]
  have hn := norm_nonneg (latC ξ)
  have h3 : ‖latC ξ‖ ^ 2 / r ^ 2 ≤ t ^ 2 := by
    rw [div_le_iff₀ (by positivity)]
    have : ‖latC ξ‖ ≤ t * r := h1.trans h2
    nlinarith
  apply pow_le_pow_left₀ (by nlinarith)
  exact le_max_of_le_right (by linarith)

lemma hex_ball {r t : ℝ} (hr : 0 < r) (ht0 : 0 ≤ t) (ht1 : t < 1) : hex ⌊t * r⌋₊ ⊆ ballF r := by
  intro ξ hξ
  have h1 := norm_latC_le_of_mem_hex hξ
  have h2 : (⌊t * r⌋₊ : ℝ) ≤ t * r := Nat.floor_le (mul_nonneg ht0 hr.le)
  exact mem_ballF.2 (by nlinarith)

lemma card_hex_floor {r t : ℝ} (_hr : 0 < r) (_ht0 : 0 ≤ t) (htr : 1 ≤ t * r) :
    3 * (t * r) ^ 2 - 3 * (t * r) ≤ ((hex ⌊t * r⌋₊).card : ℝ) := by
  rw [card_hex]; push_cast
  have h1 : t * r < ⌊t * r⌋₊ + 1 := Nat.lt_floor_add_one _
  have h0 : (0 : ℝ) ≤ ⌊t * r⌋₊ := Nat.cast_nonneg _
  nlinarith

/-- **Cut-off mass, six layers**: `Σ_{|ξ|<r} ψ_r(ξ) ≥ 0.605·r²` for `r ≥ 12000`. -/
theorem sum_psiL_ge_sharp {r : ℝ} (hr : 12000 ≤ r) :
    605 / 1000 * r ^ 2 ≤ ∑ ξ ∈ ballF r, psiL r ξ := by
  have hr0 : 0 < r := by linarith
  set t1 : ℝ := 151 / 200
  set t2 : ℝ := 131 / 200
  set t3 : ℝ := 113 / 200
  set t4 : ℝ := 19 / 40
  set t5 : ℝ := 19 / 50
  set t6 : ℝ := 13 / 50
  set A : ℝ → ℝ := fun t => (1 - t ^ 2) ^ 3
  set L : List (Finset Pt × ℝ) :=
    [(hex ⌊t1 * r⌋₊, A t1), (hex ⌊t2 * r⌋₊, A t2 - A t1), (hex ⌊t3 * r⌋₊, A t3 - A t2),
      (hex ⌊t4 * r⌋₊, A t4 - A t3), (hex ⌊t5 * r⌋₊, A t5 - A t4), (hex ⌊t6 * r⌋₊, A t6 - A t5)]
  have hsub : ∀ p ∈ L, p.1 ⊆ ballF r ∧ 0 ≤ p.2 := by
    intro p hp
    simp only [L, List.mem_cons, List.mem_nil_iff, or_false] at hp
    rcases hp with rfl | rfl | rfl | rfl | rfl | rfl <;>
      exact ⟨hex_ball hr0 (by norm_num) (by norm_num), by simp only [A, t1, t2, t3, t4, t5, t6]; norm_num⟩
  have hok : LayerOK (psiL r) 0 L := by
    simp only [L, LayerOK]
    refine ⟨fun ξ hξ => ?_, fun ξ hξ => ?_, fun ξ hξ => ?_, fun ξ hξ => ?_, fun ξ hξ => ?_,
      fun ξ hξ => ?_, trivial⟩
    · have := hex_level hr0 (by norm_num : (0 : ℝ) ≤ t1) (by norm_num) ξ hξ; simp only [A]; linarith
    · have := hex_level hr0 (by norm_num : (0 : ℝ) ≤ t2) (by norm_num) ξ hξ; simp only [A]; linarith
    · have := hex_level hr0 (by norm_num : (0 : ℝ) ≤ t3) (by norm_num) ξ hξ; simp only [A]; linarith
    · have := hex_level hr0 (by norm_num : (0 : ℝ) ≤ t4) (by norm_num) ξ hξ; simp only [A]; linarith
    · have := hex_level hr0 (by norm_num : (0 : ℝ) ≤ t5) (by norm_num) ξ hξ; simp only [A]; linarith
    · have := hex_level hr0 (by norm_num : (0 : ℝ) ≤ t6) (by norm_num) ξ hξ; simp only [A]; linarith
  have h := layers_sum (ballF r) (psiL r) L 0 hsub hok
  have hψ : ∑ ξ ∈ ballF r, max (psiL r ξ - 0) 0 = ∑ ξ ∈ ballF r, psiL r ξ :=
    Finset.sum_congr rfl fun ξ _ => by rw [sub_zero, max_eq_left (by unfold psiL; exact psi_nonneg _ _)]
  rw [hψ] at h
  simp only [L, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] at h
  have c1 := card_hex_floor hr0 (by norm_num : (0 : ℝ) ≤ t1) (by simp only [t1]; nlinarith)
  have c2 := card_hex_floor hr0 (by norm_num : (0 : ℝ) ≤ t2) (by simp only [t2]; nlinarith)
  have c3 := card_hex_floor hr0 (by norm_num : (0 : ℝ) ≤ t3) (by simp only [t3]; nlinarith)
  have c4 := card_hex_floor hr0 (by norm_num : (0 : ℝ) ≤ t4) (by simp only [t4]; nlinarith)
  have c5 := card_hex_floor hr0 (by norm_num : (0 : ℝ) ≤ t5) (by simp only [t5]; nlinarith)
  have c6 := card_hex_floor hr0 (by norm_num : (0 : ℝ) ≤ t6) (by simp only [t6]; nlinarith)
  simp only [A, t1, t2, t3, t4, t5, t6] at h c1 c2 c3 c4 c5 c6
  norm_num at h c1 c2 c3 c4 c5 c6 ⊢
  nlinarith

section IneqSharp

variable {N : ℕ} {Z : Fin N → Space} {E : Pt → Fin N} {y : Space} {R r : ℝ}

/-- **Theorem 4.4, lattice form, sharp bookkeeping, before the arithmetic.** -/
theorem CapData.ineqs2 {cA CA : ℝ} (hSph : SphChordGoodStatement cA CA) (hcA : 0 ≤ cA)
    (D : CapData Z E y R r) :
    ∃ B : ℝ, 0 ≤ B ∧
      2 * B ^ 2 ≤ 11.7 * (r + 2) ^ 2 * (3 * ∑ τ ∈ triDom (r + 2), mt Z E τ) ∧
      cA * rho0 N ^ 2 * (6 * ∑ ξ ∈ ballF r, psiL r ξ) -
          400 * (3 * (cA * rho0 N ^ 2) + (2 * π / 3 + 6 / 25) * (1.72 / r)) *
            (∑ τ ∈ triDom (r + 2), mt Z E τ) ≤
        2 / √3 * 1 ^ 2 * (6 / r ^ 2) * B := by
  have hr0 : 0 < r := by linarith [D.hr]
  set TS := triDom (r + 2)
  set ψ := psiL r
  set K := 400 * (3 * (cA * rho0 N ^ 2) + (2 * π / 3 + 6 / 25) * (1.72 / r))
  set X := ∑ τ ∈ TS, mt Z E τ
  set Ls := ∑ τ ∈ TS, linSum ψ (epsL Z E) τ
  set A := ∑ τ ∈ TS, ∑ j, ψ (triV τ j)
  set B := ∑ e ∈ edgeDom (r + 2), |epsL Z E e|
  have hzero := D.total_zero ψ (fun ξ h => psiL_eq_zero hr0 h)
  have hF : ∑ τ ∈ TS, (∑ j, ψ (triV τ j) * (Asph Z E τ j - π / 3) - linSum ψ (epsL Z E) τ) = -Ls := by
    rw [Finset.sum_sub_distrib, hzero]; ring
  have hU : cA * rho0 N ^ 2 * A - K * X ≤ -Ls := by
    have : ∑ τ ∈ TS, (cA * rho0 N ^ 2 * ∑ j, ψ (triV τ j) - K * mt Z E τ) ≤ -Ls := by
      rw [← hF]; exact Finset.sum_le_sum fun τ hτ => D.tri_bound2 hSph hcA hτ
    rwa [Finset.sum_sub_distrib, ← Finset.mul_sum, ← Finset.mul_sum] at this
  obtain ⟨hL, hB2⟩ := linear_part (Z := Z) (E := E) (r := r) (by linarith [D.hr])
  have hEX := sum_epsL_sq_le_half (Z := Z) (E := E) (r + 2)
  have hB0 : 0 ≤ B := Finset.sum_nonneg fun _ _ => abs_nonneg _
  have hA : A = 6 * ∑ ξ ∈ ballF r, ψ ξ := sum_psi_tri (r := r) ψ (fun ξ h => psiL_eq_zero hr0 h)
  refine ⟨B, hB0, ?_, ?_⟩
  · have h1 : 2 * B ^ 2 ≤ 11.7 * (r + 2) ^ 2 / 1 ^ 2 * (2 * ∑ e ∈ edgeDom (r + 2), epsL Z E e ^ 2) := by
      nlinarith
    have h2 := mul_le_mul_of_nonneg_left hEX (by positivity : (0 : ℝ) ≤ 11.7 * (r + 2) ^ 2 / 1 ^ 2)
    rw [one_pow, div_one] at h1 h2
    linarith
  · rw [← hA]
    have := neg_le_abs Ls
    linarith

end IneqSharp

/-! ## Final arithmetic -/

/-- From the sharp lattice inequalities to the dichotomy `X ≥ θ·ρ²r³` or `X ≥ q·(ρ²r³)²`,
`q = (3.63cA − (1607 + 12cA)θ)²/(48·17.56)`. -/
theorem final_sharp {ρ r X B S cA θ : ℝ} (hr : 12000 ≤ r) (hρr : ρ ^ 2 * r ≤ 1 / 100)
    (hcA : 0 ≤ cA) (hX : 0 ≤ X) (hB : 0 ≤ B) (hBX : 2 * B ^ 2 ≤ 11.7 * (r + 2) ^ 2 * (3 * X))
    (hS : 605 / 1000 * r ^ 2 ≤ S)
    (hmain : cA * ρ ^ 2 * (6 * S) - 400 * (3 * (cA * ρ ^ 2) + (2 * π / 3 + 6 / 25) * (1.72 / r)) * X ≤
      2 / √3 * 1 ^ 2 * (6 / r ^ 2) * B)
    (hθ : (1607 + 12 * cA) * θ ≤ 363 / 100 * cA) :
    θ * (ρ ^ 2 * r ^ 3) ≤ X ∨
      (363 / 100 * cA - (1607 + 12 * cA) * θ) ^ 2 / (48 * 1756 / 100) * (ρ ^ 2 * r ^ 3) ^ 2 ≤ X := by
  have hr0 : 0 < r := by linarith
  have hs0 : 0 < √3 := by positivity
  have hs3 : √3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  set Y := ρ ^ 2 * r ^ 3 with hY
  have hρr0 : 0 ≤ ρ ^ 2 * r := by positivity
  have hY0 : 0 ≤ Y := by positivity
  set Bp := B / r with hBp
  have hBp0 : 0 ≤ Bp := by positivity
  -- multiply by `r`
  have hm2 := mul_le_mul_of_nonneg_right hmain hr0.le
  have e2 : 2 / √3 * 1 ^ 2 * (6 / r ^ 2) * B * r = 12 / √3 * Bp := by
    rw [hBp]; field_simp; ring
  have e1 : (cA * ρ ^ 2 * (6 * S) - 400 * (3 * (cA * ρ ^ 2) + (2 * π / 3 + 6 / 25) * (1.72 / r)) * X) * r =
      6 * cA * (ρ ^ 2 * r) * S - 1200 * cA * (ρ ^ 2 * r) * X - 688 * (2 * π / 3 + 6 / 25) * X := by
    field_simp; ring
  rw [e1, e2] at hm2
  have hLHS : 363 / 100 * cA * Y ≤ 6 * cA * (ρ ^ 2 * r) * S := by
    have := mul_le_mul_of_nonneg_left hS (by positivity : (0 : ℝ) ≤ 6 * cA * (ρ ^ 2 * r))
    rw [hY]; nlinarith
  have hK1 : 1200 * cA * (ρ ^ 2 * r) * X ≤ 12 * cA * X := by
    have := mul_le_mul_of_nonneg_left hρr (by positivity : (0 : ℝ) ≤ 1200 * cA * X)
    nlinarith
  have hK2 : 688 * (2 * π / 3 + 6 / 25) * X ≤ 1607 * X := by
    have := Real.pi_lt_d4
    nlinarith
  have hkey : 363 / 100 * cA * Y ≤ (1607 + 12 * cA) * X + 12 / √3 * Bp := by linarith
  -- `Bp² ≤ 17.56 X`
  have hBp2 : Bp ^ 2 ≤ 1756 / 100 * X := by
    have hr2 : (r + 2) ^ 2 ≤ 1.000334 * r ^ 2 := by nlinarith [mul_nonneg (sub_nonneg.2 hr) hr0.le]
    have h1 : Bp ^ 2 * r ^ 2 = B ^ 2 := by rw [hBp]; field_simp
    have h2a : (r + 2) ^ 2 * X ≤ 1.000334 * r ^ 2 * X := mul_le_mul_of_nonneg_right hr2 hX
    have h2b : 0 ≤ r ^ 2 * X := mul_nonneg (sq_nonneg r) hX
    have h2 : B ^ 2 ≤ 1756 / 100 * X * r ^ 2 := by
      have e : 11.7 * (r + 2) ^ 2 * (3 * X) = 35.1 * ((r + 2) ^ 2 * X) := by ring
      rw [e] at hBX
      linarith
    have hr2pos : 0 < r ^ 2 := by positivity
    rw [← h1] at h2
    exact le_of_mul_le_mul_right (by linarith) hr2pos
  by_cases h3 : θ * Y ≤ X
  · exact Or.inl h3
  · right
    push Not at h3
    have hL0 : 0 ≤ 1607 + 12 * cA := by linarith
    have h4 : (363 / 100 * cA - (1607 + 12 * cA) * θ) * Y ≤ 12 / √3 * Bp := by
      have := mul_le_mul_of_nonneg_left h3.le hL0
      have e : (363 / 100 * cA - (1607 + 12 * cA) * θ) * Y =
          363 / 100 * cA * Y - (1607 + 12 * cA) * (θ * Y) := by ring
      linarith
    have h5 : 0 ≤ (363 / 100 * cA - (1607 + 12 * cA) * θ) * Y := mul_nonneg (by linarith) hY0
    have h6 := pow_le_pow_left₀ h5 h4 2
    have e3 : (12 / √3 * Bp) ^ 2 = 48 * Bp ^ 2 := by
      rw [mul_pow, div_pow, hs3]; ring
    rw [e3, mul_pow] at h6
    rw [div_mul_eq_mul_div, div_le_iff₀ (by norm_num)]
    have := mul_le_mul_of_nonneg_left hBp2 (by norm_num : (0 : ℝ) ≤ 48)
    linarith

/-! ## N10 with the sharp constants -/

/-- **Theorem 4.4, sharp bookkeeping** (K5), from N6, N7 and an N2 constant `cA`. With `θ` the
dichotomy threshold: strain `≥ min(η₁²R/(15 r_c), c6 R⁶/ρ₀², c3 R³/ρ₀)` whenever
`c3 ≤ θ·(999/8000)³` and `c6 ≤ (3.63cA − (1607 + 12cA)θ)²/(48·17.56)·(999/8000)⁶`. -/
theorem egregium_of_sharp {cA CA θ c6 c3 : ℝ} (hSph : SphChordGoodStatement cA CA) (hcA : 0 ≤ cA)
    (hθ : (1607 + 12 * cA) * θ ≤ 363 / 100 * cA)
    (h3 : c3 ≤ θ * (999 / 8000) ^ 3)
    (h6 : c6 ≤ (363 / 100 * cA - (1607 + 12 * cA) * θ) ^ 2 / (48 * 1756 / 100) * (999 / 8000) ^ 6)
    (hLift : LiftDichotomyStatement (1 / 15) (1 / 8)) (hDev : DevInjectiveStatement) :
    EgregiumStatement (1 / 15) c6 c3 := by
  intro N Z hZ rc hcov y R hy hR hfree
  obtain ⟨h1, h2, h3'⟩ := hR
  have hρ0 : 0 < rho0 N := rho0_pos (by have := hZ.1; omega)
  set ρ := rho0 N with hρdef
  have hR0 : 0 < R := by linarith
  have hpi := Real.pi_lt_d2
  obtain ⟨v0, hv0⟩ := hcov y hy
  rcases hLift N Z hZ rc hcov y R hy ⟨h1, h2, h3'⟩ hfree v0 (by rw [norm_sub_rev]; exact hv0) with
    hA | ⟨E, -, hE⟩
  · exact (min_le_left _ _).trans hA
  · set s := 1 / 8 * R / ρ - 1 with hs
    have hinj := hDev N Z hZ y R hy hR0 h2 hfree E s (fun ξ hξ => hE ξ (by
      have : s + 1 = 1 / 8 * R / ρ := by rw [hs]; ring
      linarith))
    set r := 999 * R / (8000 * ρ) with hrdef
    have hRr : R = 8000 / 999 * ρ * r := by rw [hrdef]; field_simp
    have hr : 12000 ≤ r := by
      rw [hrdef, le_div_iff₀ (by positivity)]; linarith
    have hrs : r + 2 ≤ s := by
      have : s = 1000 / 999 * r - 1 := by rw [hs, hRr]; field_simp; ring
      rw [this]; nlinarith
    have hρ1 : ρ ≤ 1 / 100 := by nlinarith
    have hD : CapData Z E y R r :=
      { hZ := hZ
        hr := by linarith
        hρ := hρ1
        hρr := by
          have : ρ ^ 2 * r = 999 / 8000 * (ρ * R) := by rw [hrdef]; field_simp
          rw [this]
          have : ρ * R ≤ R / 100000 * R := by
            apply mul_le_mul_of_nonneg_right _ hR0.le
            rw [le_div_iff₀ (by norm_num)]; linarith
          nlinarith
        hinj := hinj.mono fun ξ (hξ : ‖latC ξ‖ < r + 2) => by
          show ‖latC ξ‖ < s; linarith
        hstar := fun ξ hξ => hE ξ (by
          show ‖latC ξ‖ < 1 / 8 * R / ρ
          have : 1 / 8 * R / ρ = s + 1 := by rw [hs]; ring
          linarith)
        hfree := hfree }
    have hX := hD.sum_mt_le_one
    obtain ⟨B, hB0, hBX, hmain⟩ := hD.ineqs2 hSph hcA
    have hdich := final_sharp hr hD.hρr hcA hD.mt_sum_nonneg hB0 hBX (sum_psiL_ge_sharp hr) hmain hθ
    set X := ∑ τ ∈ triDom (r + 2), mt Z E τ
    have hY : ρ ^ 2 * r ^ 3 = (999 / 8000) ^ 3 * (R ^ 3 / ρ) := by rw [hrdef]; field_simp
    have hY2 : R ^ 6 / ρ ^ 2 = (R ^ 3 / ρ) ^ 2 := by field_simp
    have hQ : 0 ≤ R ^ 3 / ρ := by positivity
    refine (min_le_right _ _).trans ?_
    rcases hdich with hb | ha
    · refine (min_le_right _ _).trans ?_
      rw [hY] at hb
      rw [mul_div_assoc]
      have := mul_le_mul_of_nonneg_right h3 hQ
      nlinarith
    · refine (min_le_left _ _).trans ?_
      rw [hY] at ha
      rw [mul_div_assoc, hY2]
      have := mul_le_mul_of_nonneg_right h6 (sq_nonneg (R ^ 3 / ρ))
      nlinarith [sq_nonneg (R ^ 3 / ρ)]


end SphericalLogEnergy.Strain.Egregium
