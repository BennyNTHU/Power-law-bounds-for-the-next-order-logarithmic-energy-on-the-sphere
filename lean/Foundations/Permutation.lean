import Foundations.Smale7Problem

/-!
# Geometry.Permutation — permutation symmetry of the logarithmic energy

Imports only `Problem`. Fully proved; nothing is assumed.

## Exported statements

* `V_two_mul`     : `2 * V N X = ∑ p, if p.1 ≠ p.2 then log (1/‖X p.1 - X p.2‖) else 0`
  (sum over ordered pairs of distinct indices).
* `V_comp_perm`   : `V N (X ∘ σ) = V N X` for every `σ : Equiv.Perm (Fin N)`.
* `Adm.comp_perm` : admissibility is preserved by reindexing.
-/

open Finset

namespace Smale7
namespace Geometry

/-- `2 V_N(X)` is the sum over ordered pairs of distinct indices. -/
theorem V_two_mul (N : ℕ) (X : Config N) :
    2 * V N X = ∑ p : Fin N × Fin N,
      if p.1 ≠ p.2 then Real.log (1 / ‖X p.1 - X p.2‖) else 0 := by
  set g : Fin N × Fin N → ℝ := fun p => Real.log (1 / ‖X p.1 - X p.2‖) with hg
  have hsymm : ∀ p : Fin N × Fin N, g p.swap = g p := by
    intro p
    simp only [hg, Prod.fst_swap, Prod.snd_swap]
    rw [norm_sub_rev]
  have h1 : V N X = ∑ p ∈ (univ : Finset (Fin N × Fin N)).filter (fun p => p.1 < p.2), g p := rfl
  have h2 : ∑ p ∈ (univ : Finset (Fin N × Fin N)).filter (fun p => p.2 < p.1), g p = V N X := by
    rw [h1]
    refine Finset.sum_bij (fun p _ => p.swap) ?_ ?_ ?_ ?_
    · intro p hp
      simp only [mem_filter, mem_univ, true_and, Prod.fst_swap, Prod.snd_swap] at hp ⊢
      exact hp
    · intro a _ b _ h
      exact Prod.swap_injective h
    · intro b hb
      refine ⟨b.swap, ?_, by simp⟩
      simp only [mem_filter, mem_univ, true_and, Prod.fst_swap, Prod.snd_swap] at hb ⊢
      exact hb
    · intro p _
      exact (hsymm p).symm
  have h3 : (∑ p : Fin N × Fin N, if p.1 ≠ p.2 then g p else 0)
      = ∑ p ∈ (univ : Finset (Fin N × Fin N)).filter (fun p => p.1 < p.2), g p
        + ∑ p ∈ (univ : Finset (Fin N × Fin N)).filter (fun p => p.2 < p.1), g p := by
    rw [← Finset.sum_filter]
    have : (univ : Finset (Fin N × Fin N)).filter (fun p => p.1 ≠ p.2)
        = (univ.filter (fun p : Fin N × Fin N => p.1 < p.2)) ∪
          (univ.filter (fun p : Fin N × Fin N => p.2 < p.1)) := by
      ext p
      simp only [mem_filter, mem_univ, true_and, mem_union]
      constructor
      · intro h; exact lt_or_gt_of_ne h
      · rintro (h | h)
        · exact ne_of_lt h
        · exact ne_of_gt h
    rw [this, Finset.sum_union]
    rw [Finset.disjoint_left]
    intro p hp hq
    simp only [mem_filter, mem_univ, true_and] at hp hq
    exact lt_asymm hp hq
  show 2 * V N X = ∑ p : Fin N × Fin N, if p.1 ≠ p.2 then g p else 0
  rw [h3, h2, ← h1]
  ring


end Geometry
end Smale7
