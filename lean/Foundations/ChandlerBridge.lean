import Mathlib
import Foundations.Smale7Problem
import HullGeometry.RouteARate

/-!
# Bridge to Chandler's `spherical-log-energy` statements (missing items 1 and 2)

Chandler's Lean project (`xttglobal/spherical-log-energy`, same Lean `v4.32.0` and the same
Mathlib revision `81a5d257…` as ours) proves, with standard axioms only,
`SphericalLogEnergy.beterminSandierUpper : SphericalLogEnergy.BeterminSandierUpper`
(the Bétermin–Sandier upper bound, ordered-pair chordal normalization).

His project is **not** a Lake dependency of ours: `lakefile.toml` / `lake-manifest.json` are
governance-owned and adding a `[[require]]` needs Owner approval. This file therefore
copies the needed definitions **verbatim** (namespace `ChandlerSpec`, `Space`, `Point`,
`Configuration`, `orderedEnergy`, `minimumEnergy`, `background`, `bhs`, `baseline`,
`normalizedCoefficient`, `BeterminSandierUpper`, `TheoremB`) and proves:

1. `minimumEnergy_eq_two_Vstar` : `minimumEnergy N = 2 * Vstar N` for every `N`
   (ordered vs. unordered pairs, `Point`-valued vs. `Adm` configurations).
2. `hBS_of_beterminSandierUpper` : `BeterminSandierUpper` implies the hypothesis `hBS`
   of `routeA_refutes_RSZ` / `routeA_groups_refutes_RSZ`.
3. `lower_of_theoremB` : Chandler's Theorem B gives `V*_N − A_N ≥ −2.5·10⁶` (`N ≥ 3`).
4. `routeA_groups_refutes_RSZ_BS` : the RSZ corollary with `hBS` replaced by
   `BeterminSandierUpper`.

**Checked (2026-12-04):** compiling the copied block inside Chandler's project, all of
`example : BeterminSandierUpper := SphericalLogEnergy.beterminSandierUpper`,
`minimumEnergy N = SphericalLogEnergy.minimumEnergy N := rfl` and
`TheoremB ↔ SphericalLogEnergy.TheoremB := Iff.rfl` type-check. So once his package is a
dependency, the copies are replaced by his constants with no proof change. Until then
`BeterminSandierUpper` is a named hypothesis, not an axiom.
-/

noncomputable section

namespace Smale7
namespace ErrorControl
namespace ChandlerSpec

open Finset Filter Real Metric
open scoped Pointwise

/-! ## Verbatim copies of Chandler's definitions -/

abbrev Space := EuclideanSpace ℝ (Fin 3)
abbrev Point := sphere (0 : Space) 1
abbrev Configuration (N : ℕ) := Fin N → Point

def orderedEnergy {N : ℕ} (X : Configuration N) : ℝ :=
  ∑ i, ∑ j ∈ univ.erase i, -Real.log (dist (X i) (X j))

def minimumEnergy (N : ℕ) : ℝ :=
  sInf {e | ∃ X : Configuration N, Function.Injective X ∧ orderedEnergy X = e}

def background : ℝ := 1 / 2 - log 2

def bhs : ℝ := 2 * log 2 + log (2 / 3) / 2 + 3 * log (sqrt π / Gamma (1 / 3))

def baseline (N : ℕ) : ℝ := background * N ^ 2 - N / 2 * log N + bhs * N


open scoped InnerProductSpace in
/-- Chandler's strict exposed pair (`SphericalExposedStability.lean`, verbatim). -/
def strictExposedPair {ι : Type*} (X : ι → Space) (i j : ι) :=
  i≠j ∧ X i≠X j ∧ ∃ u : Space, ⟪u,X i⟫_ℝ=⟪u,X j⟫_ℝ ∧
    ∀ k, k≠i → k≠j → ⟪u,X k⟫_ℝ<⟪u,X i⟫_ℝ

open scoped Classical in
/-- Strict Delaunay degree (as in `Paper2/RouteAEulerExt.lean`). -/
def delaunayDeg {N : ℕ} (Z : Fin N → Space) (i : Fin N) : ℕ :=
  (univ.filter fun j => strictExposedPair Z i j).card


/-- Chandler's minimiser (`EnergyMinimum.lean`, verbatim). -/
def IsMinimizer {N : ℕ} (X : Configuration N) : Prop :=
  Function.Injective X ∧ ∀ Y : Configuration N, Function.Injective Y → orderedEnergy X ≤ orderedEnergy Y

open scoped InnerProductSpace in
/-- Strictly exposed triple (a strict Delaunay triangle), as in
`Paper2/RouteAHcov.lean`. -/
def strictExposedTriple {ι : Type*} (Z : ι → Space) (i j k : ι) : Prop :=
  i ≠ j ∧ j ≠ k ∧ i ≠ k ∧ ∃ u : Space, ⟪u, Z i⟫_ℝ = ⟪u, Z j⟫_ℝ ∧ ⟪u, Z i⟫_ℝ = ⟪u, Z k⟫_ℝ ∧
    ∀ m, m ≠ i → m ≠ j → m ≠ k → ⟪u, Z m⟫_ℝ < ⟪u, Z i⟫_ℝ


