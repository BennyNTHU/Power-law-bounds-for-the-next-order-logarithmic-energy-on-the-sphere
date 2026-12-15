import Mathlib
import LowerBound.StrainDefs
import LowerBound.KeptMarginGain
import HullGeometry.RouteARate

/-!
# S3 interface statements (tree L3-lean, wave 0)

Prop-valued statements `…Statement : Prop` of the nodes N1–N11 of `tasks/E-in/S3-lean-blueprint.md` §2
(simplified chain of §3), of the final theorem `strain_lower_minimiser` (§1.2), and of the B3c interface
`edge_strain_le_gain` (`tasks/E-in/B1-link.md` §2.6). Pattern of `Paper2/Hypotheses.lean` /
`ChandlerBridge.A1Statement`: downstream modules take these as hypotheses; each node's module proves
its statement; nothing here is assumed (no `axiom`, no `sorry`). Choices: `tasks/E-in/W0-lean.md`.

Explicit constants whose rigorous value is not yet fixed are **parameters** of the statements (targets
in the docstrings and in W0-lean.md §3); geometric ranges (`CapRange`) are fixed with generous room.

Lattice objects (shared by N6–N8, N10): `latDir`, `latOmega`, `latPt`, `latNorm`, `LatStar`, `edgeDir`,
`triLin`, `upLin`, `downLin`, `hessLat`, `cutoff`. Sanity lemmas: `latNorm_sq`, `latNorm_latDir`,
`cutoff_nonneg`, `cutoff_le_one`, `cutoff_eq_zero`, `stildeGeDefects_of_badAtDefect`.
-/

noncomputable section

open Finset Real Filter
open scoped RealInnerProductSpace EuclideanGeometry

namespace SphericalLogEnergy.Strain

open Smale7.ErrorControl.RouteAGL (triAt MemT region)

/-! ## The triangular lattice `ℤ + ℤω` (lattice units: side 1) -/

/-- The six unit steps, counterclockwise: `1, ω, ω², −1, −ω, −ω²` in the coordinates
`(m, n) ↦ m + nω`, `ω = e^{iπ/3}` (so `ω² = ω − 1 = (−1, 1)`). -/
def latDir : Fin 6 → ℤ × ℤ := ![(1, 0), (0, 1), (-1, 1), (-1, 0), (0, -1), (1, -1)]

/-- `ω = e^{iπ/3} = 1/2 + i√3/2`. -/
def latOmega : ℂ := ⟨1 / 2, √3 / 2⟩

/-- The lattice point `m + nω ∈ ℂ` (unit spacing; the physical lattice is `ρ₀·latPt`). -/
def latPt (ξ : ℤ × ℤ) : ℂ := (ξ.1 : ℂ) + (ξ.2 : ℂ) * latOmega

/-- Euclidean norm of a lattice point, in lattice units. -/
def latNorm (ξ : ℤ × ℤ) : ℝ := ‖latPt ξ‖

/-- **Star property** of a map `E` from the lattice to the vertices at `ξ` (Lemma 4.1(B), discrete
form): the triangles of `T` at `E ξ` are exactly the images of the six lattice triangles
`{ξ, ξ + d_k, ξ + d_{k+1}}` at `ξ` (as vertex sets). In particular `deg (E ξ) ≤ 6`, with equality when
`E` is injective on `ξ` and its six neighbours. -/
def LatStar {N : ℕ} (Z : Fin N → Space) (E : ℤ × ℤ → Fin N) (ξ : ℤ × ℤ) : Prop :=
  (triAt Z (E ξ)).image triVerts =
    univ.image fun k : Fin 6 => ({E ξ, E (ξ + latDir k), E (ξ + latDir (k + 1))} : Finset (Fin N))


/-! ## Geometric range of the cap lemmas -/

