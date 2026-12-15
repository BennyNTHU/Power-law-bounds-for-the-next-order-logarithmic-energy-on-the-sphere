import Mathlib
import LowerBound.S3Caps
import LowerBound.S3Cnt
import LowerBound.S3Fan
import LowerBound.B3cEdge
import UpperBound.RBCovUncond
import HullGeometry.RouteAFinal
import Foundations.ChandlerBridge
import UpperBound.RBUpperAssembly

/-!
# N11 `S3Main`: Theorem 5.1 (S3) and the L3 assembly `D_N ≥ c·N^{1/3} − C`

Tree L3-lean, wave 3 (`tasks/E-in/S3-lean-blueprint.md` §1.2–1.3, §2 N11; FIX-A of
`tasks/E-in/W0-review.md` §2.2; notes `tasks/E-in/W3-main-lean.md`).

* `stilde_le_edge` / `stildeLeEdge_holds : StildeLeEdgeStatement` — `S̃ ≤ 2(S̃_s + η₁²·Ndiag)` under
  `HullConfig` (Lemma 2.0 per triangle, each `T`-edge in exactly two triangles `card_edge_tri`, `T`-edges are
  strict pairs of the generic rescaling `generic_tri_edge`, strict pairs of `Z` persist `GoodRescale`,
  Euler `delaunay_euler` for the rescaling). No hypothesis.
* `strain_lower_core` — Theorem 5.1 for fixed `N`: caps (N5) at `R = λρ₀^{1/3}`, Cnt (N4) if `2M > #Y`,
  otherwise N10 on the defect-free caps, disjoint `capTris`; `S̃ ≥ cGeom·N^{1/3}`.
* `strainLowerGeom_holds : StrainLowerGeomStatement (cGeom λ c6 c3)`,
  `strainLowerMinimiser_holds`, `s3Target_holds`, `strainLowerEdge_holds` — all under the hypothesis
  `EgregiumStatement cA1 c6 c3` (N10, positive constants), any `λ > 0`;
  `cGeom λ c6 c3 = min(η₁²/6, min(c6λ⁶, c3λ³)/2)/(10λ²)`. Asymptotics: `rhoN_le_sN` (`2ρ_N = o(ρ₀^{1/3})`),
  `sN_small`, `cbrt_mul_sN_sq_le` (`N^{1/3}ρ₀^{2/3} ≤ 5/2`). Minimisers via `RBCov.cov_uncond 1` and
  `RouteAFinal.adm_min_of_isMinimizer`, `hpos` via `pos_of_cover`.
* L3 assembly: `dN_lower_of_edge` (H1; `B3cEdge.edgeStrain_le_energy` = `edgeStrainLeGain_holds` +
  `KeptMargin.minimumEnergy_gain`), `dN_lower_L3`:
  `OriginalNumericalCertificate → EgregiumStatement cA1 c6 c3 → ∀ᶠ N, cL3·N^{1/3} − 124 ≤ V*_N − A_N`,
  `cL3 = cGeom/(4K)`, `K = Kgain = η₁²/η_Ch`. `D_N = V*_N − A_N` as in `Paper2.paper2_milestone`.

* Explicit thresholds (K1, `tasks/E-in/K1-lean.md`): `strainLowerGeom_at`, `strainLowerEdge_at`, `dN_lower_at`
  (fixed `N`), `cov_explicit` (covering radius `m ρ_N` once `(m⁴ − 1) log N > 24`; `abs_CBHS_le`),
  `log_cube_div_le`, and **`dN_lower_L3_explicit_of`**: closed-form conditions on a literal `N₀` give
  `∀ N ≥ N₀, cL3·N^{1/3} − 124 ≤ D_N`. The additive constant is K2b's `124` (`KeptMarginTight3`).

The only open input is N10 (`EgregiumStatement`), taken as a hypothesis. Standard axioms only.
-/

noncomputable section

open Finset Real Filter
open scoped Classical RealInnerProductSpace

namespace SphericalLogEnergy.Strain

open Smale7.ErrorControl.RouteAGL (triAt MemT region surfTri genericRescale)

/-! ## Interface `Stilde_le_edge` -/

/-- Truncated squared strain of a pair. -/
def mE {N : ℕ} (Z : Fin N → Space) (j k : Fin N) : ℝ := min (eps Z j k ^ 2) (etaS ^ 2)

