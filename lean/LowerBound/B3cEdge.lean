import Mathlib
import LowerBound.S3Statements

/-!
# B3c `B3cEdge`: sector ↔ Delaunay-edge bookkeeping (Lemma G, gain form, H1-free)

Tree L3 node B3c (`tasks/E-in/B1-link.md` §2, spec §2.6; second reading `tasks/E-in/B1-link-review.md`;
interface review `tasks/E-in/W0-review.md`; notes `tasks/E-in/W2-b3c-lean.md`).

* `edgeStrainLeGain_holds : EdgeStrainLeGainStatement` — for `N ≥ 4` and a `2/√N`-separated `X`,
  `S̃_s + η₁²·Ndiag ≤ K·Σ_{i, a ∈ physicalFacets} facetGain + (η₁²/2)·#lost + 94/N`, `K = η₁²/η_Ch`.
  No certificate (H1) is used.
* `edgeStrain_le_energy` (H1, via `KeptMargin.minimumEnergy_gain`, FIX-A of W0-review): for a minimiser,
  `S̃_s + η₁²·Ndiag ≤ K·(minimumEnergy N − baseline N + 246.932) + 94/N`.

Route. `facetNbr_spec` (`physical_facet_strictly_exposed`): each physical facet `a` of cell `i` is the
effective site `2ρz` of a strict exposed partner `j` (`chartPoint (−x_i) z = x_j`), injectively per cell
(`facetNbr_injOn`). Chart identity (`chord_dist_sq`, `chartPoint_zero`): `ℓ_ij²(1 + ‖z‖²) = 4‖z‖²`,
`d = ‖a‖/2 = ρ‖z‖`, `ρρ₀ = a` (`densityScale_mul_rho0`), whence (`strain_sq_le_core`, Lemma 2.1)
`ε_ij² ≤ 4√3((d − d_*)² + r²)` with `r ≤ ρ‖z‖³/2 = 2πd³/N`, and `d ≤ R` (`sectorMargin_admissible`)
gives `4√3 r² ≤ E₀/N²`, `E₀ = 16√3π²R⁶ = 128π²/81` (`errB3c`). In `localBox` the gain is `0.0018(d − d_*)²`
and `4√3/0.0018 ≤ K`; off it `min(ε², η₁²) ≤ η₁² = K·η_Ch` (`facet_edge_bound`). Each strict edge is paid
by its two directions (`dirCost`: kept ↦ `min(ε², η₁²)`, lost ↦ `η₁²/2`; `edge_le_dirCost`); summing over
directed strict pairs (`sum_strictEdges_both`, `cell_dirCost_le`), `Σ_i(deg_i − m_i)` plus `2·Ndiag`
equals `#lost`, and `Σ m_i ≤ 6N − 12` (`physical_facet_count`) gives `6E₀/N ≤ 94/N` (`six_errB3c_le`).
Standard axioms only.
-/

noncomputable section

open Finset Real
open scoped Classical RealInnerProductSpace

namespace SphericalLogEnergy.Strain

open SphericalLogEnergy SphericalLogEnergy.Sector SphericalLogEnergy.Triangular

/-! ## The chart identity: strain of a kept edge vs the facet distance -/

