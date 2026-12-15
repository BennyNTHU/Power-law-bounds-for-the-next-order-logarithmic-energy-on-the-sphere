import Mathlib
import LowerBound.S3EgregiumSharp
import LowerBound.S3CapsSharp
import PerBoxGainProof.Statement.PerBoxGain
import LowerBound.S3SphSharp

/-!
# S3Main, sharp caps and general gain constant (K5)

`tasks/E-in/K5-lean.md`. Same assembly as `S3Main` (Theorem 5.1 + L3), with

* **sharp caps**: separation `41R/20` instead of `4R` (`S3CapsSharp`), so `#Y ≥ 4/((41/20)R)² ≥ 0.39·N^{1/3}/λ²`
  (was `N^{1/3}/(10λ²)`); `cGeomS λ c6 c3 = min(η₁²/6, min(c6λ⁶, c3λ³)/2)·0.39/λ²`
  (`strain_lower_core_sharp`, `strainLowerGeom_at_sharp`, `strainLowerEdge_at_sharp`);
* **any gain constant `K ≥ 23`** (only `94/4 ≤ 1.068·K` is used; was `K ≥ 100` in K5): `EnergyBoundK K` (`S̃_s + η₁²Ndiag ≤ K(E − B + 246.932) + 94/N` for
  minimisers), `dN_lower_atK`, `dN_lower_explicit_sharp_of`. Instances: `energyBound_H1` (H1, `K = Kgain`) and
  `energyBound_K4000` (per-box floors `PerBoxGain.PerBoxFloorStatement (floorOfK 4000)`, `K = 4000`).

Standard axioms only.
-/

noncomputable section

open Finset Real Filter
open scoped Classical RealInnerProductSpace

namespace SphericalLogEnergy.Strain

open Smale7.ErrorControl.RouteAGL (triAt MemT region)

/-- `N^{1/3}·ρ₀^{2/3} = (8π/√3)^{1/3} ≤ 2.44`. -/
theorem cbrt_mul_sN_sq_le' {N : ℕ} (hN : 0 < N) : (N : ℝ) ^ ((1 : ℝ) / 3) * sN N ^ 2 ≤ 61 / 25 := by
  have hNr : (0 : ℝ) < N := by exact_mod_cast hN
  have hn3 : ((N : ℝ) ^ ((1 : ℝ) / 3)) ^ 3 = N := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul hNr.le]; norm_num
  have h0 : 0 ≤ (N : ℝ) ^ ((1 : ℝ) / 3) * sN N ^ 2 := by
    have := sN_pos hN; positivity
  have hp : ((N : ℝ) ^ ((1 : ℝ) / 3) * sN N ^ 2) ^ 3 ≤ (61 / 25) ^ 3 := by
    rw [mul_pow, hn3, ← pow_mul, show 2 * 3 = 6 from rfl, sN_six]
    have h := a_bounds.2
    have e : (N : ℝ) * (8 * π / (√3 * N)) = 8 * π / √3 := by field_simp
    rw [e]; linarith
  exact le_of_pow_le_pow_left₀ (by norm_num) (by norm_num) hp

/-- The constant of Theorem 5.1 with sharp caps: `min(η₁²/6, min(c6λ⁶, c3λ³)/2)·0.39/λ²`. -/
def cGeomS (lam c6 c3 : ℝ) : ℝ :=
  min (etaS ^ 2 / 6) (min (c6 * lam ^ 6) (c3 * lam ^ 3) / 2) * (39 / 100) / lam ^ 2