theorem mE_comm {N : ℕ} (Z : Fin N → Space) (j k : Fin N) : mE Z j k = mE Z k j := by
  unfold mE; rw [eps_comm]


theorem mE_le {N : ℕ} (Z : Fin N → Space) (j k : Fin N) : mE Z j k ≤ etaS ^ 2 := min_le_right _ _

/-- Strict pairs of `Z` persist in the generic rescaling (`GoodRescale`). -/
theorem strict_generic {N : ℕ} {Z : Fin N → Space} (hZ : ∀ i, ‖Z i‖ = 1)
    (hinj : Function.Injective Z) (hpos : ∀ v : Space, v ≠ 0 → ∃ m, 0 < ⟪v, Z m⟫) {i j : Fin N}
    (h : strictExposedPair Z i j) :
    Smale7.ErrorControl.ChandlerSpec.strictExposedPair (genericRescale Z) i j := by
  obtain ⟨y, hy, he⟩ := Smale7.ErrorControl.RouteAGL.genericRescale_spec
    (Smale7.ErrorControl.RouteAGL.exists_goodRescale hZ hinj hpos)
  rw [he]; exact hy.2.2.1 i j h

/-- Lemma 2.0 for one triangle: `min(|ε_t|², η₁²) ≤ ½ Σ_{j ≠ k ∈ t} min(ε_jk², η₁²)`. -/
theorem tri_le_pairs {N : ℕ} (Z : Fin N → Space) {t : Fin N × Fin N × Fin N} (ht : t ∈ T Z) :
    min (triSq Z t) (etaS ^ 2) ≤
      (1 / 2) * ∑ j, ∑ k, (if MemT j t ∧ MemT k t ∧ k ≠ j then mE Z j k else 0) := by
  obtain ⟨h1, h2, -⟩ := Smale7.ErrorControl.RouteAGL.mem_surfTri.mp ht
  have h0 := min_sum_le_sum_min (sq_nonneg (eps Z t.1 t.2.1)) (sq_nonneg (eps Z t.2.1 t.2.2))
    (sq_nonneg (eps Z t.1 t.2.2)) (sq_nonneg etaS)
  have e : ∀ j, (∑ k, (if MemT j t ∧ MemT k t ∧ k ≠ j then mE Z j k else 0)) =
      if MemT j t then (∑ k, if MemT k t then (if k ≠ j then mE Z j k else 0) else 0) else 0 := by
    intro j
    by_cases hj : MemT j t
    · rw [if_pos hj]
      refine Finset.sum_congr rfl fun k _ => ?_
      by_cases hk : MemT k t <;> by_cases hkj : k ≠ j <;> simp [hj, hk, hkj]
    · rw [if_neg hj]; simp [hj]
  simp_rw [e]
  rw [Smale7.ErrorControl.RouteAGL.sum_memT h1 h2]
  simp_rw [Smale7.ErrorControl.RouteAGL.sum_memT h1 h2]
  have hxy := h1.ne
  have hyz := h2.ne
  have hxz := (h1.trans h2).ne
  simp only [ne_eq, not_true_eq_false, if_false, hxy, hyz, hxz, hxy.symm, hyz.symm, hxz.symm,
    not_false_eq_true, if_true, zero_add, add_zero]
  rw [mE_comm Z t.2.1 t.1, mE_comm Z t.2.2 t.1, mE_comm Z t.2.2 t.2.1]
  unfold triSq at h0 ⊢
  unfold mE
  linarith