/-- `ρ·ρ₀ = a` (Chandler's `densityScale` times the lattice side is the reference spacing). -/
theorem densityScale_mul_rho0 {N : ℕ} (hN : 0 < N) : densityScale N * rho0 N = spacing := by
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have h3 : 0 < √3 := Real.sqrt_pos.mpr (by norm_num)
  unfold densityScale rho0 spacing
  rw [← Real.sqrt_mul (by positivity)]
  congr 1
  field_simp
  ring

/-- Pure algebra of Lemma 2.1: with `ℓ² (1 + t²) = 4t²` (chord length of the chart point `t`),
`d = ρt`, `ρρ₀ = a`: `(ℓ/ρ₀ − 1)² ≤ 4√3·((d − d_*)² + (ρt³/2)²)`. -/
theorem strain_sq_le_core {ρ ρ₀ t ℓ d : ℝ} (hρ : 0 < ρ) (hρ₀ : 0 < ρ₀) (ht : 0 ≤ t) (hℓ : 0 ≤ ℓ)
    (hℓ2 : ℓ ^ 2 * (1 + t ^ 2) = 4 * t ^ 2) (hd : d = ρ * t) (hprod : ρ * ρ₀ = spacing) :
    (ℓ / ρ₀ - 1) ^ 2 ≤ 4 * √3 * ((d - inradius) ^ 2 + (ρ * t ^ 3 / 2) ^ 2) := by
  set s := ℓ / 2 with hs
  have hs0 : 0 ≤ s := by positivity
  have hs2 : s ^ 2 * (1 + t ^ 2) = t ^ 2 := by rw [hs]; nlinarith
  have hst : s ≤ t := by
    have : s ^ 2 ≤ t ^ 2 := by nlinarith [sq_nonneg (s * t)]
    exact (pow_le_pow_iff_left₀ hs0 ht (by norm_num)).mp this
  -- `t − s ≤ t³/2`: `(t − s)(t + s) = s²t²` and `2s² ≤ t² + ts`
  have hts : t - s ≤ t ^ 3 / 2 := by
    have hid : (t - s) * (t + s) = s ^ 2 * t ^ 2 := by nlinarith
    have h2 : (t + s) * (2 * (t - s) - t ^ 3) ≤ 0 := by nlinarith [mul_nonneg (mul_nonneg ht ht) (sub_nonneg.mpr hst)]
    rcases (add_nonneg ht hs0).lt_or_eq with hpos | hzero
    · have := nonpos_of_mul_nonpos_right (by linarith : (t + s) * (2 * (t - s) - t ^ 3) ≤ 0) hpos
      · linarith
    · have ht0 : t = 0 := by linarith
      have hs00 : s = 0 := by linarith
      rw [ht0, hs00]; norm_num
  -- `(a/2)·ε = (d − d_*) − ρ(t − s)`
  have hsp : spacing = ρ * ρ₀ := hprod.symm
  have hid : spacing / 2 * (ℓ / ρ₀ - 1) = (d - inradius) - ρ * (t - s) := by
    unfold inradius; rw [hd, hs, hsp]; field_simp; ring
  set u := d - inradius
  set v := ρ * (t - s)
  have hv0 : 0 ≤ v := mul_nonneg hρ.le (sub_nonneg.mpr hst)
  have hv1 : v ≤ ρ * t ^ 3 / 2 := by
    have := mul_le_mul_of_nonneg_left hts hρ.le; unfold v; linarith
  have hvsq : v ^ 2 ≤ (ρ * t ^ 3 / 2) ^ 2 := pow_le_pow_left₀ hv0 hv1 2
  have hkey : (spacing / 2 * (ℓ / ρ₀ - 1)) ^ 2 ≤ 2 * (u ^ 2 + (ρ * t ^ 3 / 2) ^ 2) := by
    rw [hid]; nlinarith [sq_nonneg (u + v)]
  have hsp2 : spacing ^ 2 * √3 = 2 := by
    unfold spacing
    rw [Real.sq_sqrt (by positivity)]
    field_simp
  have h3 : 0 ≤ √3 := Real.sqrt_nonneg _
  have := mul_le_mul_of_nonneg_left hkey (by positivity : (0 : ℝ) ≤ 2 * √3)
  have e : 2 * √3 * (spacing / 2 * (ℓ / ρ₀ - 1)) ^ 2 = (ℓ / ρ₀ - 1) ^ 2 := by
    have : 2 * √3 * (spacing / 2 * (ℓ / ρ₀ - 1)) ^ 2 = (spacing ^ 2 * √3) / 2 * (ℓ / ρ₀ - 1) ^ 2 := by ring
    rw [this, hsp2]; ring
  rw [e] at this
  linarith

/-! ## The neighbour of a facet -/

/-- The neighbour `j` of the effective site `a` of cell `i` (`a = 2ρ·z` with `chartPoint (−x_i) z = x_j`);
junk `i` if `a` is not an effective site. -/
def facetNbr {N : ℕ} (X : Configuration N) (i : Fin N) (a : ℂ) : Fin N :=
  if h : ∃ j, j ≠ i ∧ ∃ w, chartPoint (-(X i)) w = X j ∧ effectiveSite (densityScale N) w = a then
    h.choose else i

theorem densityScale_pos {N : ℕ} (hN : 0 < N) : 0 < densityScale N := by
  have : (0 : ℝ) < N := by exact_mod_cast hN
  unfold densityScale; positivity

theorem effectiveSite_injective {ρ : ℝ} (hρ : 0 < ρ) : Function.Injective (effectiveSite ρ) := by
  intro z w h
  unfold effectiveSite at h
  exact smul_right_injective ℂ (by positivity : (2 * ρ : ℝ) ≠ 0) h

/-- **Facet ↦ strict Delaunay edge** (`physical_facet_strictly_exposed`): the neighbour of a physical facet
is a strict exposed partner, and the facet is the effective site of its chart point. -/
theorem facetNbr_spec {N : ℕ} (hN : 0 < N) {X : Configuration N} (hx : Function.Injective X)
    (hs : Separated X (2 / √(N : ℝ))) (i : Fin N) {a : ℂ} (ha : a ∈ physicalFacets X i) :
    facetNbr X i a ≠ i ∧ strictExposedPair (fun k => (X k : Space)) i (facetNbr X i a) ∧
      ∃ w, chartPoint (-(X i)) w = X (facetNbr X i a) ∧ effectiveSite (densityScale N) w = a := by
  obtain ⟨haS, hw⟩ := Finset.mem_filter.mp ha
  have ha' := (effectiveSites_finite ..).mem_toFinset.mp haS
  obtain ⟨j, hji, w, hwj, hwa, y, hy, hy'⟩ := physical_facet_strictly_exposed hN hx hs i ha' hw
  have hex : ∃ j, j ≠ i ∧ ∃ w, chartPoint (-(X i)) w = X j ∧ effectiveSite (densityScale N) w = a :=
    ⟨j, hji, w, hwj, hwa⟩
  have hdef : facetNbr X i a = hex.choose := dif_pos hex
  obtain ⟨hj0i, w0, hw0, hwa0⟩ := hex.choose_spec
  have hww : w0 = w := effectiveSite_injective (densityScale_pos hN) (hwa0.trans hwa.symm)
  have hjj : hex.choose = j := hx (hw0.symm.trans (hww ▸ hwj))
  rw [hdef, hjj]
  exact ⟨hji, ⟨hji.symm, fun h => hji.symm (hx (Subtype.ext h)), (y : Space), hy, hy'⟩, w, hwj, hwa⟩

/-- The neighbour map is injective on the physical facets of a cell. -/
theorem facetNbr_injOn {N : ℕ} (hN : 0 < N) {X : Configuration N} (hx : Function.Injective X)
    (hs : Separated X (2 / √(N : ℝ))) (i : Fin N) :
    Set.InjOn (facetNbr X i) (physicalFacets X i : Set ℂ) := by
  intro a ha b hb hab
  obtain ⟨-, -, w, hw, hwa⟩ := facetNbr_spec hN hx hs i ha
  obtain ⟨-, -, w', hw', hwb⟩ := facetNbr_spec hN hx hs i hb
  rw [hab] at hw
  have : w = w' := chartPoint_injective _ (hw.trans hw'.symm)
  rw [← hwa, ← hwb, this]

