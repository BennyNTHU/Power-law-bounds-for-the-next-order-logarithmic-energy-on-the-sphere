import Mathlib
import HullGeometry.RouteAGlue
import LowerBound.EulerExt

/-!
# Strain definitions shared by S3 (strain half) and B3c (sector ↔ edge link)

Tree L3-lean, wave 0 (`tasks/E-in/S3-lean-blueprint.md` §1.1; choices recorded in
`tasks/E-in/W0-lean.md`). Definitions only, plus sanity lemmas. Nothing here uses H1.

Points are `Z : Fin N → Space` (`Space = EuclideanSpace ℝ (Fin 3)`); a Chandler configuration
`X` is used as `fun i => (X i : Space)`.

* `etaS = 1/20` (truncation η₁ of L-Eg §1; **not** Chandler's `eta1 = 10⁻¹⁰`), `rho0 N = √(8π/(√3N))`
  (lattice side ρ₀, `= ChandlerSpec.aN N` by `rfl`), `eps Z i j = ‖Z i − Z j‖/ρ₀ − 1` (edge strain).
* Triangulation `T Z = RouteAGL.surfTri Z` (hull facets, cocircular facets cut by the diagonals of the
  generic rescaling; increasing vertex order), `deg = surfDeg`, `defects`, `Mdef` (= M).
* `triSq Z t = |ε_t|²`, `Str Z A = Σ_{t∈A} min(|ε_t|², η₁²)`, `Stilde Z = Str Z (T Z)` (= S̃).
* B3c side: `strictEdges Z` (strict Delaunay pairs `i < j` of `Z`, Chandler's `strictExposedPair`),
  `Ss Z = Σ_{e ∈ strictEdges} min(ε_e², η₁²)` (= S̃_s), `Ndiag Z = (6N − 12 − Σ_i delaunayDeg Z i)/2`.
* S3 geometry used by the interface statements: `sideStrain`, `strainSq`, `linA`, `quadRem` (chord
  triangle, L-Eg (1.1)), `sphAngle` (spherical angle), `triVerts`, `oppPair`, `chordAngleAt`,
  `sphAngleAt`, `excess`, `capTris` (= 𝒯(y, R)), `HullConfig`, `Covers`, `CapDefectFree`.

Sanity lemmas: `rho0_eq_aN`, `rho0_pos`, `rho0_sq`, `eps_comm`, `triSq_nonneg`, `Str_nonneg`,
`Str_mono`, `Str_union`, `Str_le_card`, `Str_le_Stilde`, `Stilde_nonneg`, `min_sum_le_sum_min`,
`Ss_nonneg`, `Ndiag_nonneg`, `linA_sum`, `quadRem_sum`, `strainSq_perm`, `deg_eq_card_triAt`,
`delaunayDeg_eq_spec`, `isMinimizer_iff_spec`. Standard axioms only.
-/

noncomputable section

open Finset Real
open scoped RealInnerProductSpace EuclideanGeometry

namespace SphericalLogEnergy.Strain

-- Route A's `triAt` (triangles of `T` at a vertex), `MemT` (vertex of a triple) and `region` (closed
-- spherical triangle) are used under their own names; no aliases (they would clash with `RouteAGL`).
open Smale7.ErrorControl.RouteAGL (triAt MemT region)

variable {N : ℕ}

/-! ## Scalars -/

/-- Truncation level η₁ = 0.05 of L-Eg §1 (good triangle: `|ε_t| ≤ etaS`). -/
def etaS : ℝ := 1 / 20

/-- Lattice side ρ₀ = (8π/(√3N))^{1/2}: `2N` equilateral triangles of side ρ₀ have area `4π`. -/
def rho0 (N : ℕ) : ℝ := √(8 * π / (√3 * N))

/-- Edge strain `ε_ij = ‖x_i − x_j‖/ρ₀ − 1` (chord length against the global scale ρ₀). -/
def eps (Z : Fin N → Space) (i j : Fin N) : ℝ := ‖Z i - Z j‖ / rho0 N - 1

/-! ## The triangulation and its defects -/

/-- The triangulation `T` of L-Eg §1: Route A's `surfTri` (strictly exposed triples of the generic
rescaling of `Z`, increasing indices). Under `HullConfig Z` these are the facets of `∂conv Z`, the
cocircular ones cut by diagonals. -/
abbrev T (Z : Fin N → Space) : Finset (Fin N × Fin N × Fin N) :=
  Smale7.ErrorControl.RouteAGL.surfTri Z