/-- **Interface `Stilde_le_edge`** (L-Eg/B1-link Lemma 2.0 + diagonals): `S̃ ≤ 2(S̃_s + η₁²·Ndiag)`. -/
theorem stilde_le_edge {N : ℕ} {Z : Fin N → Space} (hZc : HullConfig Z) :
    Stilde Z ≤ 2 * (Ss Z + etaS ^ 2 * Ndiag Z) := by
  obtain ⟨hN, hZ, hinj, hpos⟩ := hZc
  set G := genericRescale Z with hG
  -- Lemma 2.0 triangle by triangle
  have s1 : Stilde Z ≤ (1 / 2) * ∑ t ∈ T Z, ∑ j, ∑ k,
      (if MemT j t ∧ MemT k t ∧ k ≠ j then mE Z j k else 0) := by
    unfold Stilde Str; rw [Finset.mul_sum]
    exact Finset.sum_le_sum fun t ht => tri_le_pairs Z ht
  -- each edge of `T` lies in exactly two triangles; edges of `T` are strict pairs of `G`
  have s2 : ∑ t ∈ T Z, ∑ j, ∑ k, (if MemT j t ∧ MemT k t ∧ k ≠ j then mE Z j k else 0)
      = ∑ j, ∑ k, (if Smale7.ErrorControl.ChandlerSpec.strictExposedPair G j k
          then 2 * mE Z j k else 0) := by
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [← Finset.sum_filter, Finset.sum_const, nsmul_eq_mul]
    by_cases hp : Smale7.ErrorControl.ChandlerSpec.strictExposedPair G j k
    · have hjk : j ≠ k := hp.1
      have e : (T Z).filter (fun t => MemT j t ∧ MemT k t ∧ k ≠ j) =
          (surfTri Z).filter (fun t => MemT j t ∧ MemT k t) := by
        ext t; simp [hjk.symm]
      rw [e, Smale7.ErrorControl.RouteAGL.card_edge_tri hZ hinj hpos hN hp, if_pos hp]
      norm_num
    · have e : (T Z).filter (fun t => MemT j t ∧ MemT k t ∧ k ≠ j) = ∅ := by
        refine Finset.filter_eq_empty_iff.mpr fun t ht ⟨hj, hk, hkj⟩ => hp ?_
        obtain ⟨w, hw, -⟩ := Smale7.ErrorControl.RouteAGL.pair_of_memT ht hj hk (Ne.symm hkj)
        exact Smale7.ErrorControl.RouteAGL.generic_tri_edge hZ hinj hpos
          (Smale7.ErrorControl.RouteAGL.has4_fin hN) hw
      rw [e, if_neg hp]; simp
  -- split the strict pairs of `G` into strict pairs of `Z` and the rest
  set FG : Fin N → Finset (Fin N) := fun j =>
    univ.filter fun k => Smale7.ErrorControl.ChandlerSpec.strictExposedPair G j k with hFG
  set FZ : Fin N → Finset (Fin N) := fun j =>
    univ.filter fun k => strictExposedPair Z j k with hFZ
  have hsub : ∀ j, FZ j ⊆ FG j := fun j k hk => by
    simp only [hFZ, hFG, Finset.mem_filter, Finset.mem_univ, true_and] at hk ⊢
    exact strict_generic hZ hinj hpos hk
  have s3 : ∀ j, (∑ k, (if Smale7.ErrorControl.ChandlerSpec.strictExposedPair G j k
      then 2 * mE Z j k else 0)) ≤
      2 * (∑ k ∈ FZ j, mE Z j k + etaS ^ 2 * (((FG j).card : ℝ) - (FZ j).card)) := by
    intro j
    have e1 : (∑ k, (if Smale7.ErrorControl.ChandlerSpec.strictExposedPair G j k
        then 2 * mE Z j k else 0)) = 2 * ∑ k ∈ FG j, mE Z j k := by
      rw [hFG, Finset.sum_filter, Finset.mul_sum]
      refine Finset.sum_congr rfl fun k _ => ?_
      split_ifs <;> simp
    rw [e1, ← Finset.sum_sdiff (hsub j)]
    have hc : ((FG j \ FZ j).card : ℝ) = (FG j).card - (FZ j).card := by
      have := Finset.card_sdiff_add_card_eq_card (hsub j)
      have h' : (((FG j \ FZ j).card + (FZ j).card : ℕ) : ℝ) = (FG j).card := by
        exact_mod_cast this
      push_cast at h'
      linarith
    have hb : ∑ k ∈ FG j \ FZ j, mE Z j k ≤ etaS ^ 2 * (FG j \ FZ j).card := by
      calc ∑ k ∈ FG j \ FZ j, mE Z j k ≤ ∑ _k ∈ FG j \ FZ j, etaS ^ 2 :=
            Finset.sum_le_sum fun k _ => mE_le Z j k
        _ = etaS ^ 2 * (FG j \ FZ j).card := by
            rw [Finset.sum_const, nsmul_eq_mul, mul_comm]
    rw [← hc]
    linarith
  -- Euler for the generic rescaling, and the strict degrees of `Z`
  have hEG : (∑ j, ((FG j).card : ℝ)) ≤ 6 * N - 12 := by
    have h := RouteAExt.delaunay_euler (by omega : 3 ≤ N) G
    have h' : ((∑ i, RouteAExt.delaunayDeg G i : ℕ) : ℝ) ≤ ((6 * N - 12 : ℕ) : ℝ) := by
      exact_mod_cast h
    rw [Nat.cast_sub (by omega), Nat.cast_mul, Nat.cast_sum] at h'
    push_cast at h'
    have e : ∀ i, (RouteAExt.delaunayDeg G i : ℝ) = (FG i).card := fun i => by
      rw [hFG]; unfold RouteAExt.delaunayDeg; congr 2
    simp only [e] at h'
    linarith
  have hEZ : ∀ j, ((FZ j).card : ℝ) = RouteAExt.delaunayDeg Z j := fun j => by
    rw [hFZ]; unfold RouteAExt.delaunayDeg; congr 2
  have hSs : ∑ j, ∑ k ∈ FZ j, mE Z j k = 2 * Ss Z := by
    have h := sum_strictEdges_both Z (mE Z)
    rw [hFZ]
    rw [← h]
    unfold Ss
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun e _ => ?_
    rw [mE_comm Z e.2 e.1]; unfold mE; ring
  have s4 := Finset.sum_le_sum fun j (_ : j ∈ (univ : Finset (Fin N))) => s3 j
  rw [← Finset.mul_sum, Finset.sum_add_distrib, ← Finset.mul_sum, Finset.sum_sub_distrib, hSs]
    at s4
  simp only [hEZ] at s4
  rw [s2] at s1
  unfold Ndiag
  have he : 0 ≤ etaS ^ 2 := sq_nonneg _
  nlinarith