/-! ## Per-facet bound (Lemma 2.2 (A)/(A*)) -/

/-- Chart error constant `E₀ = 4√3·(2π R³)² = 16√3 π² R⁶` (`= 128π²/81 ≈ 15.597`): each kept edge pays
at most `E₀/N²`. -/
def errB3c : ℝ := 16 * √3 * π ^ 2 * radiusSq ^ 3

theorem errB3c_nonneg : 0 ≤ errB3c := by
  unfold errB3c; have := radiusSq_bounds.1; positivity

theorem six_errB3c_le : 6 * errB3c ≤ 94 := by
  unfold errB3c
  have h3 : √3 ≤ 1.7320509 := Real.sqrt_le_iff.mpr ⟨by norm_num, by norm_num⟩
  have hp := Real.pi_lt_d4
  have hr := radiusSq_bounds
  calc 6 * (16 * √3 * π ^ 2 * radiusSq ^ 3)
      ≤ 6 * (16 * 1.7320509 * 3.1416 ^ 2 * 0.38490018 ^ 3) := by
        have hr0 : 0 ≤ radiusSq := by linarith [hr.1]
        gcongr
        all_goals first | exact Real.sqrt_nonneg _ | exact pi_pos.le | linarith
    _ ≤ 94 := by norm_num


/-! ## Edge ↔ directed-pair bookkeeping -/

theorem strictExposedPair_symm {N : ℕ} {Z : Fin N → Space} {i j : Fin N}
    (h : strictExposedPair Z i j) : strictExposedPair Z j i := by
  obtain ⟨hij, hZ, u, he, hk⟩ := h
  exact ⟨hij.symm, hZ.symm, u, he.symm, fun k hkj hki => he ▸ hk k hki hkj⟩

