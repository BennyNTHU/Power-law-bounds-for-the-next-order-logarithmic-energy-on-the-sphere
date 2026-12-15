import Foundations.Smale7Problem

/-!
# ErrorControl.PairCount — the sharper pair-count lower bound `V_N^* ≥ -(N(N-1)/2) log 2`

Status: `FORMALIZED` once checked at a named commit; **no claim about Smale's Seventh Problem**.

The crude bound `V_N ≥ -N² log 2` of `EnergyBounds` bounds the number of pairs `i < j` by `N²`.
Here the exact count `2 · #{i < j} ≤ N(N-1)` is proved, giving
`V_N(X) ≥ -(N(N-1)/2) log 2` and the same bound for `V_N^*`.
-/

open Finset

namespace Smale7
namespace ErrorControl

/-- The number of pairs `i < j` is at most `N (N-1) / 2` (stated as `2 · # ≤ N² - N`). -/
theorem card_lt_pairs_mul_two (N : ℕ) :
    2 * ((univ : Finset (Fin N × Fin N)).filter (fun p => p.1 < p.2)).card ≤ N * N - N := by
  set A := (univ : Finset (Fin N × Fin N)).filter (fun p => p.1 < p.2) with hA
  set B := (univ : Finset (Fin N × Fin N)).filter (fun p => p.2 < p.1) with hB
  have hAB : A.card = B.card := by
    apply Finset.card_bij (fun p _ => p.swap)
    · intro p hp
      simp only [hA, hB, mem_filter, mem_univ, true_and, Prod.fst_swap, Prod.snd_swap] at hp ⊢
      exact hp
    · intro p _ q _ h
      exact Prod.swap_injective h
    · intro q hq
      refine ⟨q.swap, ?_, by simp⟩
      simp only [hA, hB, mem_filter, mem_univ, true_and] at hq ⊢
      exact hq
  have hdisj : Disjoint A B := by
    rw [Finset.disjoint_left]
    intro p hpA hpB
    simp only [hA, hB, mem_filter, mem_univ, true_and] at hpA hpB
    exact lt_asymm hpA hpB
  have hsub : A ∪ B ⊆ (univ : Finset (Fin N)).offDiag := by
    intro p hp
    rcases Finset.mem_union.1 hp with h | h
    · simp only [hA, mem_filter, mem_univ, true_and] at h
      simp [Finset.mem_offDiag, h.ne]
    · simp only [hB, mem_filter, mem_univ, true_and] at h
      simp [Finset.mem_offDiag, h.ne']
  have h1 := Finset.card_le_card hsub
  rw [Finset.card_union_of_disjoint hdisj, Finset.offDiag_card] at h1
  simp only [Finset.card_univ, Fintype.card_fin] at h1
  omega


end ErrorControl
end Smale7