/-! ## Asymptotics of the scales -/

/-- `ρ₀^{1/3}`, the scale of the cap radius `R = λρ₀^{1/3}`. -/
def sN (N : ℕ) : ℝ := rho0 N ^ ((1 : ℝ) / 3)

theorem sN_pos {N : ℕ} (hN : 0 < N) : 0 < sN N := Real.rpow_pos_of_pos (rho0_pos hN) _

theorem sN_cube (N : ℕ) : sN N ^ 3 = rho0 N := by
  have h0 : 0 ≤ rho0 N := Real.sqrt_nonneg _
  unfold sN
  rw [← Real.rpow_natCast, ← Real.rpow_mul h0]
  norm_num

theorem sN_six (N : ℕ) : sN N ^ 6 = 8 * π / (√3 * N) := by
  rw [show sN N ^ 6 = (sN N ^ 3) ^ 2 by ring, sN_cube, rho0_sq]


/-! ## Theorem 5.1 (geometric core) -/


/-! ## L3 assembly: `D_N ≥ c·N^{1/3} − C` (H1 + N10) -/

open Smale7.ErrorControl in
/-- `D_N` normalisation: `minimumEnergy N − baseline N = 2(V*_N − A_N)` (ordered pairs). -/
theorem minimumEnergy_sub_baseline (N : ℕ) :
    minimumEnergy N - baseline N = 2 * (Smale7.Vstar N - RouteA.AN N) := by
  change ChandlerSpec.minimumEnergy N - ChandlerSpec.baseline N = _
  rw [ChandlerSpec.minimumEnergy_eq_two_Vstar]
  unfold ChandlerSpec.baseline
  rw [ChandlerSpec.background_eq_kappa, ChandlerSpec.bhs_eq_CBHS]
  unfold RouteA.AN
  ring


/-! ## Explicit thresholds (K1, `tasks/E-in/K1-lean.md`)

The `∀ᶠ` statements above, at a fixed `N` (`strainLowerGeom_at`, `strainLowerEdge_at`, `dN_lower_at`) with the
range conditions as hypotheses, an explicit covering lemma (`cov_explicit`, covering radius `m·ρ_N` for any
`m ≥ 1` once `(m⁴ − 1) log N > 24`), and `dN_lower_L3_explicit_of`: every closed-form condition on a literal `N₀`
gives `∀ N ≥ N₀`. -/


/-! ### The covering radius with an explicit threshold -/

