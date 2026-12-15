import Mathlib
import UpperBound.RBUStar
import UpperBound.Upper70Zonal
import UpperBound.Upper70Terrace
import UpperBound.Upper70Cross

/-!
# Paper 2, `D_N ≤ 70 N^{2/3}`: U★ with the sharp Lean constants

`RBUStar.ustar_energy` with
* `C₂ = 34` (`Upper70.zonal_upper_fin_34`, `N ≥ 1000`) instead of 105;
* `C₃ ≤ 19` (`Upper70.C3_le_19`, from `55M ≤ n`, which (H2) gives for `N ≥ 12900`) instead of 1500;
* U4 as `Upper70.cross_le'`: `0.6066 Σ M_t + (3/2)((7/4)N^{1/4} + 1.06)²` instead of
  `(2/3) Σ M_t + 10√N + 122500`.

* `zr_m_le55` : `55 m_k ≤ N − 1` under `ZR` and `N ≥ 12900`.
* `ustar_energy'`, `ustar_strain'` (the latter under `RouteB.Strain.HCS`):
  `V*_N ≤ A_N + Σ_k m_k(β_k − β₀)² + (c⁺ + 0.6066)·Σ_{t∈τ(univ)} M_t + 53 K
     + (3/2)((7/4)N^{1/4} + 1.06)² + (3/2 − C_BHS) + (1/6) log N`.
-/

open Finset

noncomputable section

namespace Paper2.Upper70

open Smale7 Smale7.ErrorControl RBUpper RBGlue RBUStar

variable {K : ℕ}

/-- `55 m_k ≤ N − 1` from (H2) and `N ≥ 12900` (`m ≤ (5/4)√(s₀N)`). -/
theorem zr_m_le55 {N : ℕ} {m : Fin K → ℕ} {z : Fin K → ℝ} (h : ZR N m z) (hN : 12900 ≤ N)
    (k : Fin K) : 55 * (m k : ℝ) ≤ (N : ℝ) - 1 := by
  have h1 := h.hi k k.isLt
  rw [natExt_fin, natExt_fin] at h1
  have hs := RBCrossGlue.s0_le
  have hs0 := RBCrossGlue.s0_ge
  have hNr : (12900 : ℝ) ≤ N := by exact_mod_cast hN
  have hz : 0 ≤ z k ^ 2 := sq_nonneg _
  have hsN : 0 ≤ RBCrossGlue.s0 * N := by positivity
  have h2 : 16 * (m k : ℝ) ^ 2 ≤ 25 * (RBCrossGlue.s0 * N) := by nlinarith [mul_nonneg hsN hz]
  have h3 : (55 * (m k : ℝ)) ^ 2 ≤ ((N : ℝ) - 1) ^ 2 := by nlinarith
  exact (pow_le_pow_iff_left₀ (by positivity) (by linarith) two_ne_zero).mp h3

/-- **U4 in `pairTerm` form**, sharp constants. -/
theorem cross_pairTerm_le' {N : ℕ} (m : Fin K → ℕ) (z α : Fin K → ℝ) (h : ZR N m z)
    (τ : Fin K → ℕ) (hτ : Monotone τ) (Mb : ℕ → ℕ) (hmM : ∀ k, m k = Mb (τ k)) :
    ∑ q ∈ univ.filter (fun q : Fin K × Fin K => q.1 < q.2 ∧ τ q.1 ≠ τ q.2),
        pairTerm m z α q.1 q.2 ≤
      0.6066 * ∑ t ∈ univ.image τ, (Mb t : ℝ)
        + 3 / 2 * (7 / 4 * Real.sqrt (Real.sqrt N) + 1.06) ^ 2 := by
  have hc := cross_le' h τ hτ (fun t => (Mb t : ℝ))
    (fun a => by simp only [natExt_fin, hmM]) (fun a b => ringChi (m a) (m b) (α a) (α b))
  simp only [natExt_fin] at hc
  exact hc