/-- **Theorem 5.1, fixed `N`, sharp caps** (K5): as `strain_lower_core` with `41R/20`-separated caps
(`capsExist_sep`, `freeCaps_sep`, `capTrisDisjoint_sep`), `#Y ≥ 0.39·N^{1/3}/λ²`. -/
theorem strain_lower_core_sharp {cA1 c6 c3 lam : ℝ} (hEg : EgregiumStatement cA1 c6 c3) (h6 : 0 < c6)
    (h3 : 0 < c3) (hl : 0 < lam)
    {N : ℕ} (Z : Fin N → Space) (hZc : HullConfig Z) {rc : ℝ} (hcov : Covers Z rc)
    (hρ : rho0 N ≤ 1 / 100) (hR1 : 100000 * rho0 N ≤ lam * sN N) (hR2 : lam * sN N ≤ π / 8)
    (hR3 : 64 * rc ≤ lam * sN N)
    (hA : min (c6 * lam ^ 6) (c3 * lam ^ 3) ≤ cA1 * etaS ^ 2 * (lam * sN N) / rc) :
    cGeomS lam c6 c3 * (N : ℝ) ^ ((1 : ℝ) / 3) ≤ Stilde Z := by
  have hN0 : 0 < N := by have := hZc.1; omega
  have hs := sN_pos hN0
  have hρ0 := rho0_pos hN0
  set R := lam * sN N with hRdef
  have hR0 : 0 < R := by positivity
  set μ := min (c6 * lam ^ 6) (c3 * lam ^ 3) with hμ
  set n := (N : ℝ) ^ ((1 : ℝ) / 3) with hndef
  have hn0 : 0 ≤ n := by positivity
  obtain ⟨Y, hYu, hYsep, hYcard⟩ := capsExist_sep (s := 41 / 20 * R) (by positivity)
    (by linarith [Real.pi_pos])
  -- `#Y ≥ 4/((41/20)R)² ≥ 0.39·N^{1/3}/λ²`
  have hYn : n * (39 / 100) / lam ^ 2 ≤ Y.card := by
    have hn := cbrt_mul_sN_sq_le' hN0
    refine le_trans ?_ hYcard
    rw [hRdef, div_le_div_iff₀ (by positivity) (by positivity)]
    have h1 : n * sN N ^ 2 * (39 / 100 * (41 / 20) ^ 2) ≤ 4 := by nlinarith
    have : n * (39 / 100) * (41 / 20 * (lam * sN N)) ^ 2 = lam ^ 2 * (n * sN N ^ 2 * (39 / 100 * (41 / 20) ^ 2)) := by
      ring
    rw [this]
    nlinarith [sq_nonneg lam]
  have hsep2 : ∀ y ∈ Y, ∀ y' ∈ Y, y ≠ y' → 2 * R ≤ InnerProductGeometry.angle y y' := fun y hy y' hy' h =>
    le_trans (by linarith) (hYsep y hy y' hy' h)
  -- the claim `S̃ ≥ #Y · min(η₁²/6, μ/2)`
  have hclaim : (Y.card : ℝ) * min (etaS ^ 2 / 6) (μ / 2) ≤ Stilde Z := by
    by_cases hM : 2 * Mdef Z ≤ Y.card
    · have hfree := freeCaps_sep Z Y R hsep2 hM
      set Yf := Y.filter fun y => ∀ v ∈ defects Z, R ≤ InnerProductGeometry.angle (Z v) y with hYf
      have hcap : ∀ y ∈ Yf, μ ≤ Str Z (capTris Z y R) := by
        intro y hy
        obtain ⟨hyY, hyF⟩ := Finset.mem_filter.mp hy
        have hdf : CapDefectFree Z y R := fun v hv => by
          by_contra hd
          have := hyF v (by simp [defects, hd])
          linarith
        have hE := hEg N Z hZc rc hcov y R (hYu y hyY) ⟨hR1, hR2, hR3⟩ hdf
        have e6 : c6 * R ^ 6 / rho0 N ^ 2 = c6 * lam ^ 6 := by
          rw [hRdef, ← sN_cube]; field_simp
        have e3 : c3 * R ^ 3 / rho0 N = c3 * lam ^ 3 := by
          rw [hRdef, ← sN_cube]; field_simp
        rw [e6, e3] at hE
        refine le_trans ?_ hE
        exact le_min hA le_rfl
      have hdisj : (Yf : Set Space).PairwiseDisjoint fun y => capTris Z y R := by
        intro y hy y' hy' hne
        have hyY := (Finset.mem_filter.mp hy).1
        have hyY' := (Finset.mem_filter.mp hy').1
        refine capTrisDisjoint_sep hZc hcov (le_trans ?_ (hYsep y hyY y' hyY' hne))
        have hrc0 : 0 ≤ rc := by
          obtain ⟨j, hj⟩ := hcov y (hYu y hyY); exact (norm_nonneg _).trans hj
        nlinarith [Real.pi_lt_d2]
      have hsum : ∑ y ∈ Yf, Str Z (capTris Z y R) ≤ Stilde Z := by
        have e : ∑ y ∈ Yf, Str Z (capTris Z y R) = Str Z (Yf.biUnion fun y => capTris Z y R) := by
          unfold Str; rw [Finset.sum_biUnion hdisj]
        rw [e]
        exact Str_le_Stilde Z (Finset.biUnion_subset.mpr fun y _ => capTris_subset Z y R)
      have hlow : (Yf.card : ℝ) * μ ≤ Stilde Z := by
        calc (Yf.card : ℝ) * μ = ∑ _y ∈ Yf, μ := by rw [Finset.sum_const, nsmul_eq_mul]
          _ ≤ ∑ y ∈ Yf, Str Z (capTris Z y R) := Finset.sum_le_sum hcap
          _ ≤ Stilde Z := hsum
      have hYf2 : (Y.card : ℝ) ≤ 2 * Yf.card := by exact_mod_cast hfree
      have hμ0 : 0 ≤ μ := le_min (by positivity) (by positivity)
      calc (Y.card : ℝ) * min (etaS ^ 2 / 6) (μ / 2) ≤ (Y.card : ℝ) * (μ / 2) :=
            mul_le_mul_of_nonneg_left (min_le_right _ _) (by positivity)
        _ ≤ (Yf.card : ℝ) * μ := by nlinarith
        _ ≤ Stilde Z := hlow
    · have hD := stildeGeDefects_holds Fan.sumSphAngle_holds N Z hZc hρ
      have hM' : (Y.card : ℝ) ≤ 2 * Mdef Z := by
        have : Y.card ≤ 2 * Mdef Z := by omega
        exact_mod_cast this
      have he : 0 ≤ etaS ^ 2 := sq_nonneg _
      calc (Y.card : ℝ) * min (etaS ^ 2 / 6) (μ / 2) ≤ (Y.card : ℝ) * (etaS ^ 2 / 6) :=
            mul_le_mul_of_nonneg_left (min_le_left _ _) (by positivity)
        _ ≤ etaS ^ 2 / 3 * Mdef Z := by nlinarith
        _ ≤ Stilde Z := hD
  have hm0 : 0 ≤ min (etaS ^ 2 / 6) (μ / 2) :=
    le_min (by positivity) (by have : 0 ≤ μ := le_min (by positivity) (by positivity); linarith)
  unfold cGeomS
  rw [← hμ]
  calc min (etaS ^ 2 / 6) (μ / 2) * (39 / 100) / lam ^ 2 * n
      = min (etaS ^ 2 / 6) (μ / 2) * (n * (39 / 100) / lam ^ 2) := by ring
    _ ≤ min (etaS ^ 2 / 6) (μ / 2) * Y.card := mul_le_mul_of_nonneg_left hYn hm0
    _ = (Y.card : ℝ) * min (etaS ^ 2 / 6) (μ / 2) := by ring
    _ ≤ Stilde Z := hclaim

