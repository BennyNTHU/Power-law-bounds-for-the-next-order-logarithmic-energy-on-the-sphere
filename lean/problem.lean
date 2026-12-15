import Mathlib

/-!
# Theorem 1.1: the statement

Let `V*_N` be the minimal logarithmic energy of `N` points on the unit sphere `S² ⊂ ℝ³` and
`A_N = (κ/2) N² − ¼ N log N + (C_BHS/2) N` the three-term Brauchart–Hardin–Saff expression. Then
`D_N = V*_N − A_N` satisfies

  `5.21·10⁻⁹ · N^{1/3} − 124 ≤ D_N` for `N ≥ 3.1·10¹⁵`, and `D_N ≤ 70 · N^{2/3}` for `N ≥ 2`.

This file contains only definitions and the statement `Theorem_1_1`. It imports nothing but
Mathlib.
-/

open Finset

namespace Paper2

/-- Ambient space `ℝ³` with the Euclidean norm. -/
abbrev R3 := EuclideanSpace ℝ (Fin 3)

/-- `N` points of `ℝ³`. -/
abbrev Config (N : ℕ) := Fin N → R3

/-- Admissible configurations: every point lies exactly on the unit sphere and the points are
pairwise distinct. -/
def Adm (N : ℕ) (X : Config N) : Prop :=
  (∀ i, ‖X i‖ = 1) ∧ Function.Injective X

/-- Logarithmic energy `V_N(X) = ∑_{i<j} log (1 / ‖xᵢ − xⱼ‖)`: natural logarithm, Euclidean
chordal distance, each unordered pair counted once. -/
noncomputable def V (N : ℕ) (X : Config N) : ℝ :=
  ∑ p ∈ (univ : Finset (Fin N × Fin N)).filter (fun p => p.1 < p.2),
    Real.log (1 / ‖X p.1 - X p.2‖)

/-- The minimal energy `V*_N = inf { V_N(Y) | Y admissible }`. -/
noncomputable def Vstar (N : ℕ) : ℝ :=
  sInf (V N '' {X : Config N | Adm N X})

/-- The Brauchart–Hardin–Saff constant
`C_BHS = 2 log 2 + ½ log(2/3) + 3 log(√π / Γ(1/3))`. -/
noncomputable def CBHS : ℝ :=
  2 * Real.log 2 + (1 / 2) * Real.log (2 / 3) + 3 * Real.log (√Real.pi / Real.Gamma (1 / 3))

/-- `κ = 1/2 − log 2`. -/
noncomputable def kappa : ℝ := 1 / 2 - Real.log 2

/-- The three-term Brauchart–Hardin–Saff expression, in the unordered-pair normalization of `V`:
`A_N = (κ/2) N² − ¼ N log N + (C_BHS/2) N`. -/
noncomputable def AN (N : ℕ) : ℝ :=
  kappa / 2 * (N : ℝ) ^ 2 - (1 / 4) * N * Real.log N + CBHS / 2 * N

/-- **Theorem 1.1.** `5.21·10⁻⁹ · N^{1/3} − 124 ≤ V*_N − A_N` for every `N ≥ 3.1·10¹⁵`, and
`V*_N ≤ A_N + 70 · N^{2/3}` for every `N ≥ 2`. -/
def Theorem_1_1 : Prop :=
  (∀ N : ℕ, 31 * 10 ^ 14 ≤ N →
      521 / 10 ^ 11 * (N : ℝ) ^ ((1 : ℝ) / 3) - 124 ≤ Vstar N - AN N) ∧
    ∀ N : ℕ, 2 ≤ N → Vstar N ≤ AN N + 70 * (N : ℝ) ^ ((2 : ℝ) / 3)

end Paper2