/-- **U★, energy form, sharp constants** (`N ≥ 12900`). -/
theorem ustar_energy' (m : Fin K → ℕ) (z α : Fin K → ℝ)
    (hz : ∀ k, z k = (Sbelow m k - Sabove m k) / (1 + ∑ i, (m i : ℝ)))
    (hα : ∀ k, α k = (((k : ℕ) % 2 : ℕ) : ℝ) / (2 * m k))
    (τ : Fin K → ℕ) (hτ : Monotone τ) (Mb start len : ℕ → ℕ) (hmM : ∀ k, m k = Mb (τ k))
    (hB : ∀ t ∈ univ.image τ, IsBlock τ start len t)
    {N : ℕ} (hN : N = ∑ k, m k + 2) (h : ZR N m z) (hN0 : 12900 ≤ N) :
    zonalEnergy m z + multEnergy m z α ≤
      RouteA.AN N + ∑ k, (m k : ℝ) * RouteB.Strain.Phi (betaF N m z k)
        + (RouteB.Terrace.cplus + 0.6066) * ∑ t ∈ univ.image τ, (Mb t : ℝ)
        + 53 * K + 3 / 2 * (7 / 4 * Real.sqrt (Real.sqrt N) + 1.06) ^ 2
        + (3 / 2 - RouteA.CBHS) + 1 / 6 * Real.log N := by
  have hm := zr_pos h
  -- U2 with `C₂ = 34`
  have hzon := zonal_upper_fin_34 m hm z hz hN (by omega) fun k => by
    have := (zr_beta h k).2
    unfold RouteB.Terrace.betaPlus at this
    linarith
  -- U3 per block with `C₃ ≤ 19`
  have hn1 : (1 : ℝ) ≤ 1 + ∑ i, (m i : ℝ) := by
    have : (0 : ℝ) ≤ ∑ i, (m i : ℝ) := by positivity
    linarith
  have hnN := cast_sub_one m hN
  have hNr : (12900 : ℝ) ≤ N := by exact_mod_cast hN0
  have hEin : ∀ t ∈ univ.image τ,
      RouteB.Terrace.Ein (Mb t) (1 + ∑ i, (m i : ℝ)) (u0B m Mb start t) (len t) ≤
        (Mb t : ℝ) * ∑ i ∈ range (len t), RouteB.Strain.bsum
            (RouteB.Terrace.betaT (Mb t) (1 + ∑ i, (m i : ℝ)) N (u0B m Mb start t) i)
          + (Mb t : ℝ) * RouteB.Terrace.cplus + 19 * (len t : ℝ) := by
    intro t ht
    have hT := terraceHyp_block m z h hN hz τ Mb start len hmM ht (hB t ht)
    have h1 := RouteB.Terrace.terrace_upper hT
    obtain ⟨k1, -, hk1⟩ := mem_image.mp ht
    have h55 : 55 * (Mb t : ℝ) ≤ 1 + ∑ i, (m i : ℝ) := by
      have := zr_m_le55 h hN0 k1
      rw [hmM, hk1] at this
      linarith
    have h2 := mul_le_mul_of_nonneg_right (C3_le_19 hT h55 (by linarith))
      (Nat.cast_nonneg (α := ℝ) (len t))
    linarith
  have hS1 := sum_le_sum hEin
  rw [sum_add_distrib, sum_add_distrib, sum_blocks_bsum m hm z hz τ Mb start len hmM hB N,
    ← sum_mul, ← mul_sum, sum_len_eq τ start len hB] at hS1
  rw [← sameBlock_eq_sum_Ein m hm z α hz hα τ Mb start len hmM hB] at hS1
  -- U4
  have hX := cross_pairTerm_le' m z α h τ hτ Mb hmM
  -- ψ assembly and the linear term
  have hpsi := psi_assembly m (betaF N m z) hN
  have hlin := A2_add_linear N
  rw [multEnergy_split2 m z α τ]
  linarith

/-- **U★ + U5, sharp constants** (`HCS`, `N ≥ 12900`). -/
theorem ustar_strain' (hCS : RouteB.Strain.HCS) (m : Fin K → ℕ) (z α : Fin K → ℝ)
    (hz : ∀ k, z k = (Sbelow m k - Sabove m k) / (1 + ∑ i, (m i : ℝ)))
    (hα : ∀ k, α k = (((k : ℕ) % 2 : ℕ) : ℝ) / (2 * m k))
    (τ : Fin K → ℕ) (hτ : Monotone τ) (Mb start len : ℕ → ℕ) (hmM : ∀ k, m k = Mb (τ k))
    (hB : ∀ t ∈ univ.image τ, IsBlock τ start len t)
    {N : ℕ} (hN : N = ∑ k, m k + 2) (h : ZR N m z) (hN0 : 12900 ≤ N) :
    Vstar N ≤
      RouteA.AN N + ∑ k, (m k : ℝ) * (betaF N m z k - RouteB.Strain.beta0) ^ 2
        + (RouteB.Terrace.cplus + 0.6066) * ∑ t ∈ univ.image τ, (Mb t : ℝ)
        + 53 * K + 3 / 2 * (7 / 4 * Real.sqrt (Real.sqrt N) + 1.06) ^ 2
        + (3 / 2 - RouteA.CBHS) + 1 / 6 * Real.log N := by
  have h1 := (Vstar_le_split m z α (zr_pos h) (zr_mem h) (zr_anti h) hN).trans
    (ustar_energy' m z α hz hα τ hτ Mb start len hmM hB hN h hN0)
  have h2 := sum_Phi_le hCS m z h
  linarith

end Paper2.Upper70
