import Foundations.PairCount

/-!
# ErrorControl.Existence — admissible configurations exist for every `N`

Status: `FORMALIZED` once checked at a named commit; **no claim about Smale's Seventh Problem**.

For every `N`, `N` distinct points of the unit sphere are given on a half great circle
`θ_i = i π / (N+1) ∈ [0, π)`, where `cos` is injective.  This discharges the nonemptiness
hypothesis `hne` used in `neg_pairs_le_Vstar` and the small-`N` reductions.
-/

open Finset

namespace Smale7
namespace ErrorControl

/-- `N` points on a half great circle of the unit sphere. -/
noncomputable def arcConfig (N : ℕ) : Config N := fun i =>
  !₂[Real.cos ((i : ℕ) * Real.pi / (N + 1)), Real.sin ((i : ℕ) * Real.pi / (N + 1)), 0]

theorem arcConfig_adm (N : ℕ) : Adm N (arcConfig N) := by
  refine ⟨?_, ?_⟩
  · intro i
    unfold arcConfig
    rw [EuclideanSpace.norm_eq, Fin.sum_univ_three]
    simp [add_comm]
  · intro i j h
    have h0 := congrArg (fun x : R3 => x 0) h
    simp only [arcConfig] at h0
    simp at h0
    have hN : (0 : ℝ) < (N : ℝ) + 1 := by positivity
    have hi : ((i : ℕ) : ℝ) < (N : ℝ) + 1 := by
      have := i.isLt
      have : ((i : ℕ) : ℝ) < (N : ℝ) := by exact_mod_cast this
      linarith
    have hj : ((j : ℕ) : ℝ) < (N : ℝ) + 1 := by
      have := j.isLt
      have : ((j : ℕ) : ℝ) < (N : ℝ) := by exact_mod_cast this
      linarith
    have hmem : ∀ k : ℕ, (k : ℝ) < (N : ℝ) + 1 →
        ((k : ℝ) * Real.pi / ((N : ℝ) + 1)) ∈ Set.Icc 0 Real.pi := by
      intro k hk
      constructor
      · positivity
      · rw [div_le_iff₀ hN]
        nlinarith [Real.pi_pos]
    have := Real.injOn_cos (hmem _ hi) (hmem _ hj) h0
    rw [div_left_inj' hN.ne', mul_left_inj' Real.pi_ne_zero] at this
    exact Fin.ext (by exact_mod_cast this)

/-- Admissible configurations exist for every `N`. -/
theorem adm_nonempty (N : ℕ) : {X : Config N | Adm N X}.Nonempty :=
  ⟨arcConfig N, arcConfig_adm N⟩

end ErrorControl
end Smale7