/-- `Γ(2/3) ≤ 2` (convexity between `1/3` and `1`). -/
theorem Gamma_two_thirds_le : Real.Gamma (2 / 3) ≤ 2 := by
  have hc := Real.convexOn_Gamma.2 (by norm_num : (1 / 3 : ℝ) ∈ Set.Ioi 0)
    (by norm_num : (1 : ℝ) ∈ Set.Ioi 0) (by norm_num : (0 : ℝ) ≤ 1 / 2)
    (by norm_num : (0 : ℝ) ≤ 1 / 2) (by norm_num : (1 / 2 : ℝ) + 1 / 2 = 1)
  simp only [smul_eq_mul, Real.Gamma_one] at hc
  have e : (1 / 2 : ℝ) * (1 / 3) + 1 / 2 * 1 = 2 / 3 := by norm_num
  rw [e] at hc
  linarith [Smale7.ErrorControl.RBUpperAssembly.Gamma_third_le]

/-- `Γ(1/3) ≥ π/2` (reflection `Γ(1/3)Γ(2/3) = π/sin(π/3) ≥ π`). -/
theorem Gamma_third_ge : π / 2 ≤ Real.Gamma (1 / 3) := by
  have h := Real.Gamma_mul_Gamma_one_sub (1 / 3)
  rw [show (1 : ℝ) - 1 / 3 = 2 / 3 by norm_num] at h
  have hs1 : Real.sin (π * (1 / 3)) ≤ 1 := Real.sin_le_one _
  have hs0 : 0 < Real.sin (π * (1 / 3)) := by
    rw [show π * (1 / 3) = π / 3 by ring, Real.sin_pi_div_three]; positivity
  have h1 : π ≤ π / Real.sin (π * (1 / 3)) := by
    rw [le_div_iff₀ hs0]; nlinarith [Real.pi_pos]
  have hG2 := Gamma_two_thirds_le
  have hG2p : 0 < Real.Gamma (2 / 3) := Real.Gamma_pos_of_pos (by norm_num)
  have hG1p : 0 < Real.Gamma (1 / 3) := Real.Gamma_pos_of_pos (by norm_num)
  nlinarith

/-- `|C_BHS| ≤ 2` (numerically `C_BHS ≈ −0.0556`). -/
theorem abs_CBHS_le : |Smale7.ErrorControl.RouteA.CBHS| ≤ 2 := by
  rw [abs_le]
  refine ⟨by linarith [Smale7.ErrorControl.RBUpperAssembly.CBHS_ge], ?_⟩
  have hG := Gamma_third_ge
  have hG0 : 0 < Real.Gamma (1 / 3) := Real.Gamma_pos_of_pos (by norm_num)
  have hpi : Real.sqrt π ≤ 1.78 := by
    rw [Real.sqrt_le_left (by norm_num)]; nlinarith [Real.pi_lt_d2]
  have hy : 0 < Real.sqrt π / Real.Gamma (1 / 3) := by
    have := Real.sqrt_pos.2 Real.pi_pos; positivity
  have h1 := Real.log_le_sub_one_of_pos hy
  have hq : Real.sqrt π / Real.Gamma (1 / 3) ≤ 1.78 / (π / 2) :=
    div_le_div₀ (by norm_num) hpi (by linarith [Real.pi_pos]) hG
  have hq2 : 1.78 / (π / 2) ≤ 1.14 := by
    rw [div_le_iff₀ (by linarith [Real.pi_pos])]; nlinarith [Real.pi_gt_d2]
  have h2 : Real.log (2 / 3) ≤ 0 := Real.log_nonpos (by norm_num) (by norm_num)
  have h3 := Real.log_two_lt_d9
  unfold Smale7.ErrorControl.RouteA.CBHS
  linarith