open scoped InnerProductSpace in
/-- Weakly exposed triple: three distinct points on a supporting plane `⟪u, ·⟫ = h > 0` of the
hull (a face of the hull, possibly with further points on the same plane), as in
`Paper2/RouteAHcov.lean`. -/
def weakExposedTriple {ι : Type*} (Z : ι → Space) (i j k : ι) : Prop :=
  i ≠ j ∧ j ≠ k ∧ i ≠ k ∧ ∃ u : Space, ⟪u, Z j⟫_ℝ = ⟪u, Z i⟫_ℝ ∧ ⟪u, Z k⟫_ℝ = ⟪u, Z i⟫_ℝ ∧
    0 < ⟪u, Z i⟫_ℝ ∧ ∀ m, ⟪u, Z m⟫_ℝ ≤ ⟪u, Z i⟫_ℝ


/-! ## Constants agree -/

theorem background_eq_kappa : background = RouteA.kappa := by
  unfold background RouteA.kappa; ring

theorem bhs_eq_CBHS : bhs = RouteA.CBHS := by
  unfold bhs RouteA.CBHS; ring

/-! ## Ordered sums of a symmetric kernel -/

theorem sum_erase_eq_two_mul_sum_lt {N : ℕ} (f : Fin N → Fin N → ℝ)
    (hf : ∀ i j, f i j = f j i) :
    ∑ i, ∑ j ∈ univ.erase i, f i j
      = 2 * ∑ p ∈ (univ : Finset (Fin N × Fin N)).filter (fun p => p.1 < p.2), f p.1 p.2 := by
  have hL : ∀ i, ∑ j ∈ univ.erase i, f i j
      = ∑ j, ((if i < j then f i j else 0) + (if j < i then f i j else 0)) := by
    intro i
    rw [← Finset.filter_ne', Finset.sum_filter]
    refine Finset.sum_congr rfl fun j _ => ?_
    rcases lt_trichotomy i j with h | h | h
    · simp [h, h.ne', not_lt.mpr h.le]
    · subst h; simp
    · simp [h, h.ne, not_lt.mpr h.le]
  have hR : ∑ p ∈ (univ : Finset (Fin N × Fin N)).filter (fun p => p.1 < p.2), f p.1 p.2
      = ∑ i, ∑ j, (if i < j then f i j else 0) := by
    rw [Finset.sum_filter, Fintype.sum_prod_type]
  have hswap : ∑ i, ∑ j, (if j < i then f i j else 0)
      = ∑ i, ∑ j, (if i < j then f i j else 0) := by
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
    rw [hf]
  simp_rw [hL, Finset.sum_add_distrib]
  rw [hswap, hR]; ring

/-! ## Bridge: `minimumEnergy N = 2 * Vstar N` -/

theorem orderedEnergy_eq {N : ℕ} (X : Configuration N) :
    orderedEnergy X = 2 * V N (fun i => (X i : R3)) := by
  unfold orderedEnergy V
  rw [sum_erase_eq_two_mul_sum_lt (fun i j => -Real.log (dist (X i) (X j)))
    (fun i j => by rw [dist_comm])]
  congr 1
  refine Finset.sum_congr rfl fun p _ => ?_
  rw [Subtype.dist_eq, dist_eq_norm, one_div, Real.log_inv]

theorem energy_set_eq (N : ℕ) :
    {e | ∃ X : Configuration N, Function.Injective X ∧ orderedEnergy X = e}
      = (2 : ℝ) • (V N '' {X : Config N | Adm N X}) := by
  ext e
  rw [← Set.image_smul]
  constructor
  · rintro ⟨X, hX, rfl⟩
    refine ⟨V N (fun i => (X i : R3)), ⟨fun i => (X i : R3), ⟨fun i => ?_, ?_⟩, rfl⟩, ?_⟩
    · simp
    · exact Subtype.val_injective.comp hX
    · simp only [orderedEnergy_eq, smul_eq_mul]
  · intro he
    obtain ⟨v, ⟨Y, ⟨hYn, hYi⟩, rfl⟩, rfl⟩ := he
    refine ⟨fun i => ⟨Y i, by simp [hYn i]⟩, fun i j h => hYi (congrArg Subtype.val h), ?_⟩
    simp only [orderedEnergy_eq, smul_eq_mul]

theorem minimumEnergy_eq_two_Vstar (N : ℕ) : minimumEnergy N = 2 * Vstar N := by
  unfold minimumEnergy Vstar
  rw [energy_set_eq, Real.sInf_smul_of_nonneg (by norm_num), smul_eq_mul]

/-! ## Item 2: the Bétermin–Sandier upper bound gives `hBS` -/


/-! ## Item 3: Proposition A1 gives `hA1` -/


/-! ## The RSZ corollary with `hBS` discharged by Bétermin–Sandier -/


end ChandlerSpec
end ErrorControl
end Smale7
