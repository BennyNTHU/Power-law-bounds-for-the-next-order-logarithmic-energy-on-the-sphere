import Mathlib
import PerBoxGainProof.Statement.PerBoxGain
import LocalSectorCurvature
import LocalSectorCurvatureShared

/-!
# K6: quadratic per-box margins around `p*` → gain constant `K ≈ 40` (conditional interface)

Owner decision 2026-12-10 (night), tree node K6 (`tasks/E-in/K6-localbox.md`, box-trial plan
`~/audit/box-trial/plan/k6.md`). K4 (`Paper2.PerBoxGain`) replaced the uniform H1 floor by per-box floors,
but it is limited below by `K_loc = 4√3/0.0018 ≈ 3849` (Chandler's isotropic `localBox` quadratic) and, just
outside `localBox`, by boxes whose margin is genuinely tiny (`f ≈ 10⁻¹⁰…10⁻⁸` next to the minimiser `p*`).
This file removes both limits.

## 1. `localBox`: a sharper quadratic in `d` from Chandler's own certificate (proved here, no new numerics)
Chandler's `local_sector_quadratic` gives `0.0018·(x² + y² + z²) ≤ f` (`x = d − d_*`, `y = m`, `z = w − π/6`),
limited by the weak `m`, `w` curvatures (`≈ 0.01`). Only the `d`-direction is needed for the gain. Replaying his
segment argument with the same certified Hessian bounds (`ReferenceHessianBounds`: `H_xx ≥ 1.1476`,
`H_yy ≥ 0.01012`, `H_zz ≥ 0.01097`, `|H_xy| ≤ 0.00281`, `|H_xz| ≤ 0.060`, `|H_yz| ≤ 0.00129`) and minimising
over `(y, z)` (weights `1, 5.7, 5.5`; the exact Schur bound is `0.8097`) gives
* `local_sector_dquad` : on `localBox`, `0.4·(d − d_*)² ≤ exactMargin d m w`.
Hence the `localBox` branch needs only `K ≥ K_loc' = 4√3/0.4 ≈ 17.32` (`Klocq_le`).

## 2. Off `localBox`: per-box floors and quadratics (to be proved by box-trial)
* `GainClaim K b` : pointwise on `b`, `min(4√3(d − d_*)², 1/400) ≤ K·(finiteAction − 1.9·10⁻¹³)`. Join-friendly
  (`gainClaim_of_cover`): box-trial may prove it on sub-boxes. `PerBoxGainStatement K` : on every numerical leaf
  of `Archive.branch1`. This is all the B3c chain needs off `localBox` (`margin_gainQ`).
* `QuadClaim fl κ τ b` : `fl ≤ finiteAction` and `κ·(d − dq)² − τ ≤ finiteAction` on `b`, with the rational centre
  `dq = 0.537284965911771` (`|d_* − dq| ≤ 10⁻¹⁵`, `inradius_near_dq`). `τ` is a slack (may be negative) so the
  Taylor route can stop at the precision of the floor; `κ = τ = 0` is the pure floor (K4).
* `leafOK fl κ τ K b` (decidable): the floor pays (`boxNeedDQ b ≤ K(fl − e)`, `boxNeedDQ` sharper than K4's
  `boxNeedQ` next to `d_*`) or the quadratic pays (`κ > 0`, `c₁ ≤ Kκ`, `c₁(τ + fl) + κ(A + K·e) ≤ Kκ·fl`;
  `c₁ = 6.9351315 ≥ 4√3(1 + 10⁻³)`, `A = 7·10⁻²⁷`, `e = 1.9·10⁻¹³`).
* `gainClaim_of_quad` : `QuadClaim fl κ τ b` + `leafOK fl κ τ K b` ⇒ `GainClaim K b` (the per-(sub)box certificate
  lemma; box-trial copies it verbatim, `~/audit/box-trial/k6/GainK6.lean`).
* `PerBoxQuadStatement fl κ τ` (the requested per-leaf form) + `quadAdmitsQ … = true` ⇒ `PerBoxGainStatement K`
  (`perBoxGain_of_quad`); with `fl > 10⁻¹⁰` it implies H1 (`certificate_of_perBoxQuad`). K4's floors also give it
  (`perBoxGain_of_floor`).
* `margin_gainQ` / `sectorMargin_gainQ` : `gainQ K ≤ f` (`gainQ = 0.4(d − d_*)²` on `localBox`,
  `min(4√3(d − d_*)², η₁²)/K` off it); `facet_edge_boundQ` (Lemma 2.2 (A*)) needs only `K_loc' ≤ K`;
  `edgeStrain_le_energyQ(_chandler)` is the B3c chain; `edgeStrain_le_energy_K40` the target instance `K = 40`.

Standard axioms only, no `sorry`. Section 1 is unconditional (Chandler's certificate only); everything off `localBox`
is conditional on the `Prop` `PerBoxGainStatement K` (or `PerBoxQuadStatement` + `quadAdmitsQ`).
-/

noncomputable section

open Finset Real Set
open scoped Classical RealInnerProductSpace

/-! ## 1. The `localBox` quadratic in `d` -/

namespace SectorJet.QuadD
open SphericalLogEnergy.Sector

/-- Chandler's certified Hessian bounds control the `d`-direction with curvature `0.8`. -/
theorem reference_curvature_d {H : Symmetric3 ℝ} (h : ReferenceHessianBounds H) (x y z : ℝ) :
    0.8 * x ^ 2 ≤ H.eval x y z := by
  have hxy := weighted_cross_nonneg H.xy x y 1 (by norm_num)
  have hxz := weighted_cross_nonneg H.xz x z (1 / 5.7) (by norm_num)
  have hyz := weighted_cross_nonneg H.yz y z (1 / 5.5) (by norm_num)
  have hx2 := sq_nonneg x; have hy2 := sq_nonneg y; have hz2 := sq_nonneg z
  have a1 := mul_le_mul_of_nonneg_right h.xy (add_nonneg hx2 hy2)
  have a2 := mul_le_mul_of_nonneg_right h.xz (add_nonneg (mul_nonneg (by norm_num : (0:ℝ) ≤ 5.7) hx2)
    (div_nonneg hz2 (by norm_num : (0:ℝ) ≤ 5.7)))
  have a3 := mul_le_mul_of_nonneg_right h.yz (add_nonneg (mul_nonneg (by norm_num : (0:ℝ) ≤ 5.5) hy2)
    (div_nonneg hz2 (by norm_num : (0:ℝ) ≤ 5.5)))
  have b1 := mul_le_mul_of_nonneg_right h.xx hx2
  have b2 := mul_le_mul_of_nonneg_right h.yy hy2
  have b3 := mul_le_mul_of_nonneg_right h.zz hz2
  have e1 : x ^ 2 / (1 / 5.7) + 1 / 5.7 * z ^ 2 = 5.7 * x ^ 2 + z ^ 2 / 5.7 := by ring
  have e2 : y ^ 2 / (1 / 5.5) + 1 / 5.5 * z ^ 2 = 5.5 * y ^ 2 + z ^ 2 / 5.5 := by ring
  rw [e1] at hxz; rw [e2] at hyz
  simp only [div_one, one_mul] at hxy
  unfold Symmetric3.eval
  nlinarith

/-- Segment lemma (copy of Chandler's `reference_segment_lower` with the `d`-only conclusion). -/
theorem reference_segment_lower_d {f : ℝ → ℝ} {x y z : ℝ}
    (hsmooth : ∀ t ∈ Icc (0:ℝ) 1, ContDiffAt ℝ 2 f t)
    (h₀ : f 0 = 0) (hs : deriv f 0 = 0)
    (hH : ∀ t ∈ Ioo (0:ℝ) 1, ∃ H, ReferenceHessianBounds H ∧ deriv (deriv f) t = H.eval x y z) :
    0.4 * x ^ 2 ≤ f 1 := by
  have h := quadraticLower_of_secondDerivative f 0 1 (0.8 * x ^ 2)
    (by simpa using hsmooth) (by
      intro t ht
      obtain ⟨H, h, e⟩ := hH t (by simpa using ht)
      rw [e]
      exact reference_curvature_d h ..)
  rw [h₀, hs] at h
  linarith

end SectorJet.QuadD

namespace SectorJet
open Smale7 Smale7.C07 SphericalLogEnergy.Sector SphericalLogEnergy.Triangular Real

open private along_ray corrected_matrix from LocalSectorCurvatureTransfer

/-- Copy of Chandler's `exact_local_quadratic` with the `d`-only segment lemma. -/
theorem exact_local_dquad {d m w : ℝ} (hb : localBox.Contains d m w)
    (hfinite : ∀ p : Parameters3, localBox.Contains (p 0) (p 1) (p 2) → LocalFiniteBounds (finiteHessian p))
    (hsmooth : ∀ t ∈ Icc (0:ℝ) 1, ContDiffAt ℝ 2 (rayMargin (d-inradius) m (w-π/6)) t)
    (herror : ∀ t ∈ Ioo (0:ℝ) 1,
      let F := finiteHessian (rayPoint (d-inradius) m (w-π/6) t)
      ∃ H : SphericalLogEnergy.Sector.Symmetric3 ℝ,
        |H.xx-F.xx| ≤ 0.0000005 ∧ |H.yy-F.yy| ≤ 0.0000005 ∧ |H.zz-F.zz| ≤ 0.0000005 ∧
        |H.xy-F.xy| ≤ 0.0000005 ∧ |H.xz-F.xz| ≤ 0.0000005 ∧ |H.yz-F.yz| ≤ 0.0000005 ∧
        deriv (deriv (rayMargin (d-inradius) m (w-π/6))) t = H.eval (d-inradius) m (w-π/6)) :
    0.4 * (d - inradius) ^ 2 ≤ exactMargin d m w := by
  have h := QuadD.reference_segment_lower_d (f := rayMargin (d-inradius) m (w-π/6)) hsmooth
    (by simpa [rayMargin] using reference_exact_margin)
    (reference_exact_margin_stationary (d-inradius) m (w-π/6)).deriv (x := d-inradius) (y := m) (z := w-π/6)
  have hc := h (by
    intro t ht
    obtain ⟨H,a,b,c,e,f,g,hd⟩ := herror t ht
    exact ⟨H,referenceBounds_of_localFiniteBounds (hfinite _ (ray_mem hb ⟨ht.1.le,ht.2.le⟩)) a b c e f g,hd⟩)
  simpa [rayMargin] using hc

/-- Copy of Chandler's `local_quadratic_of_directional_error` with the `d`-only conclusion. -/
theorem local_dquad_of_directional_error
    (hf : ∀ p : Parameters3,localBox.Contains (p 0) (p 1) (p 2) → LocalFiniteBounds (finiteHessian p))
    (he : LocalDirectionalError) {d m w : ℝ} (hb : localBox.Contains d m w) :
    0.4 * (d - inradius) ^ 2 ≤ exactMargin d m w := by
  let x := d-inradius
  let z := w-π/6
  let F := fun r => finiteValue (rayPoint x m z r)
  let E := fun r => rayMargin x m z r-F r
  have box (t : ℝ) (ht : t∈Icc (0:ℝ) 1) := along_ray he (ray_mem hb ht)
  have total : rayMargin x m z=F+E := by funext r; dsimp [F,E]; ring
  apply exact_local_dquad hb hf
  · intro t ht
    have b := box t ht
    change ContDiffAt ℝ 2 (rayMargin x m z) t
    rw [total]; exact b.1.add b.2.1
  · intro t ht
    have b := box t ⟨ht.1.le,ht.2.le⟩
    have em := corrected_matrix (finiteHessian (rayPoint x m z t)) x m z (deriv (deriv E) t) b.2.2.1
    obtain ⟨H,xx,yy,zz,xy,xz,yz,eq⟩ := em
    refine ⟨H,xx,yy,zz,xy,xz,yz,?_⟩
    have add := iteratedDeriv_add (n:=2) (f:=F) (g:=E) b.1 b.2.1
    change deriv (deriv (rayMargin x m z)) t=_
    rw [total]
    have second (g : ℝ → ℝ) : iteratedDeriv 2 g=deriv (deriv g) := by
      calc
        iteratedDeriv 2 g=deriv (iteratedDeriv 1 g) := iteratedDeriv_succ
        _=deriv (deriv g) := by rw [iteratedDeriv_one]
    simp only [second] at add
    have actual : deriv (deriv F) t=(sectorMatrix (finiteHessian (rayPoint x m z t))).eval x m z := b.2.2.2
    rw [add,actual]; exact eq

/-- **`localBox` quadratic in `d`** (Chandler's certificate, no new numerics):
`0.4·(d − d_*)² ≤ exactMargin d m w` on `localBox`. -/
theorem local_sector_dquad {d m w : ℝ} (hb : localBox.Contains d m w) :
    0.4 * (d - inradius) ^ 2 ≤ exactMargin d m w :=
  local_dquad_of_directional_error (fun p hp => (SharedHessian.four_local_leaves p hp).2)
    (fun {a b c} hp x y z => physical_directional_error (d:=a) (m:=b) (w:=c) hp x y z) hb

end SectorJet


/-! ## 2. Per-box floors and quadratics off `localBox` -/

namespace SphericalLogEnergy.QuadGain

open SphericalLogEnergy SphericalLogEnergy.Sector SphericalLogEnergy.Triangular SectorJet
open SphericalLogEnergy.Strain SphericalLogEnergy.PerBoxGain

/-! ### The pointwise gain claim (join-friendly target for box-trial) -/

/-- **Gain claim on a box** `b` for `K`: `min(4√3(d − d_*)², η₁²) ≤ K·(finiteAction − 1.9·10⁻¹³)` on `b`.
Pointwise, so it passes to unions of sub-boxes for free (`gainClaim_join`). -/
def GainClaim (K : ℝ) (b : Box) : Prop :=
  ∀ d m w : ℝ, b.Contains d m w →
    min (4 * √3 * (d - inradius) ^ 2) (1 / 400) ≤ K * (latticeModel.finiteAction d m w - 19 / 10 ^ 14)

/-- **Per-box gain statement** (to be proved by box-trial, leaf by leaf, possibly via sub-boxes). -/
def PerBoxGainStatement (K : ℝ) : Prop :=
  numericalClaims (fun _ b => GainClaim K b) Archive.branch1


/-! ### Per-(sub)box floors and quadratics → gain claim -/


/-! ### B3a with the gain statement -/

/-- The per-facet gain for `K`: `0.4(d − d_*)²` in `localBox`, `min(4√3(d − d_*)², η₁²)/K` off it. -/
def gainQ (K d m w : ℝ) : ℝ :=
  if localBox.Contains d m w then 0.4 * (d - inradius) ^ 2
  else min (4 * √3 * (d - inradius) ^ 2) (etaS ^ 2) / K

/-- **Quadratic per-box B3a, pointwise**: `gainQ K ≤ f` on the admissible domain. -/
theorem margin_gainQ {K : ℝ} (hG : PerBoxGainStatement K) (hK0 : 0 < K) {d m w : ℝ} (ha : Admissible d m w) :
    gainQ K d m w ≤ exactMargin d m w := by
  unfold gainQ
  split_ifs with hb
  · exact local_sector_dquad hb
  · rcases Archive.cover ha with hl | ⟨n, b, hleaf, hbox⟩
    · exact (hb hl).elim
    · have hc := claim_of_member hleaf hG d m w hbox
      have hM := exactMargin_lower_of_finite_lower ha (le_refl (latticeModel.finiteAction d m w))
      rw [div_le_iff₀ hK0]
      have e : etaS ^ 2 = 1 / 400 := by unfold etaS; norm_num
      rw [e]
      have : K * (latticeModel.finiteAction d m w - 19 / 10 ^ 14) ≤ K * exactMargin d m w :=
        mul_le_mul_of_nonneg_left (by linarith) hK0.le
      linarith

/-- The gain of the physical facet `a` of cell `i`. -/
def facetGainQ (K : ℝ) {N : ℕ} (X : Configuration N) (i : Fin N) (a : ℂ) : ℝ :=
  gainQ K (‖a‖ / 2) |facetMid (↑(siteSet X i (densityScale N))) clipRadius a|
    (facetWidth (↑(siteSet X i (densityScale N))) clipRadius a)

/-- **Quadratic per-box B3a, per facet**: `facetGainQ ≤ sectorMargin`. -/
theorem sectorMargin_gainQ {K : ℝ} (hG : PerBoxGainStatement K) (hK0 : 0 < K) {N : ℕ} (hN : 0 < N) {X : Configuration N}
    (hs : Separated X (2 / √(N : ℝ))) (i : Fin N) {a : ℂ} (ha : a ∈ physicalFacets X i) :
    facetGainQ K X i a ≤ KeptMargin.sectorMargin X i a := by
  have h := KeptMargin.sectorMargin_admissible hN hs i ha
  dsimp only at h
  obtain ⟨had, heq⟩ := h
  rw [heq]
  exact margin_gainQ hG hK0 had

/-! ### Lemma 2.2 (A*) with the new `localBox` constant -/

/-- `K_loc' = 4√3/0.4 ≈ 17.32`: the `localBox` branch needs `K ≥ K_loc'` (was `3849`). -/
def Klocq : ℝ := 4 * √3 / 0.4

theorem Klocq_pos : 0 < Klocq := by unfold Klocq; positivity

theorem Klocq_le : Klocq ≤ 17.33 := by
  have : √3 ≤ 1.7321 := Real.sqrt_le_iff.mpr ⟨by norm_num, by norm_num⟩
  unfold Klocq; rw [div_le_iff₀ (by norm_num)]; linarith

/-- **Lemma 2.2 (A*) per kept facet** (no H1): for `K ≥ K_loc'`,
`min(ε_ij², η₁²) ≤ K·facetGainQ(i, a) + E₀/N²`. -/
theorem facet_edge_boundQ {K : ℝ} (hK : Klocq ≤ K) {N : ℕ} (hN : 0 < N) {X : Configuration N}
    (hx : Function.Injective X) (hs : Separated X (2 / √(N : ℝ))) (i : Fin N) {a : ℂ}
    (ha : a ∈ physicalFacets X i) :
    min (eps (fun k => (X k : Space)) i (facetNbr X i a) ^ 2) (etaS ^ 2) ≤
      K * facetGainQ K X i a + errB3c / (N : ℝ) ^ 2 := by
  have hcore := eps_sq_le hN hx hs i ha
  have hK0 : 0 < K := Klocq_pos.trans_le hK
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have he : 0 ≤ errB3c / (N : ℝ) ^ 2 := div_nonneg errB3c_nonneg (by positivity)
  unfold facetGainQ gainQ
  split_ifs with hbox
  · have hu := sq_nonneg (‖a‖ / 2 - inradius)
    have h1 : 4 * √3 * (‖a‖ / 2 - inradius) ^ 2 ≤ K * (0.4 * (‖a‖ / 2 - inradius) ^ 2) := by
      have h2 : 4 * √3 ≤ 0.4 * K := by
        have := hK; unfold Klocq at this; rw [div_le_iff₀ (by norm_num)] at this; linarith
      nlinarith
    refine (min_le_left _ _).trans ?_
    linarith
  · rw [mul_div_cancel₀ _ hK0.ne']
    exact min_le_min_add hcore he

/-! ### The B3c chain with `K` -/

/-- Per-cell bound (copy of `PerBoxGain.cell_dirCost_leK`). -/
theorem cell_dirCost_leQ {K : ℝ} (hK : Klocq ≤ K) {N : ℕ} (hN : 0 < N) {X : Configuration N}
    (hx : Function.Injective X) (hs : Separated X (2 / √(N : ℝ))) (i : Fin N) :
    ∑ j ∈ univ.filter (fun j => strictExposedPair (fun k => (X k : Space)) i j), dirCost X i j ≤
      K * ∑ a ∈ physicalFacets X i, facetGainQ K X i a
        + ((physicalFacets X i).card : ℝ) * (errB3c / (N : ℝ) ^ 2)
        + etaS ^ 2 / 2 * ((RouteAExt.delaunayDeg (fun k => (X k : Space)) i : ℝ)
            - (physicalFacets X i).card) := by
  set nb := univ.filter (fun j => strictExposedPair (fun k => (X k : Space)) i j) with hnb
  set Kset := (physicalFacets X i).image (facetNbr X i) with hKset
  have hsub : Kset ⊆ nb := by
    intro j hj
    obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hj
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, (facetNbr_spec hN hx hs i ha).2.1⟩
  have hinj := facetNbr_injOn hN hx hs i
  have hKcard : Kset.card = (physicalFacets X i).card := Finset.card_image_of_injOn hinj
  have hdeg : RouteAExt.delaunayDeg (fun k => (X k : Space)) i = nb.card := rfl
  unfold dirCost
  rw [Finset.sum_ite, Finset.filter_mem_eq_inter, Finset.inter_eq_right.mpr hsub, Finset.sum_const,
    nsmul_eq_mul]
  have hcard := Finset.card_filter_add_card_filter_not (s := nb) (fun j => j ∈ Kset)
  rw [Finset.filter_mem_eq_inter, Finset.inter_eq_right.mpr hsub, hKcard] at hcard
  have hcard' : ((nb.filter fun j => j ∉ Kset).card : ℝ) =
      (RouteAExt.delaunayDeg (fun k => (X k : Space)) i : ℝ) - (physicalFacets X i).card := by
    rw [hdeg, ← hcard]; push_cast; ring
  rw [hcard', hKset, Finset.sum_image hinj]
  have hb : ∑ a ∈ physicalFacets X i, min (eps (fun k => (X k : Space)) i (facetNbr X i a) ^ 2) (etaS ^ 2)
      ≤ ∑ a ∈ physicalFacets X i, (K * facetGainQ K X i a + errB3c / (N : ℝ) ^ 2) :=
    Finset.sum_le_sum fun a ha => facet_edge_boundQ hK hN hx hs i ha
  rw [Finset.sum_add_distrib, Finset.sum_const, nsmul_eq_mul, ← Finset.mul_sum] at hb
  linarith

/-- **B3c with quadratic per-box gain** (H1-free). -/
theorem edgeStrainLeGainQ {K : ℝ} (hK : Klocq ≤ K) (N : ℕ) (hN : 4 ≤ N) (X : Configuration N)
    (hs : Separated X (2 / √(N : ℝ))) :
    Ss (fun i => (X i : Space)) + etaS ^ 2 * Ndiag (fun i => (X i : Space)) ≤
      K * ∑ i, ∑ a ∈ physicalFacets X i, facetGainQ K X i a
        + etaS ^ 2 / 2 * KeptMargin.lostFacets X + 94 / N := by
  have hN0 : 0 < N := by omega
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN0
  have hx := injective_of_separated' hN0 hs
  set Z : Fin N → Space := fun k => (X k : Space) with hZ
  have h1 : Ss Z ≤ ∑ i, ∑ j ∈ univ.filter (fun j => strictExposedPair Z i j), dirCost X i j := by
    rw [← sum_strictEdges_both Z (dirCost X)]
    exact Finset.sum_le_sum fun e _ => edge_le_dirCost X e.1 e.2
  have h2 := Finset.sum_le_sum fun i (_ : i ∈ (univ : Finset (Fin N))) => cell_dirCost_leQ hK hN0 hx hs i
  simp only [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.sum_mul, Finset.sum_sub_distrib] at h2
  have hm : (∑ i, ((physicalFacets X i).card : ℝ)) ≤ 6 * N := by
    have := physical_facet_count (by omega : 3 ≤ N) hx hs
    have h' : ((∑ i, (physicalFacets X i).card : ℕ) : ℝ) ≤ ((6 * N - 12 : ℕ) : ℝ) := by exact_mod_cast this
    rw [Nat.cast_sub (by omega)] at h'
    push_cast at h'
    linarith
  have hE : (∑ i, ((physicalFacets X i).card : ℝ)) * (errB3c / (N : ℝ) ^ 2) ≤ 94 / N := by
    have he0 := errB3c_nonneg
    calc (∑ i, ((physicalFacets X i).card : ℝ)) * (errB3c / (N : ℝ) ^ 2)
        ≤ 6 * N * (errB3c / (N : ℝ) ^ 2) := by gcongr
      _ = 6 * errB3c / N := by field_simp
      _ ≤ 94 / N := by gcongr; exact six_errB3c_le
  unfold Ndiag KeptMargin.lostFacets
  linarith

/-- **Quadratic per-box `edgeStrain_le_energy`** (per-box data + B3b): for a minimiser,
`S̃_s + η₁²·Ndiag ≤ K·(minimumEnergy N − baseline N + C₀) + 94/N`. -/
theorem edgeStrain_le_energyQ {K C₀ : ℝ} (hG : PerBoxGainStatement K) (hKl : Klocq ≤ K) (hkept : KeptBound C₀) {N : ℕ} (hN : 4 ≤ N)
    {X : Configuration N} (hm : IsMinimizer X) :
    Ss (fun i => (X i : Space)) + etaS ^ 2 * Ndiag (fun i => (X i : Space)) ≤
      K * (minimumEnergy N - baseline N + C₀) + 94 / N := by
  have hK0 : 0 < K := Klocq_pos.trans_le hKl
  have hs := KeptMargin.separated_of_minimizer (by omega) hm
  have hG0 := edgeStrainLeGainQ hKl N hN X hs
  have hg : ∑ i, ∑ a ∈ physicalFacets X i, facetGainQ K X i a ≤ KeptMargin.marginSum X :=
    Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun _ ha =>
      sectorMargin_gainQ hG hK0 (by omega) hs i ha
  have hE := hkept N (by omega) X hm
  have hL := KeptMargin.lostFacets_nonneg (by omega) hm.1 hs
  obtain ⟨-, -, hγ⟩ := KeptMargin.coefficient_bounds
  have hKl' : etaS ^ 2 / 2 ≤ K * (-facetCoefficient) := by
    have h1 : etaS ^ 2 / 2 ≤ Klocq * (11 / 10000) := by
      have : (1 : ℝ) ≤ √3 := Real.le_sqrt_of_sq_le (by norm_num)
      unfold Klocq etaS; rw [div_mul_eq_mul_div, le_div_iff₀ (by norm_num)]; nlinarith
    have h2 : Klocq * (11 / 10000) ≤ K * (-facetCoefficient) :=
      mul_le_mul hKl hγ (by norm_num) hK0.le
    linarith
  have h1 := mul_le_mul_of_nonneg_left (hg.trans (by linarith : KeptMargin.marginSum X ≤
    minimumEnergy N - baseline N + C₀ - (-facetCoefficient) * KeptMargin.lostFacets X)) hK0.le
  nlinarith


end SphericalLogEnergy.QuadGain