open Smale7.ErrorControl in
/-- **Covering with an explicit threshold** (`RBCov.cov_uncond`, made explicit): if `m ≥ 1`,
`m ρ_N ≤ 1` and `(m⁴ − 1) log N > 24`, every point of `S²` lies within `m ρ_N` of every global
minimiser. No hypothesis. -/
theorem cov_explicit {m : ℝ} (hm : 1 ≤ m) {N : ℕ} (hN : 2 ≤ N) (hmρ : m * RouteA.rhoN N ≤ 1)
    (hL : 24 < (m ^ 4 - 1) * Real.log N) :
    ∀ X : Smale7.Config N, Smale7.Adm N X →
      (∀ Y, Smale7.Adm N Y → Smale7.V N X ≤ Smale7.V N Y) →
      ∀ y : Smale7.R3, ‖y‖ = 1 → ∃ j, ‖y - X j‖ ≤ m * RouteA.rhoN N := by
  intro X hX hmin y hy
  by_contra hcon
  push Not at hcon
  obtain ⟨b, hb⟩ := RouteASphere.exists_basis hy
  have hρ := RouteASphere.rhoN_pos hN
  have hr0 : 0 < m * RouteA.rhoN N := by positivity
  have hcap := RouteASphere.cap_bound b hN hX hmin hr0 hmρ
    (fun j => by rw [hb]; exact (hcon j).le)
  rw [RouteACov.V_eq_Vstar hX hmin] at hcap
  set C : ℝ := 3 / 8 + |RouteA.CBHS| / 2 with hCdef
  have hg := RBCov.gap_bound_lin hN (by positivity : (0 : ℝ) ≤ C)
    (RBCov.Vstar_sub_AN_ge (by omega))
  have h4 := RouteASphere.rhoN_pow_four hN
  have hNpos : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have e : (N : ℝ) * (m * RouteA.rhoN N) ^ 4 / 64 = m ^ 4 * Real.log N / 2 := by
    rw [mul_pow, h4]; field_simp; ring
  rw [e] at hcap
  have hCB := abs_CBHS_le
  have hκ : |RouteA.kappa| ≤ 0.19315 := by
    unfold RouteA.kappa
    rw [abs_le]; constructor <;> linarith [Real.log_two_lt_d9, Real.log_two_gt_d9]
  linarith

/-! ### From a literal `N₀` to every `N ≥ N₀` -/

/-- `log³x/x` is antitone on `[e³, ∞)`. -/
theorem log_cube_div_le {x y : ℝ} (hx : Real.exp 3 ≤ x) (hxy : x ≤ y) :
    Real.log y ^ 3 / y ≤ Real.log x ^ 3 / x := by
  have h := Real.log_div_self_rpow_antitoneOn (a := 1 / 3) (by norm_num)
  have e3 : Real.exp (1 / 3 : ℝ)⁻¹ = Real.exp 3 := by norm_num
  have hx' : x ∈ Set.Ici (Real.exp (1 / 3 : ℝ)⁻¹) := by rw [e3]; exact hx
  have hy' : y ∈ Set.Ici (Real.exp (1 / 3 : ℝ)⁻¹) := by rw [e3]; exact le_trans hx hxy
  have h1 := h hx' hy' hxy
  simp only at h1
  have hx0 : 0 < x := lt_of_lt_of_le (Real.exp_pos 3) hx
  have hy0 : 0 < y := by linarith
  have hy1 : 1 ≤ y := by
    have := Real.add_one_le_exp 3; linarith
  have h0 : 0 ≤ Real.log y / y ^ (1 / 3 : ℝ) := by
    have := Real.log_nonneg hy1; positivity
  have h2 := pow_le_pow_left₀ h0 h1 3
  have cube : ∀ z : ℝ, 0 < z → (Real.log z / z ^ (1 / 3 : ℝ)) ^ 3 = Real.log z ^ 3 / z := by
    intro z hz
    rw [div_pow, ← Real.rpow_natCast (z ^ (1 / 3 : ℝ)), ← Real.rpow_mul hz.le]; norm_num
  rwa [cube x hx0, cube y hy0] at h2

theorem a_bounds : (1451 / 100 : ℝ) ≤ 8 * π / √3 ∧ 8 * π / √3 ≤ 14511 / 1000 := by
  have hs0 : 0 < √3 := by positivity
  have hl : (173205 / 100000 : ℝ) ≤ √3 := Real.le_sqrt_of_sq_le (by norm_num)
  have hu : √3 ≤ 173206 / 100000 := by
    rw [Real.sqrt_le_left (by norm_num)]; norm_num
  constructor
  · rw [le_div_iff₀ hs0]; nlinarith [Real.pi_gt_d6]
  · rw [div_le_iff₀ hs0]; nlinarith [Real.pi_lt_d6]


end SphericalLogEnergy.Strain
