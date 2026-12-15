import Foundations.Existence

/-!
# ErrorControl.Jensen — a concavity lower bound `V_N^* ≥ -(N(N-1)/4) log (2N/(N-1))`

Status: `FORMALIZED` once checked at a named commit; **no claim about Smale's Seventh Problem**.

For unit vectors, `∑_{i<j} ‖xᵢ - xⱼ‖² = N² - ‖∑ xᵢ‖² ≤ N²`.  With `M = N(N-1)/2` pairs and
`a = N²/M`, the tangent inequality `log y ≤ y - 1` applied to `d²/a` and summed gives
`∑_{i<j} log d_ij² ≤ M log a`, i.e. `V_N(X) ≥ -(M/2) log a`.
-/

open Finset

namespace Smale7
namespace ErrorControl

/-- The pairs `i < j`. -/
abbrev ltPairs (N : ℕ) : Finset (Fin N × Fin N) :=
  (univ : Finset (Fin N × Fin N)).filter (fun p => p.1 < p.2)

/-- Exact pair count: `2 · #{i < j} = N² - N`. -/
theorem two_mul_card_ltPairs (N : ℕ) : 2 * (ltPairs N).card = N * N - N := by
  have hle : 2 * (ltPairs N).card ≤ N * N - N := card_lt_pairs_mul_two N
  set A := ltPairs N with hA
  set B := (univ : Finset (Fin N × Fin N)).filter (fun p => p.2 < p.1) with hB
  have hAB : A.card = B.card := by
    apply Finset.card_bij (fun p _ => p.swap)
    · intro p hp
      simp only [hA, hB, ltPairs, mem_filter, mem_univ, true_and, Prod.fst_swap,
        Prod.snd_swap] at hp ⊢
      exact hp
    · intro p _ q _ h
      exact Prod.swap_injective h
    · intro q hq
      refine ⟨q.swap, ?_, by simp⟩
      simp only [hA, hB, ltPairs, mem_filter, mem_univ, true_and] at hq ⊢
      exact hq
  have hsub : (univ : Finset (Fin N)).offDiag ⊆ A ∪ B := by
    intro p hp
    simp only [Finset.mem_offDiag, mem_univ, true_and] at hp
    rcases lt_or_gt_of_ne hp with h | h
    · exact Finset.mem_union_left _ (by simpa [hA, ltPairs] using h)
    · exact Finset.mem_union_right _ (by simpa [hB] using h)
  have h1 := Finset.card_le_card hsub
  have h2 := Finset.card_union_le A B
  rw [Finset.offDiag_card] at h1
  simp only [Finset.card_univ, Fintype.card_fin] at h1
  have h3 : N * N - N ≤ 2 * A.card := by omega
  omega


/-- Symmetrization: the ordered-pair sum is twice the `i < j` sum. -/
theorem sum_all_eq_two_mul {N : ℕ} (f : Fin N × Fin N → ℝ) (hsymm : ∀ p, f p.swap = f p)
    (hdiag : ∀ i, f (i, i) = 0) :
    ∑ p : Fin N × Fin N, f p = 2 * ∑ p ∈ ltPairs N, f p := by
  have h1 : ∀ p : Fin N × Fin N, f p = (if p.1 < p.2 then f p else 0)
      + (if p.2 < p.1 then f p else 0) := by
    intro p
    rcases lt_trichotomy p.1 p.2 with h | h | h
    · simp [h, h.not_gt]
    · have : p = (p.1, p.1) := Prod.ext rfl h.symm
      rw [this, hdiag]; simp
    · simp [h, h.not_gt]
  have h2 : ∑ p : Fin N × Fin N, f p = ∑ p : Fin N × Fin N, (if p.1 < p.2 then f p else 0)
      + ∑ p : Fin N × Fin N, (if p.2 < p.1 then f p else 0) := by
    rw [← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl (fun p _ => h1 p)
  rw [h2, ← Finset.sum_filter, ← Finset.sum_filter]
  have h3 : ∑ p ∈ (univ : Finset (Fin N × Fin N)).filter (fun p => p.2 < p.1), f p
      = ∑ p ∈ ltPairs N, f p := by
    refine Finset.sum_nbij' Prod.swap Prod.swap ?_ ?_ (by simp) (by simp) ?_
    · intro p hp
      simp only [ltPairs, mem_filter, mem_univ, true_and, Prod.fst_swap, Prod.snd_swap] at hp ⊢
      exact hp
    · intro p hp
      simp only [ltPairs, mem_filter, mem_univ, true_and, Prod.fst_swap, Prod.snd_swap] at hp ⊢
      exact hp
    · intro p _
      exact (hsymm p).symm
  rw [h3]; ring


end ErrorControl
end Smale7