/-- Range of the cap radius `R` in N6/N10 (blueprint: `200ρ₀ ≤ R ≤ π/8`, `r_c ≤ R/16`; here with more
room, eventually true for `R = λρ₀^{1/3}` and `r_c ≤ 2ρ_N`): `10⁵ρ₀ ≤ R ≤ π/8`, `64 r_c ≤ R`. -/
def CapRange (N : ℕ) (rc R : ℝ) : Prop := 100000 * rho0 N ≤ R ∧ R ≤ π / 8 ∧ 64 * rc ≤ R

/-! ## N1 `S3Angle`: Lemma 1.1 (chord-triangle angles) -/

/-- **N1, Lemma 1.1(ii)** (review fix: 2.14, C_s = 5.06). For a chord triangle `u v w` with
`|ε| ≤ η₁` against any scale `ρ > 0`: `|α_v − π/3| ≤ cAng·|ε|` and `|Q_v| ≤ Cs·|ε|²`.
Targets `cAng = 11/5`, `Cs = 6` (S3-N4 needs `cAng ≤ 2.9`). -/
def AngleGoodStatement (cAng Cs : ℝ) : Prop :=
  ∀ ρ : ℝ, 0 < ρ → ∀ u v w : Space, strainSq ρ u v w ≤ etaS ^ 2 →
    |∠ u v w - π / 3| ≤ cAng * √(strainSq ρ u v w) ∧ |quadRem ρ u v w| ≤ Cs * strainSq ρ u v w


/-! ## N2 `S3Sph`: spherical vs chord angles (replaces Lemma 1.2, §3 S-B) -/

/-- **N2.** On a good triangle of `T` (`|ε_t| ≤ η₁`, `ρ₀ ≤ 1/100`), at each vertex
`cA·ρ₀² ≤ A_t(v) − α_t(v) ≤ CA·ρ₀²`. Rigorous targets `cA = 3/50`, `CA = 1/5` (NUMERICAL sharp range
`[0.134, 0.155]`). Summing (with `Σ_v α_t(v) = π`) gives `excess ≥ 3cA·ρ₀²`. -/
def SphChordGoodStatement (cA CA : ℝ) : Prop :=
  ∀ (N : ℕ) (Z : Fin N → Space), HullConfig Z → rho0 N ≤ 1 / 100 →
    ∀ t ∈ T Z, triSq Z t ≤ etaS ^ 2 → ∀ v, MemT v t →
      cA * rho0 N ^ 2 ≤ sphAngleAt Z t v - chordAngleAt Z t v ∧
        sphAngleAt Z t v - chordAngleAt Z t v ≤ CA * rho0 N ^ 2


/-! ## N3 `S3Fan`: the star of a vertex closes up -/

/-- **N3.** The spherical angles at a vertex sum to `2π` (no vertex defect on the sphere). -/
def SumSphAngleStatement : Prop :=
  ∀ (N : ℕ) (Z : Fin N → Space), HullConfig Z → ∀ v, ∑ t ∈ triAt Z v, sphAngleAt Z t v = 2 * π

/-- **N3.** The link of a vertex is a cycle: the triangles at `v` are `{v, nb k, nb (k+1)}` (indices mod
`deg v`) for an injective cyclic list `nb` of neighbours. (No orientation is asserted.) -/
def LinkCycleStatement : Prop :=
  ∀ (N : ℕ) (Z : Fin N → Space), HullConfig Z → ∀ v,
    ∃ (σ : Fin (deg Z v) ≃ triAt Z v) (nb : Fin (deg Z v) → Fin N), Function.Injective nb ∧
      ∀ k, triVerts (σ k : Fin N × Fin N × Fin N) = {v, nb k, nb (finRotate _ k)}


/-! ## N4 `S3Cnt`: Lemma Cnt, simplified (§3 S-C) -/

/-- **N4.** A defect vertex has a bad triangle (`|ε_t| > η₁`) in its star. -/
def BadAtDefectStatement : Prop :=
  ∀ (N : ℕ) (Z : Fin N → Space), HullConfig Z → rho0 N ≤ 1 / 100 →
    ∀ v, deg Z v ≠ 6 → ∃ t ∈ triAt Z v, etaS ^ 2 < triSq Z t