/-- `strainLowerGeom_at` with sharp caps. -/
theorem strainLowerGeom_at_sharp {cA1 c6 c3 lam : ℝ} (hEg : EgregiumStatement cA1 c6 c3) (h6 : 0 < c6)
    (h3 : 0 < c3) (hl : 0 < lam) {N : ℕ} (hN4 : 4 ≤ N) {rc : ℝ} (hrc0 : 0 < rc) (hrc1 : rc < 1)
    (hρ : rho0 N ≤ 1 / 100) (hR1 : 100000 * rho0 N ≤ lam * sN N) (hR2 : lam * sN N ≤ π / 8)
    (hR3 : 64 * rc ≤ lam * sN N)
    (hA : min (c6 * lam ^ 6) (c3 * lam ^ 3) * rc ≤ cA1 * etaS ^ 2 * (lam * sN N)) :
    ∀ Z : Fin N → Space, (∀ i, ‖Z i‖ = 1) → Function.Injective Z → Covers Z rc →
      cGeomS lam c6 c3 * (N : ℝ) ^ ((1 : ℝ) / 3) ≤ Stilde Z := by
  intro Z hZ hinj hcov
  have hpos := Smale7.ErrorControl.RouteAGL.pos_of_cover hZ hcov hrc1
  have hZc : HullConfig Z := ⟨hN4, hZ, hinj, hpos⟩
  refine strain_lower_core_sharp hEg h6 h3 hl Z hZc hcov hρ hR1 hR2 hR3 ?_
  rw [le_div_iff₀ hrc0]; exact hA

