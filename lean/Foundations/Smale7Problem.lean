import Mathlib

/-!
# Definitions from section 1 of the Smale7 specification

Unit sphere, admissible configurations, logarithmic energy `V` and minimal energy `Vstar`,
copied from `lean/Problem.lean` of the Smale7 repository (only the definitions that the proof uses).
-/

open Finset

namespace Smale7

/-! ## 1. Sphere, admissible configurations, energy -/

/-- Ambient space `ℝ³` with the Euclidean norm. -/
abbrev R3 := EuclideanSpace ℝ (Fin 3)

/-- `N` points of `ℝ³`. -/
abbrev Config (N : ℕ) := Fin N → R3

/-- Admissible configurations: every point lies *exactly* on the unit sphere and the points are
pairwise distinct (injective). No tolerance. -/
def Adm (N : ℕ) (X : Config N) : Prop :=
  (∀ i, ‖X i‖ = 1) ∧ Function.Injective X

/-- Logarithmic energy `V_N(X) = ∑_{i<j} log (1 / ‖xᵢ - xⱼ‖)`: natural logarithm, Euclidean chordal
distance, each unordered pair `i < j` counted once.  (Meaningful for `Adm`: injectivity makes every
distance positive, so `Real.log 0 = 0` is never used.) -/
noncomputable def V (N : ℕ) (X : Config N) : ℝ :=
  ∑ p ∈ (univ : Finset (Fin N × Fin N)).filter (fun p => p.1 < p.2),
    Real.log (1 / ‖X p.1 - X p.2‖)

/-- `V_N^* = inf { V_N(Y) | Y admissible }`.  Minimizers are not assumed to exist or be unique;
attainment and nonemptiness/boundedness (B1–B6) are **unproved** obligations. -/
noncomputable def Vstar (N : ℕ) : ℝ :=
  sInf (V N '' {X : Config N | Adm N X})


end Smale7