/-- **N4 (Lemma Cnt).** `S̃ ≥ (η₁²/3)·M` (`c₂ = η₁²/3`). Follows from `BadAtDefectStatement`
(`stildeGeDefects_of_badAtDefect`). -/
def StildeGeDefectsStatement : Prop :=
  ∀ (N : ℕ) (Z : Fin N → Space), HullConfig Z → rho0 N ≤ 1 / 100 →
    etaS ^ 2 / 3 * (Mdef Z : ℝ) ≤ Stilde Z

/-! ## N5 `S3Caps`: Lemma Q -/


/-! ## N6 `S3Lift` and N7 `S3Dev`: Lemma 4.1, discrete form -/

/-- **N6, Lemma 4.1 (case (A′) by edge paths, §3 S-A).** In a defect-free cap, starting from a vertex
`v₀` within `r_c` of the centre: either the cap carries strain `≥ cA1·η₁²R/r_c`, or lattice words lift
to a map `E` with `E 0 = v₀` that has the star property and stays in the cap on the lattice disk of
radius `κR/ρ₀` (lattice units). Targets `cA1 = 1/15`, `κ = 1/8`. Injectivity is N7. -/
def LiftDichotomyStatement (cA1 κ : ℝ) : Prop :=
  ∀ (N : ℕ) (Z : Fin N → Space), HullConfig Z → ∀ rc : ℝ, Covers Z rc →
    ∀ (y : Space) (R : ℝ), ‖y‖ = 1 → CapRange N rc R → CapDefectFree Z y R →
    ∀ v₀ : Fin N, ‖Z v₀ - y‖ ≤ rc →
      cA1 * etaS ^ 2 * R / rc ≤ Str Z (capTris Z y R) ∨
      ∃ E : ℤ × ℤ → Fin N, E 0 = v₀ ∧ ∀ ξ : ℤ × ℤ, latNorm ξ < κ * R / rho0 N →
        InnerProductGeometry.angle (Z (E ξ)) y < R ∧ LatStar Z E ξ

/-- **N7 (developing map).** A map with the star property on the lattice disk of radius `s + 1`, landing
in a defect-free cap (simply connected), is injective on the disk of radius `s`. -/
def DevInjectiveStatement : Prop :=
  ∀ (N : ℕ) (Z : Fin N → Space), HullConfig Z → ∀ (y : Space) (R : ℝ), ‖y‖ = 1 → 0 < R →
    R ≤ π / 8 → CapDefectFree Z y R → ∀ (E : ℤ × ℤ → Fin N) (s : ℝ),
      (∀ ξ : ℤ × ℤ, latNorm ξ < s + 1 →
        InnerProductGeometry.angle (Z (E ξ)) y < R ∧ LatStar Z E ξ) →
      Set.InjOn E {ξ | latNorm ξ < s}

/-! ## N8 `S3Hess`: Lemma 4.2 and the cut-off -/


/-! ## N9 `S3Null`: Lemma 4.3 -/


/-! ## N10 `S3Egregium`: Theorem 4.4, spherical-angle form -/

/-- **N10 (L-Eg′).** A defect-free cap carries strain `≥ min(cA1·η₁²R/r_c, c6·R⁶/ρ₀², c3·R³/ρ₀)`.
Indicative targets (blueprint §3): `cA1 = 1/15`, `c6 ≈ 7·10⁻¹²`, `c3 ≈ 4·10⁻⁹`. -/
def EgregiumStatement (cA1 c6 c3 : ℝ) : Prop :=
  ∀ (N : ℕ) (Z : Fin N → Space), HullConfig Z → ∀ rc : ℝ, Covers Z rc →
    ∀ (y : Space) (R : ℝ), ‖y‖ = 1 → CapRange N rc R → CapDefectFree Z y R →
      min (cA1 * etaS ^ 2 * R / rc) (min (c6 * R ^ 6 / rho0 N ^ 2) (c3 * R ^ 3 / rho0 N)) ≤
        Str Z (capTris Z y R)

