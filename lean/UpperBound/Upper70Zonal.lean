import Mathlib
import UpperBound.RBGlue

/-!
# Paper 2, `D_N ≤ 70 N^{2/3}`: the zonal part with `C₂ = 34` (tree U, item 1 of `U70-lean.md`)

Notes: `tasks/E-in/U70-lean.md`.

`RouteB.Ledger.zonal_upper` uses the per-ring constant `C₂ = 105` (`phi_gap_num`, `N ≥ 3`).
For `N ≥ 1000` the ledger file already proves `C₂ = 34` (`phi_gap_num_large`); here the summary
`zonal_upper` and its north-first transport `RBGlue.zonal_upper_fin` are redone with it.

* `zonal_upper_34` : `E_zonal ≤ A₂(N) + (1/6) log N + 3/2 + Σ_k [m_kπβ_k/12 − ¼m_k log(πβ_k)] + 34K`
  (`N ≥ 1000`, south first, `ℕ`-indexed).
* `zonal_upper_fin_34` : the same for a north-first configuration at zonal heights.
-/

open Real Finset

noncomputable section

namespace Paper2.Upper70

open Smale7.ErrorControl RouteB.Ledger

theorem zonal_upper_34 (N K : ℕ) (m : ℕ → ℕ) (hN : 1000 ≤ N) (hpos : ∀ k < K, 1 ≤ m k)
    (hsum : ∑ k ∈ range K, m k + 2 = N) (hβ : ∀ k < K, betaR N m k ≤ 1.36) :
    Ezonal N K m ≤ A2 N + 1 / 6 * log (N : ℝ) + 3 / 2
      + ∑ k ∈ range K,
          ((m k : ℝ) * π * betaR N m k / 12 - 1 / 4 * (m k : ℝ) * log (π * betaR N m k))
      + 34 * K := by
  rw [ledger_identity N K m hpos hsum]
  have hG := (abs_le.mp (ledger_bound (by omega : 3 ≤ N))).2
  have hk : ∀ k ∈ range K, ((((N - 1 : ℕ) : ℝ) / 4) * Jphi N m k + 1 / 4 * Jg N m k
        - 1 / 4 * (m k : ℝ) * log (π * betaR N m k))
      ≤ ((m k : ℝ) * π * betaR N m k / 12 - 1 / 4 * (m k : ℝ) * log (π * betaR N m k)) + 34 := by
    intro k hk
    rw [mem_range] at hk
    obtain ⟨hm, hblk⟩ := ring_block_of_config hpos hsum hk
    have h1 := phi_gap_num_large N hN m k hm hblk (hβ k hk)
    have h2 := g_gap N m k hm hblk
    linarith
  have hs := sum_le_sum hk
  rw [sum_add_distrib, sum_const, card_range, nsmul_eq_mul] at hs
  linarith

open RBGlue RBUpper in
theorem zonal_upper_fin_34 {K : ℕ} (m : Fin K → ℕ) (hm : ∀ k, 0 < m k) (z : Fin K → ℝ)
    (hz : ∀ k, z k = (Sbelow m k - Sabove m k) / (1 + ∑ i, (m i : ℝ)))
    {N : ℕ} (hN : N = ∑ k, m k + 2) (hN3 : 1000 ≤ N) (hβ : ∀ k, betaF N m z k ≤ 1.36) :
    zonalEnergy m z ≤ RouteB.Ledger.A2 N + 1 / 6 * Real.log (N : ℝ) + 3 / 2
      + ∑ k, ((m k : ℝ) * Real.pi * betaF N m z k / 12
          - 1 / 4 * (m k : ℝ) * Real.log (Real.pi * betaF N m z k))
      + 34 * K := by
  have hpos : ∀ j < K, 1 ≤ revPop m j := by
    intro j hj
    have := revPop_rev m (Fin.rev ⟨j, hj⟩)
    rw [Fin.rev_rev] at this
    simp only at this
    rw [this]; exact hm _
  have hsum : ∑ j ∈ range K, revPop m j + 2 = N := by rw [sum_revPop, hN]
  have hβ' : ∀ j < K, RouteB.Ledger.betaR N (revPop m) j ≤ 1.36 := by
    intro j hj
    have := betaR_revPop m z hz hN (Fin.rev ⟨j, hj⟩)
    rw [Fin.rev_rev] at this
    simp only at this
    rw [this]; exact hβ _
  have h := zonal_upper_34 N K (revPop m) hN3 hpos hsum hβ'
  rw [← zonalEnergy_eq_Ezonal m z hz hN, sum_range_rev] at h
  simp only [betaR_revPop m z hz hN, revPop_rev] at h
  exact h

end Paper2.Upper70