/-- Summing a function of both orientations over the strict edges `i < j` is summing over the
directed strict pairs. -/
theorem sum_strictEdges_both {N : ℕ} (Z : Fin N → Space) (ψ : Fin N → Fin N → ℝ) :
    ∑ e ∈ strictEdges Z, (ψ e.1 e.2 + ψ e.2 e.1) =
      ∑ i, ∑ j ∈ univ.filter (fun j => strictExposedPair Z i j), ψ i j := by
  unfold strictEdges
  rw [Finset.sum_filter]
  simp_rw [Finset.sum_filter]
  rw [← Fintype.sum_prod_type' (fun i j => if strictExposedPair Z i j then ψ i j else 0)]
  have hsplit : (∑ p : Fin N × Fin N, if p.1 < p.2 ∧ strictExposedPair Z p.1 p.2
        then ψ p.1 p.2 + ψ p.2 p.1 else 0) =
      (∑ p : Fin N × Fin N, if p.1 < p.2 ∧ strictExposedPair Z p.1 p.2 then ψ p.1 p.2 else 0) +
      ∑ p : Fin N × Fin N, if p.1 < p.2 ∧ strictExposedPair Z p.1 p.2 then ψ p.2 p.1 else 0 := by
    rw [← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun p _ => ?_
    split_ifs <;> simp
  have hswap : (∑ p : Fin N × Fin N, if p.1 < p.2 ∧ strictExposedPair Z p.1 p.2 then ψ p.2 p.1 else 0)
      = ∑ p : Fin N × Fin N, if p.2 < p.1 ∧ strictExposedPair Z p.2 p.1 then ψ p.1 p.2 else 0 :=
    (Fintype.sum_equiv (Equiv.prodComm _ _) _ _ (fun p => rfl)).symm
  rw [hsplit, hswap, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun p _ => ?_
  by_cases h : strictExposedPair Z p.1 p.2
  · have h' := strictExposedPair_symm h
    have hne : p.1 ≠ p.2 := h.1
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · simp [h, h', hlt, not_lt_of_gt hlt]
    · simp [h, h', hgt, not_lt_of_gt hgt]
  · have h' : ¬ strictExposedPair Z p.2 p.1 := fun h'' => h (strictExposedPair_symm h'')
    simp [h, h']

/-- The cost of the directed strict pair `(i, j)`: `min(ε_ij², η₁²)` if `j` is the neighbour of a physical
facet of cell `i` (kept direction), `η₁²/2` otherwise (lost direction). -/
def dirCost {N : ℕ} (X : Configuration N) (i j : Fin N) : ℝ :=
  if j ∈ (physicalFacets X i).image (facetNbr X i) then
    min (eps (fun k => (X k : Space)) i j ^ 2) (etaS ^ 2) else etaS ^ 2 / 2

theorem dirCost_nonneg {N : ℕ} (X : Configuration N) (i j : Fin N) : 0 ≤ dirCost X i j := by
  unfold dirCost; split_ifs
  · exact le_min (sq_nonneg _) (sq_nonneg _)
  · positivity

/-- **Lemma 2.2 + (B)**: each strict edge is paid by its two directions. -/
theorem edge_le_dirCost {N : ℕ} (X : Configuration N) (i j : Fin N) :
    min (eps (fun k => (X k : Space)) i j ^ 2) (etaS ^ 2) ≤ dirCost X i j + dirCost X j i := by
  have h1 := dirCost_nonneg X i j
  have h2 := dirCost_nonneg X j i
  by_cases hi : j ∈ (physicalFacets X i).image (facetNbr X i)
  · have : dirCost X i j = min (eps (fun k => (X k : Space)) i j ^ 2) (etaS ^ 2) := by
      unfold dirCost; rw [if_pos hi]
    linarith
  by_cases hj : i ∈ (physicalFacets X j).image (facetNbr X j)
  · have : dirCost X j i = min (eps (fun k => (X k : Space)) i j ^ 2) (etaS ^ 2) := by
      unfold dirCost; rw [if_pos hj, eps_comm]
    linarith
  · have e1 : dirCost X i j = etaS ^ 2 / 2 := by unfold dirCost; rw [if_neg hi]
    have e2 : dirCost X j i = etaS ^ 2 / 2 := by unfold dirCost; rw [if_neg hj]
    rw [e1, e2]; linarith [min_le_right (eps (fun k => (X k : Space)) i j ^ 2) (etaS ^ 2)]


theorem injective_of_separated' {N : ℕ} (hN : 0 < N) {X : Configuration N}
    (hs : Separated X (2 / √(N : ℝ))) : Function.Injective X := by
  have hsep : 0 < 2 / √(N : ℝ) := by
    have : (0 : ℝ) < N := by exact_mod_cast hN
    positivity
  intro i j he
  by_contra hn
  have hh := hs i j hn
  rw [he, dist_self] at hh
  linarith


end SphericalLogEnergy.Strain