/-! ## N11 `S3Main`: Theorem 5.1 and the interface to B3 -/


/-! ## B3c interface (B1-link §2.6, Lemma G in gain form) -/


/-! ## Sanity lemmas -/

theorem latNorm_sq (ξ : ℤ × ℤ) :
    latNorm ξ ^ 2 = (ξ.1 : ℝ) ^ 2 + (ξ.1 : ℝ) * ξ.2 + (ξ.2 : ℝ) ^ 2 := by
  unfold latNorm latPt latOmega
  rw [Complex.sq_norm, Complex.normSq_apply]
  simp only [Complex.add_re, Complex.add_im, Complex.mul_re, Complex.mul_im, Complex.intCast_re,
    Complex.intCast_im]
  have h3 : √3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  ring_nf
  rw [h3]; ring

theorem latNorm_nonneg (ξ : ℤ × ℤ) : 0 ≤ latNorm ξ := norm_nonneg _

/-- The six steps have unit length. -/
theorem latNorm_latDir (k : Fin 6) : latNorm (latDir k) = 1 := by
  have h := latNorm_sq (latDir k)
  have h1 : latNorm (latDir k) ^ 2 = 1 := by
    rw [h]; fin_cases k <;> simp [latDir]
  nlinarith [latNorm_nonneg (latDir k)]


/-- N4's counting step: `BadAtDefectStatement` implies Lemma Cnt (`c₂ = η₁²/3`). -/
theorem stildeGeDefects_of_badAtDefect (h : BadAtDefectStatement) : StildeGeDefectsStatement := by
  classical
  intro N Z hZ hρ
  -- choose a bad triangle at each defect vertex
  have hbad : ∀ v ∈ defects Z, ∃ t ∈ triAt Z v, etaS ^ 2 < triSq Z t := fun v hv =>
    h N Z hZ hρ v (Finset.mem_filter.mp hv).2
  choose! f hf using hbad
  set B := (defects Z).image f with hB
  -- each bad triangle is charged by at most three defect vertices
  have hfib : ∀ t ∈ B, ((defects Z).filter fun v => f v = t).card ≤ 3 := by
    intro t _
    have hsub : (defects Z).filter (fun v => f v = t) ⊆ triVerts t := by
      intro v hv
      obtain ⟨hvd, rfl⟩ := Finset.mem_filter.mp hv
      have hm : MemT v (f v) := (Finset.mem_filter.mp (hf v hvd).1).2
      unfold triVerts
      rcases hm with e | e | e <;> simp [e]
    calc _ ≤ (triVerts t).card := Finset.card_le_card hsub
      _ ≤ 3 := Finset.card_le_three
  have hcard : (defects Z).card ≤ 3 * B.card := Finset.card_le_mul_card_image _ _ hfib
  -- the bad triangles lie in `T` and each contributes `η₁²`
  have hBT : B ⊆ T Z := by
    intro t ht
    obtain ⟨v, hv, rfl⟩ := Finset.mem_image.mp ht
    exact (Finset.mem_filter.mp (hf v hv).1).1
  have hval : ∀ t ∈ B, min (triSq Z t) (etaS ^ 2) = etaS ^ 2 := by
    intro t ht
    obtain ⟨v, hv, rfl⟩ := Finset.mem_image.mp ht
    exact min_eq_right (hf v hv).2.le
  have hStr : etaS ^ 2 * (B.card : ℝ) ≤ Stilde Z := by
    calc etaS ^ 2 * (B.card : ℝ) = Str Z B := by
          unfold Str; rw [Finset.sum_congr rfl hval, Finset.sum_const, nsmul_eq_mul, mul_comm]
      _ ≤ Stilde Z := Str_le_Stilde Z hBT
  have hM : (Mdef Z : ℝ) ≤ 3 * B.card := by unfold Mdef; exact_mod_cast hcard
  have he : 0 ≤ etaS ^ 2 := sq_nonneg _
  nlinarith

end SphericalLogEnergy.Strain