open Smale7.ErrorControl in
/-- `strainLowerEdge_at` with sharp caps. -/
theorem strainLowerEdge_at_sharp {cA1 c6 c3 lam : ℝ} (hEg : EgregiumStatement cA1 c6 c3) (h6 : 0 < c6)
    (h3 : 0 < c3) (hl : 0 < lam) {N : ℕ} (hN4 : 4 ≤ N) {rc : ℝ} (hrc0 : 0 < rc) (hrc1 : rc < 1)
    (hρ : rho0 N ≤ 1 / 100) (hR1 : 100000 * rho0 N ≤ lam * sN N) (hR2 : lam * sN N ≤ π / 8)
    (hR3 : 64 * rc ≤ lam * sN N)
    (hA : min (c6 * lam ^ 6) (c3 * lam ^ 3) * rc ≤ cA1 * etaS ^ 2 * (lam * sN N))
    (hcovN : ∀ X : Smale7.Config N, Smale7.Adm N X →
      (∀ Y, Smale7.Adm N Y → Smale7.V N X ≤ Smale7.V N Y) →
      ∀ y : Smale7.R3, ‖y‖ = 1 → ∃ j, ‖y - X j‖ ≤ rc) :
    ∀ X : Configuration N, IsMinimizer X →
      cGeomS lam c6 c3 / 2 * (N : ℝ) ^ ((1 : ℝ) / 3) ≤
        Ss (fun i => (X i : Space)) + etaS ^ 2 * Ndiag (fun i => (X i : Space)) := by
  intro X hX
  obtain ⟨hadm, hV⟩ := RouteAFinal.adm_min_of_isMinimizer hX
  have hc := hcovN _ hadm hV
  have hpos := RouteAGL.pos_of_cover hadm.1 hc hrc1
  have hZc : HullConfig (fun i => (X i : Space)) := ⟨hN4, hadm.1, hadm.2, hpos⟩
  have h1 := strainLowerGeom_at_sharp hEg h6 h3 hl hN4 hrc0 hrc1 hρ hR1 hR2 hR3 hA _ hadm.1 hadm.2 hc
  have h2 := stilde_le_edge hZc
  linarith

/-- The energy side of L3 with gain constant `K` and the kept-margin constant `246.932` (K2b, `KeptMarginTight3`). -/
def EnergyBoundK (K : ℝ) : Prop :=
  ∀ N : ℕ, 4 ≤ N → ∀ X : Configuration N, IsMinimizer X →
    Ss (fun i => (X i : Space)) + etaS ^ 2 * Ndiag (fun i => (X i : Space)) ≤
      K * (minimumEnergy N - baseline N + 246.932) + 94 / N