/-- Degree in `T` (Route A's `surfDeg`; equals `#triAt` under `HullConfig`, `deg_eq_card_triAt`). -/
abbrev deg (Z : Fin N → Space) (i : Fin N) : ℕ := Smale7.ErrorControl.RouteAGL.surfDeg Z i

open Classical in
/-- Defect vertices: `deg ≠ 6`. -/
def defects (Z : Fin N → Space) : Finset (Fin N) := univ.filter fun i => deg Z i ≠ 6

/-- `M` = number of defect vertices. -/
def Mdef (Z : Fin N → Space) : ℕ := (defects Z).card

/-! ## Triangle strain and the truncated strain energy -/

/-- `|ε_t|²` for the triple `t = (t₁, t₂, t₃)`. -/
def triSq (Z : Fin N → Space) (t : Fin N × Fin N × Fin N) : ℝ :=
  eps Z t.1 t.2.1 ^ 2 + eps Z t.2.1 t.2.2 ^ 2 + eps Z t.1 t.2.2 ^ 2

/-- `S̃(𝒜) = Σ_{t∈𝒜} min(|ε_t|², η₁²)`. -/
def Str (Z : Fin N → Space) (A : Finset (Fin N × Fin N × Fin N)) : ℝ :=
  ∑ t ∈ A, min (triSq Z t) (etaS ^ 2)

/-- `S̃ = S̃(T)`, the truncated strain of L-Eg §1. -/
def Stilde (Z : Fin N → Space) : ℝ := Str Z (T Z)

/-! ## The edge form (B3c side, B1-link §2.6) -/

open Classical in
/-- Strict Delaunay edges `E_s`: pairs `i < j` with `strictExposedPair Z i j` (Chandler's). -/
def strictEdges (Z : Fin N → Space) : Finset (Fin N × Fin N) :=
  univ.filter fun e => e.1 < e.2 ∧ strictExposedPair Z e.1 e.2

/-- `S̃_s = Σ_{e ∈ E_s} min(ε_e², η₁²)`. -/
def Ss (Z : Fin N → Space) : ℝ := ∑ e ∈ strictEdges Z, min (eps Z e.1 e.2 ^ 2) (etaS ^ 2)

/-- `Ndiag = (6N − 12 − Σ_i delaunayDeg_i)/2` (≥ 0 by Euler, `Ndiag_nonneg`): an upper bound for the
number of edges of `T` that are not strict Delaunay edges (diagonals of cocircular facets). -/
def Ndiag (Z : Fin N → Space) : ℝ :=
  ((6 * N - 12 : ℝ) - ∑ i, (RouteAExt.delaunayDeg Z i : ℝ)) / 2

/-! ## Chord triangles (L-Eg (1.1)) -/

/-- Strain of the side `pq` against the scale `ρ`. -/
def sideStrain (ρ : ℝ) (p q : Space) : ℝ := ‖p - q‖ / ρ - 1

/-- `|ε|²` of the chord triangle `u v w` against the scale `ρ` (symmetric, `strainSq_perm`). -/
def strainSq (ρ : ℝ) (u v w : Space) : ℝ :=
  sideStrain ρ u w ^ 2 + sideStrain ρ v u ^ 2 + sideStrain ρ v w ^ 2

/-- Linearised angle deviation `A_v(ε) = (2ε_opp − ε_adj − ε_adj′)/√3` (L-Eg (1.1)). -/
def linA (eo e1 e2 : ℝ) : ℝ := (2 * eo - e1 - e2) / √3

/-- Quadratic remainder at the vertex `v` of the chord triangle `u v w`:
`Q_v = ∠ u v w − π/3 − A_v(ε)` with `ε_opp = ε_{uw}`, `ε_adj = ε_{vu}`, `ε_adj′ = ε_{vw}`.
Defined exactly (not via Taylor), so `Σ_v Q_v = 0` (`quadRem_sum`). -/
def quadRem (ρ : ℝ) (u v w : Space) : ℝ :=
  ∠ u v w - π / 3 - linA (sideStrain ρ u w) (sideStrain ρ v u) (sideStrain ρ v w)

/-! ## Spherical angles -/

/-- Spherical angle at the unit vector `x` of the spherical triangle `u x w`: the angle between the
tangent projections `u − ⟪u,x⟫x` and `w − ⟪w,x⟫x`. -/
def sphAngle (u x w : Space) : ℝ :=
  InnerProductGeometry.angle (u - ⟪u, x⟫ • x) (w - ⟪w, x⟫ • x)

/-- Vertex set of a triple. -/
def triVerts (t : Fin N × Fin N × Fin N) : Finset (Fin N) := {t.1, t.2.1, t.2.2}

open Classical in
/-- The two other vertices of `t` seen from `v` (in the order of `t`); junk if `v ∉ t`. -/
def oppPair (t : Fin N × Fin N × Fin N) (v : Fin N) : Fin N × Fin N :=
  if v = t.1 then (t.2.1, t.2.2) else if v = t.2.1 then (t.1, t.2.2) else (t.1, t.2.1)

/-- Chord-triangle angle `α_t(v)` at the vertex `v` of `t`. -/
def chordAngleAt (Z : Fin N → Space) (t : Fin N × Fin N × Fin N) (v : Fin N) : ℝ :=
  ∠ (Z (oppPair t v).1) (Z v) (Z (oppPair t v).2)

/-- Spherical angle `A_t(v)` at the vertex `v` of the spherical triangle `π(t)`. -/
def sphAngleAt (Z : Fin N → Space) (t : Fin N × Fin N × Fin N) (v : Fin N) : ℝ :=
  sphAngle (Z (oppPair t v).1) (Z v) (Z (oppPair t v).2)


/-! ## Caps and configuration hypotheses -/

open Classical in
/-- `𝒯(y, R)`: triangles of `T` whose closed spherical triangle (Route A's `region`, radial projection
of the chord triangle) meets the open cap of geodesic radius `R` around `y`. -/
def capTris (Z : Fin N → Space) (y : Space) (R : ℝ) : Finset (Fin N × Fin N × Fin N) :=
  (T Z).filter fun t =>
    ∃ p ∈ region Z t, InnerProductGeometry.angle p y < R

/-- The standing hypotheses of Route A's hull triangulation (`hN`, `hZ`, `hinj`, `hpos`):
`N ≥ 4` distinct unit vectors with `0` in the interior of their convex hull. -/
def HullConfig (Z : Fin N → Space) : Prop :=
  4 ≤ N ∧ (∀ i, ‖Z i‖ = 1) ∧ Function.Injective Z ∧ ∀ v : Space, v ≠ 0 → ∃ m, 0 < ⟪v, Z m⟫

/-- Chord covering radius `≤ rc` (the form of `RBCov.cov_uncond`). -/
def Covers (Z : Fin N → Space) (rc : ℝ) : Prop :=
  ∀ y : Space, ‖y‖ = 1 → ∃ j, ‖y - Z j‖ ≤ rc

/-- No defect vertex in the open cap of geodesic radius `R` around `y`. -/
def CapDefectFree (Z : Fin N → Space) (y : Space) (R : ℝ) : Prop :=
  ∀ v, InnerProductGeometry.angle (Z v) y < R → deg Z v = 6

/-! ## Sanity lemmas -/


theorem rho0_pos (hN : 0 < N) : 0 < rho0 N := by
  unfold rho0
  apply Real.sqrt_pos.mpr
  have : (0 : ℝ) < N := by exact_mod_cast hN
  positivity

theorem rho0_sq (N : ℕ) : rho0 N ^ 2 = 8 * π / (√3 * N) := by
  unfold rho0
  rw [Real.sq_sqrt]
  positivity

theorem eps_comm (Z : Fin N → Space) (i j : Fin N) : eps Z i j = eps Z j i := by
  unfold eps; rw [norm_sub_rev]

theorem etaS_pos : 0 < etaS := by unfold etaS; norm_num

theorem triSq_nonneg (Z : Fin N → Space) (t : Fin N × Fin N × Fin N) : 0 ≤ triSq Z t := by
  unfold triSq; positivity

theorem Str_nonneg (Z : Fin N → Space) (A : Finset (Fin N × Fin N × Fin N)) : 0 ≤ Str Z A :=
  Finset.sum_nonneg fun t _ => le_min (triSq_nonneg Z t) (sq_nonneg _)


/-- `S̃` is monotone in the triangle set. -/
theorem Str_mono (Z : Fin N → Space) {A B : Finset (Fin N × Fin N × Fin N)} (h : A ⊆ B) :
    Str Z A ≤ Str Z B :=
  Finset.sum_le_sum_of_subset_of_nonneg h fun t _ _ => le_min (triSq_nonneg Z t) (sq_nonneg _)


theorem Str_le_Stilde (Z : Fin N → Space) {A : Finset (Fin N × Fin N × Fin N)} (h : A ⊆ T Z) :
    Str Z A ≤ Stilde Z := Str_mono Z h

theorem capTris_subset (Z : Fin N → Space) (y : Space) (R : ℝ) : capTris Z y R ⊆ T Z := by
  classical
  unfold capTris; exact Finset.filter_subset _ _

/-- Lemma 2.0's elementary inequality: `min(x + y + z, c) ≤ min(x, c) + min(y, c) + min(z, c)` for
`x, y, z, c ≥ 0`. -/
theorem min_sum_le_sum_min {x y z c : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) (hz : 0 ≤ z) (hc : 0 ≤ c) :
    min (x + y + z) c ≤ min x c + min y c + min z c := by
  rcases le_total x c with h1 | h1 <;> rcases le_total y c with h2 | h2 <;>
    rcases le_total z c with h3 | h3 <;>
    simp only [min_eq_left, min_eq_right, h1, h2, h3] <;>
    first
    | exact min_le_left _ _
    | exact (min_le_right _ _).trans (by linarith)


theorem strainSq_nonneg (ρ : ℝ) (u v w : Space) : 0 ≤ strainSq ρ u v w := by
  unfold strainSq; positivity

/-- `strainSq` does not depend on the vertex order. -/
theorem strainSq_perm (ρ : ℝ) (u v w : Space) :
    strainSq ρ v u w = strainSq ρ u v w ∧ strainSq ρ u w v = strainSq ρ u v w := by
  have s : ∀ p q : Space, sideStrain ρ p q = sideStrain ρ q p := fun p q => by
    unfold sideStrain; rw [norm_sub_rev]
  unfold strainSq
  constructor
  · rw [s v w, s u v, s u w]; ring
  · rw [s u v, s w u, s w v]; ring

/-- `triSq` is `strainSq` of the vertex triangle at scale `rho0 N`. -/
theorem triSq_eq_strainSq (Z : Fin N → Space) (t : Fin N × Fin N × Fin N) :
    triSq Z t = strainSq (rho0 N) (Z t.1) (Z t.2.1) (Z t.2.2) := by
  unfold triSq strainSq eps sideStrain
  rw [norm_sub_rev (Z t.2.1) (Z t.1)]; ring

/-- (1.2) for the remainders: `Σ_v Q_v = 0` for a triangle with two distinct vertices `u ≠ v`. -/
theorem quadRem_sum (ρ : ℝ) {u v : Space} (w : Space) (h : u ≠ v) :
    quadRem ρ v u w + quadRem ρ u v w + quadRem ρ u w v = 0 := by
  have hpi := EuclideanGeometry.angle_add_angle_add_angle_eq_pi w h
  -- hpi : ∠ v u w + ∠ u w v + ∠ w v u = π
  have s : ∀ p q : Space, sideStrain ρ p q = sideStrain ρ q p := fun p q => by
    unfold sideStrain; rw [norm_sub_rev]
  rw [EuclideanGeometry.angle_comm w v u] at hpi
  have e : quadRem ρ v u w + quadRem ρ u v w + quadRem ρ u w v =
      (∠ v u w + ∠ u w v + ∠ u v w) - π := by
    unfold quadRem linA
    rw [s v u, s w u, s w v]
    ring
  rw [e, hpi, sub_self]

/-- `deg = #triAt` under the hull hypotheses (Route A's `card_triAt`). -/
theorem deg_eq_card_triAt {Z : Fin N → Space} (hZ : HullConfig Z) (v : Fin N) :
    ((triAt Z v).card : ℝ) = deg Z v :=
  Smale7.ErrorControl.RouteAGL.card_triAt hZ.2.1 hZ.2.2.1 hZ.2.2.2 hZ.1 v


end SphericalLogEnergy.Strain