/-- K2b's kept-margin bound (`minimumEnergy_kept_tight3`) in `PerBoxGain`'s form. -/
theorem keptBound_tight3 : PerBoxGain.KeptBound 246.932 :=
  fun _ hN _ hm => KeptMargin.minimumEnergy_kept_tight3 hN hm


open Smale7.ErrorControl in
/-- **L3 assembly at a fixed `N`, any `K ≥ 23`**: `D_N ≥ c/(4K)·N^{1/3} − 124`. The bound on `K` is only used
for `94/N ≤ 94/4 ≤ (248 − 246.932)·K`. -/
theorem dN_lower_atK {K : ℝ} (hK : 23 ≤ K) (hE : EnergyBoundK K) {c : ℝ} {N : ℕ} (hN4 : 4 ≤ N)
    (hS : ∀ X : Configuration N, IsMinimizer X →
      c / 2 * (N : ℝ) ^ ((1 : ℝ) / 3) ≤
        Ss (fun i => (X i : Space)) + etaS ^ 2 * Ndiag (fun i => (X i : Space))) :
    c / (4 * K) * (N : ℝ) ^ ((1 : ℝ) / 3) - 124 ≤ Smale7.Vstar N - RouteA.AN N := by
  obtain ⟨X, hX⟩ := exists_minimizer N
  have h1 := hS X hX
  have h2 := hE N hN4 X hX
  rw [minimumEnergy_sub_baseline] at h2
  have hK0 : 0 < K := by linarith
  have hN : (4 : ℝ) ≤ N := by exact_mod_cast hN4
  have h94 : 94 / (N : ℝ) ≤ 94 / 4 := div_le_div_of_nonneg_left (by norm_num) (by norm_num) hN
  set D := Smale7.Vstar N - RouteA.AN N
  set n := (N : ℝ) ^ ((1 : ℝ) / 3)
  have key : c / 2 * n ≤ 2 * K * (D + 124) := by nlinarith
  have e : c / (4 * K) * n = (c / 2 * n) / (2 * K) := by field_simp; ring
  have h3 : (c / 2 * n) / (2 * K) ≤ D + 124 := by
    rw [div_le_iff₀ (by positivity)]; linarith
  rw [e]; linarith

set_option maxHeartbeats 1000000 in
open Smale7.ErrorControl in
/-- **L3 lower bound with an explicit threshold, sharp caps, any gain constant `K`** (K5). As
`dN_lower_L3_explicit_of`, with `cGeomS` (separation `41R/20`) and the energy bound
`S̃_s + η₁²·Ndiag ≤ K(E − B + 246.932) + 94/N` for minimisers (`hE`; H1 gives it with `K = Kgain`, the
per-box floors with `K = 4000`): `∀ N ≥ N₀, cGeomS λ c6 c3/(4K)·N^{1/3} − 124 ≤ D_N`. -/
theorem dN_lower_explicit_sharp_of {K : ℝ} (hK : 23 ≤ K) (hE : EnergyBoundK K) {cA1 c6 c3 lam m : ℝ}
    (hEg : EgregiumStatement cA1 c6 c3) (h6 : 0 < c6) (h3 : 0 < c3) (hl : 0 < lam) (hm : 1 ≤ m)
    {N₀ L₀ p q : ℕ} (hq : 0 < q)
    (hρ : (145110 : ℝ) ≤ N₀)
    (hb : 15 * 10 ^ 15 ≤ lam ^ 3 * N₀)
    (hc : lam ^ 6 * (14511 / 1000) ≤ (3.141592 / 8) ^ 6 * N₀)
    (hL0 : (2.7182818286 : ℝ) ^ L₀ ≤ N₀) (hL03 : 3 ≤ L₀) (hcov : 24 < (m ^ 4 - 1) * L₀)
    (hL : (N₀ : ℝ) ^ q ≤ 2.7182818283 ^ p)
    (hd : m ^ 12 * 32 ^ 3 * ((p : ℝ) / q) ^ 3 ≤ (lam / 64) ^ 12 * (1451 / 100) ^ 2 * N₀)
    (he : min (c6 * lam ^ 6) (c3 * lam ^ 3) ≤ 64 * cA1 * etaS ^ 2) :
    ∀ N : ℕ, N₀ ≤ N →
      cGeomS lam c6 c3 / (4 * K) * (N : ℝ) ^ ((1 : ℝ) / 3) - 124 ≤ Smale7.Vstar N - RouteA.AN N := by
  intro N hN
  have hNr : (N₀ : ℝ) ≤ N := by exact_mod_cast hN
  have hN0pos : (0 : ℝ) < N₀ := by linarith
  have hNpos : (0 : ℝ) < N := by linarith
  have hN4 : 4 ≤ N := by
    have : (4 : ℝ) ≤ N := by linarith
    exact_mod_cast this
  have hN0 : 0 < N := by omega
  obtain ⟨ha1, ha2⟩ := a_bounds
  set a := 8 * π / √3 with ha
  have hs := sN_pos hN0
  set s := sN N with hsdef
  have hs6 : s ^ 6 = a / N := by
    rw [hsdef, sN_six, ha]; field_simp
  have ha0 : 0 < a := by linarith
  -- (a) `ρ₀ ≤ 1/100`
  have hρN : rho0 N ≤ 1 / 100 := by
    have h2 : rho0 N ^ 2 ≤ (1 / 100) ^ 2 := by
      rw [rho0_sq, show 8 * π / (√3 * N) = a / N by rw [ha]; field_simp, div_le_iff₀ hNpos]
      nlinarith
    exact le_of_pow_le_pow_left₀ two_ne_zero (by norm_num) h2
  -- (b) `10⁵ρ₀ ≤ λ s`
  have hR1 : 100000 * rho0 N ≤ lam * s := by
    have h1 : (100000 * s ^ 2) ^ 3 ≤ lam ^ 3 := by
      have e : (100000 * s ^ 2) ^ 3 = 10 ^ 15 * (s ^ 6) := by ring
      rw [e, hs6, mul_div_assoc', div_le_iff₀ hNpos]
      have : lam ^ 3 * (N₀ : ℝ) ≤ lam ^ 3 * N := mul_le_mul_of_nonneg_left hNr (by positivity)
      nlinarith
    have h2 := le_of_pow_le_pow_left₀ (by norm_num : (3 : ℕ) ≠ 0) hl.le h1
    rw [← sN_cube]
    nlinarith
  -- (c) `λ s ≤ π/8`
  have hR2 : lam * s ≤ π / 8 := by
    have h1 : (lam * s) ^ 6 ≤ (3.141592 / 8) ^ 6 := by
      rw [mul_pow, hs6, mul_div_assoc', div_le_iff₀ hNpos]
      have : (3.141592 / 8 : ℝ) ^ 6 * N₀ ≤ (3.141592 / 8) ^ 6 * N :=
        mul_le_mul_of_nonneg_left hNr (by positivity)
      nlinarith
    have h2 := le_of_pow_le_pow_left₀ (by norm_num : (6 : ℕ) ≠ 0) (by norm_num) h1
    linarith [Real.pi_gt_d6]
  -- logarithms
  have hlogN0 : Real.log N₀ ≤ (p : ℝ) / q := by
    have hqr : (0 : ℝ) < q := by exact_mod_cast hq
    have hexp : (2.7182818283 : ℝ) ^ p ≤ Real.exp p := by
      rw [← Real.exp_one_pow]; exact pow_le_pow_left₀ (by norm_num) Real.exp_one_gt_d9.le p
    have h1 : Real.log ((N₀ : ℝ) ^ q) ≤ p := by
      rw [Real.log_le_iff_le_exp (by positivity)]; exact hL.trans hexp
    rw [Real.log_pow] at h1
    rw [le_div_iff₀ hqr]; linarith
  have hexpL0 : Real.exp L₀ ≤ N₀ := by
    rw [← Real.exp_one_pow]
    exact (pow_le_pow_left₀ (Real.exp_pos 1).le Real.exp_one_lt_d9.le L₀).trans hL0
  have hexp3 : Real.exp 3 ≤ N₀ := by
    refine le_trans (Real.exp_le_exp.2 ?_) hexpL0
    exact_mod_cast hL03
  have hlogN : (L₀ : ℝ) ≤ Real.log N := by
    rw [Real.le_log_iff_exp_le hNpos]; linarith
  have hlog0 : 0 ≤ Real.log N₀ := Real.log_nonneg (by
    have := Real.add_one_le_exp 3; linarith)
  have hcube : Real.log N ^ 3 / N ≤ ((p : ℝ) / q) ^ 3 / N₀ := by
    refine (log_cube_div_le hexp3 hNr).trans ?_
    exact div_le_div_of_nonneg_right (pow_le_pow_left₀ hlog0 hlogN0 3) hN0pos.le
  -- (d) `64 m ρ_N ≤ λ s`
  have hN2 : 2 ≤ N := by omega
  have hρN4 := RouteASphere.rhoN_pow_four hN2
  have hρNp := RouteASphere.rhoN_pos hN2
  have hR3 : 64 * (m * RouteA.rhoN N) ≤ lam * s := by
    have h1 : (64 * (m * RouteA.rhoN N)) ^ 12 ≤ (lam * s) ^ 12 := by
      have e1 : (64 * (m * RouteA.rhoN N)) ^ 12 =
          64 ^ 12 * m ^ 12 * 32 ^ 3 * (Real.log N ^ 3 / N) / N ^ 2 := by
        rw [show (64 * (m * RouteA.rhoN N)) ^ 12 = 64 ^ 12 * m ^ 12 * (RouteA.rhoN N ^ 4) ^ 3 by ring,
          hρN4]
        field_simp
      have e2 : (lam * s) ^ 12 = lam ^ 12 * a ^ 2 / N ^ 2 := by
        rw [show (lam * s) ^ 12 = lam ^ 12 * (s ^ 6) ^ 2 by ring, hs6]; field_simp
      rw [e1, e2]
      apply div_le_div_of_nonneg_right _ (by positivity)
      have hk : 64 ^ 12 * m ^ 12 * 32 ^ 3 * (Real.log N ^ 3 / N) ≤
          64 ^ 12 * m ^ 12 * 32 ^ 3 * (((p : ℝ) / q) ^ 3 / N₀) :=
        mul_le_mul_of_nonneg_left hcube (by positivity)
      have hd' : 64 ^ 12 * m ^ 12 * 32 ^ 3 * (((p : ℝ) / q) ^ 3 / N₀) ≤ lam ^ 12 * (1451 / 100) ^ 2 := by
        rw [mul_div_assoc', div_le_iff₀ hN0pos]
        have e : lam ^ 12 * (1451 / 100 : ℝ) ^ 2 * N₀ = 64 ^ 12 * ((lam / 64) ^ 12 * (1451 / 100) ^ 2 * N₀) := by
          ring
        rw [e]
        have := mul_le_mul_of_nonneg_left hd (by norm_num : (0 : ℝ) ≤ 64 ^ 12)
        linarith
      have ha2' : lam ^ 12 * (1451 / 100 : ℝ) ^ 2 ≤ lam ^ 12 * a ^ 2 :=
        mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by norm_num) ha1 2) (by positivity)
      linarith
    exact le_of_pow_le_pow_left₀ (by norm_num : (12 : ℕ) ≠ 0) (by positivity) h1
  have hrc0 : 0 < m * RouteA.rhoN N := by positivity
  have hrc1 : m * RouteA.rhoN N < 1 := by linarith [Real.pi_lt_d2]
  -- (e) case (A′) not binding
  have hA : min (c6 * lam ^ 6) (c3 * lam ^ 3) * (m * RouteA.rhoN N) ≤
      cA1 * etaS ^ 2 * (lam * s) := by
    have hμ0 : 0 ≤ min (c6 * lam ^ 6) (c3 * lam ^ 3) := le_min (by positivity) (by positivity)
    have h1 := mul_le_mul_of_nonneg_left hR3 hμ0
    have h2 := mul_le_mul_of_nonneg_right he (by positivity : (0 : ℝ) ≤ lam * s)
    nlinarith
  -- covering
  have hcovN := cov_explicit hm hN2 hrc1.le (by
    have hm4 : 0 ≤ m ^ 4 - 1 := by
      have : (1 : ℝ) ≤ m ^ 4 := one_le_pow₀ hm
      linarith
    have := mul_le_mul_of_nonneg_left hlogN hm4
    linarith)
  exact dN_lower_atK hK hE hN4
    (strainLowerEdge_at_sharp hEg h6 h3 hl hN4 hrc0 hrc1 hρN hR1 hR2 hR3 hA hcovN)

/-! ## K5 stage B: sharp Egregium (N2 constant `3/50`) + sharp caps -/


/-! ## K5 stage C: sharp N2 angle gap `0.114` (final constants) -/

/-- **N10 with the sharp N2 constant** (K5 stage C): `c6 = 1.147·10⁻¹⁰`, `c3 = 3.076·10⁻⁷`
(`θ = 1.58·10⁻⁴`). No hypothesis. -/
theorem egregium_holds_sharpC : EgregiumStatement (1 / 15) (1147 / 10 ^ 13) (3076 / 10 ^ 10) :=
  Egregium.egregium_of_sharp sphChordGood_sharp (by norm_num) (θ := 158 / 10 ^ 6) (by norm_num) (by norm_num)
    (by norm_num) Lift.liftDichotomy_holds Dev.devInjective_holds


open Smale7.ErrorControl in
/-- Stage C core (best `c`): `∀ N ≥ 3.1·10¹⁵, cGeomS(13.95)/(4K)·N^{1/3} − 124 ≤ D_N` from `EnergyBoundK K`.
Cap scale `λ = 13.95`, covering factor `m = 1.14`. -/
theorem dN_lower_explicit_C_of {K : ℝ} (hK : 23 ≤ K) (hE : EnergyBoundK K) :
    ∀ N : ℕ, 31 * 10 ^ 14 ≤ N →
      cGeomS (1395 / 100) (1147 / 10 ^ 13) (3076 / 10 ^ 10) / (4 * K) * (N : ℝ) ^ ((1 : ℝ) / 3) - 124 ≤
        Smale7.Vstar N - RouteA.AN N :=
  dN_lower_explicit_sharp_of hK hE egregium_holds_sharpC (by norm_num) (by norm_num)
    (by norm_num : (0 : ℝ) < 1395 / 100) (by norm_num : (1 : ℝ) ≤ 57 / 50) (L₀ := 35) (p := 36) (q := 1)
    one_pos (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (by norm_num) (by norm_num) (by unfold etaS; norm_num [min_def])


/-- Literal-constant form: `c₀ ≤ c` and `∀ N ≥ N₀, c·n − 124 ≤ D_N` give `∀ N ≥ N₀, c₀·n − 124 ≤ D_N`. -/
theorem lower_mono {c₀ c : ℝ} {N₀ : ℕ} (hc : c₀ ≤ c)
    (h : ∀ N : ℕ, N₀ ≤ N → c * (N : ℝ) ^ ((1 : ℝ) / 3) - 124 ≤ Smale7.Vstar N - Smale7.ErrorControl.RouteA.AN N) :
    ∀ N : ℕ, N₀ ≤ N →
      c₀ * (N : ℝ) ^ ((1 : ℝ) / 3) - 124 ≤ Smale7.Vstar N - Smale7.ErrorControl.RouteA.AN N := by
  intro N hN
  have hn : 0 ≤ (N : ℝ) ^ ((1 : ℝ) / 3) := by positivity
  have := mul_le_mul_of_nonneg_right hc hn
  linarith [h N hN]


end SphericalLogEnergy.Strain
