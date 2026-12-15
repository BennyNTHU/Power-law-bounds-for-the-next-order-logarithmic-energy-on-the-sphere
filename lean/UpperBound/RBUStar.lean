import Mathlib
import UpperBound.RBGlue
import UpperBound.RBCrossGlue
import UpperBound.RBStrainE2

/-!
# Route B, U★: the configuration-level upper bound

Notes: `tasks/active/RB-U7-notes.md` §2 (paper U★) and §U★-Lean (this file).

A general ring configuration `m : Fin K → ℕ`, `z α : Fin K → ℝ` (north first) with
* zonal heights `hz : ∀ k, z k = (S′_k - S_k)/(1 + Σ m)` and the parity stagger `hα`;
* blocks as data: a monotone `τ : Fin K → ℕ`, populations `m k = Mb (τ k)`, and every block an
  interval `IsBlock τ start len t`;
* the U4 hypotheses (H1) zonal steps, (H2) strain `|σ_k| ≤ 1/4`, (H4) `N ≥ 2000`, as
  `RBCrossGlue.ZonalRings K N m' z'` for the ℕ-indexed extensions `m' = natExt m 0`,
  `z' = natExt z 0` (`ZR N m z`);
* `N = Σ m + 2`.

Main results:
* `ustar_energy` / **`ustar`**:
  `V N (ringConfig) = E_zonal + E_mult ≤ A_N + Σ_k m_kΦ(β_k) + (c⁺ + 2/3)·Σ_{t∈τ(univ)} M_t
     + 1605·K + 10·√N + (245003/2 − C_BHS) + (1/6)·log N`,
  with `β_k = betaF N m z k = m_k²/(πN(1 − z_k²))`, `c⁺ = RouteB.Terrace.cplus ≈ 0.0583`.
  Constants: `C₂ = 105` (`zonal_upper_fin`), `C₃ ≤ 1500` (`C3_le`), `1605 = 105 + 1500`;
  `2/3`, `10`, `122500` (`cross_le_sqrt`); `3/2` (`ledger_bound`); `−C_BHS` (linear term,
  `A2_add_linear`).  `ustar_Vstar`: the same bound for `Vstar N`.
* **`ustar_strain`** (under `RouteB.Strain.HCS`): the same with `Σ m_kΦ(β_k)` replaced by
  `Σ m_k(β_k − β₀)²` (`strain_bound0` ring by ring).
* Supporting: `natExt`, `zr_pos`, `zr_mem`, `zr_anti`, `zr_m_le`, `zr_beta` (the β window
  `[0.487, 1.354]` from (H2)), `betaT_block` (`betaT = betaF` on a block), `terraceHyp_block`
  (`TerraceHyp` per block), `multEnergy_split2`, `cross_pairTerm_le`, `sum_len_eq`.
* `zr_of_zonal`: `ZR N m z` from zonal heights, `N = Σ m + 2`, `N ≥ 2000` and the strain (H2)
  alone ((H1) is derived from `hz`).
-/

open Finset

noncomputable section

namespace Smale7
namespace ErrorControl
namespace RBUStar

open RBUpper RBGlue

variable {K : ℕ}

/-! ## Index bridge to `RBCrossGlue` -/

/-- ℕ-indexed extension of a `Fin K`-indexed family (value `d` for `j ≥ K`). -/
def natExt {β : Type*} (f : Fin K → β) (d : β) (j : ℕ) : β :=
  if h : j < K then f ⟨j, h⟩ else d

theorem natExt_fin {β : Type*} (f : Fin K → β) (d : β) (k : Fin K) :
    natExt f d (k : ℕ) = f k := by
  unfold natExt; rw [dif_pos k.isLt]

/-- The U4 hypotheses (H1), (H2), (H4) of `RBCrossGlue` for a `Fin K`-indexed configuration. -/
abbrev ZR (N : ℕ) (m : Fin K → ℕ) (z : Fin K → ℝ) : Prop :=
  RBCrossGlue.ZonalRings K (N : ℝ) (natExt m 0) (natExt z 0)

section ZR

variable {N : ℕ} {m : Fin K → ℕ} {z : Fin K → ℝ}

theorem zr_pos (h : ZR N m z) (k : Fin K) : 0 < m k := by
  have := h.m_pos k k.isLt; rwa [natExt_fin] at this

theorem zr_mem (h : ZR N m z) (k : Fin K) : -1 < z k ∧ z k < 1 := by
  have h1 := h.neg_one_lt_z k k.isLt
  have h2 := h.z_lt_one k k.isLt
  rw [natExt_fin] at h1 h2
  exact ⟨h1, h2⟩

theorem zr_anti (h : ZR N m z) : StrictAnti z := by
  intro a b hab
  have := h.z_strict (Fin.lt_def.mp hab) b.isLt
  rwa [natExt_fin, natExt_fin] at this

theorem zr_m_le (h : ZR N m z) (k : Fin K) : 20 * (m k : ℝ) ≤ (N : ℝ) - 1 := by
  have := h.m_le k k.isLt; rwa [natExt_fin] at this

/-- The β window `[0.487, 1.354]` of `TerraceHyp` from (H2) (`9√3/32 ≥ 0.487`,
`25√3/32 ≤ 1.354`). -/
theorem zr_beta (h : ZR N m z) (k : Fin K) :
    RouteB.Strain.betaMinus ≤ betaF N m z k ∧ betaF N m z k ≤ RouteB.Terrace.betaPlus := by
  have hlo := h.lo k k.isLt
  have hhi := h.hi k k.isLt
  rw [natExt_fin, natExt_fin] at hlo hhi
  obtain ⟨h1, h2⟩ := zr_mem h k
  have hw : 0 < 1 - z k ^ 2 := by nlinarith
  have hN0 : (0 : ℝ) < N := by linarith [h.hN]
  have hP : 0 < Real.pi * N * (1 - z k ^ 2) := by positivity
  have e : RBCrossGlue.s0 * N * (1 - z k ^ 2) =
      Real.sqrt 3 / 2 * (Real.pi * N * (1 - z k ^ 2)) := by
    unfold RBCrossGlue.s0; ring
  rw [e] at hlo hhi
  have h3a : (1732 : ℝ) / 1000 ≤ Real.sqrt 3 := Real.le_sqrt_of_sq_le (by norm_num)
  have h3b : Real.sqrt 3 ≤ (17321 : ℝ) / 10000 := by
    rw [Real.sqrt_le_left (by norm_num)]; norm_num
  have ha := mul_le_mul_of_nonneg_right h3a hP.le
  have hb := mul_le_mul_of_nonneg_right h3b hP.le
  unfold betaF RouteB.Strain.betaMinus RouteB.Terrace.betaPlus
  constructor
  · rw [le_div_iff₀ hP]; linarith
  · rw [div_le_iff₀ hP]; linarith

end ZR

/-! ## Blocks: `betaT = betaF`, `TerraceHyp` -/

/-- On block `t`, the `betaT` of `RBTerrace` at local index `k − start t` is `betaF` of ring `k`. -/
theorem betaT_block (m : Fin K → ℕ) (z : Fin K → ℝ)
    (hz : ∀ k, z k = (Sbelow m k - Sabove m k) / (1 + ∑ i, (m i : ℝ)))
    (τ : Fin K → ℕ) (Mb start len : ℕ → ℕ) (hmM : ∀ k, m k = Mb (τ k)) {t : ℕ}
    (hB : IsBlock τ start len t) {k : Fin K} (hk : τ k = t) (N : ℕ) :
    RouteB.Terrace.betaT (Mb t) (1 + ∑ i, (m i : ℝ)) N (u0B m Mb start t) ((k : ℕ) - start t) =
      betaF N m z k := by
  obtain ⟨hu, hv, hzk⟩ := zonal_block m z hz τ Mb start len hmM hB hk
  have hn : (0 : ℝ) < 1 + ∑ i, (m i : ℝ) := by positivity
  have := Sabove_ge_one' m k
  have := Sbelow_ge_one' m k
  have hm0 : (0 : ℝ) ≤ m k := Nat.cast_nonneg _
  rw [RouteB.Terrace.betaT_eq hn (by rw [hu]; linarith) (by rw [hv]; linarith), ← hzk]
  unfold betaF
  rw [hmM k, hk]

/-- `TerraceHyp` for every block, from zonal heights, (H2) and `N = Σ m + 2`
(`4M ≤ n` from `20 m ≤ n`, the β window from `zr_beta`). -/
theorem terraceHyp_block {N : ℕ} (m : Fin K → ℕ) (z : Fin K → ℝ) (h : ZR N m z)
    (hN : N = ∑ k, m k + 2)
    (hz : ∀ k, z k = (Sbelow m k - Sabove m k) / (1 + ∑ i, (m i : ℝ)))
    (τ : Fin K → ℕ) (Mb start len : ℕ → ℕ) (hmM : ∀ k, m k = Mb (τ k)) {t : ℕ}
    (ht : t ∈ univ.image τ) (hB : IsBlock τ start len t) :
    RouteB.Terrace.TerraceHyp (Mb t) (1 + ∑ i, (m i : ℝ)) N (u0B m Mb start t) (len t) := by
  obtain ⟨k1, -, hk1⟩ := mem_image.mp ht
  have hn : (0 : ℝ) < 1 + ∑ i, (m i : ℝ) := by positivity
  have hNn := cast_sub_one m hN
  -- the ring at local index `i`
  have hring : ∀ i < len t, ∃ k : Fin K, τ k = t ∧ (k : ℕ) - start t = i := by
    intro i hi
    have hlt : start t + i < K := by have := hB.1; omega
    exact ⟨⟨start t + i, hlt⟩, (hB.2 _).mpr ⟨by simp, by simp; omega⟩, by simp⟩
  have huv : ∀ i < len t, 0 < RouteB.Terrace.uT (Mb t) (u0B m Mb start t) i ∧
      0 < RouteB.Terrace.vT (Mb t) (1 + ∑ i, (m i : ℝ)) (u0B m Mb start t) i := by
    intro i hi
    obtain ⟨k, hk, rfl⟩ := hring i hi
    obtain ⟨h1, h2, -⟩ := zonal_block m z hz τ Mb start len hmM hB hk
    have := Sabove_ge_one' m k
    have := Sbelow_ge_one' m k
    have hm0 : (0 : ℝ) ≤ m k := Nat.cast_nonneg _
    exact ⟨by rw [h1]; linarith, by rw [h2]; linarith⟩
  refine ⟨?_, hn, ?_, ?_, fun i hi => (huv i hi).1, fun i hi => (huv i hi).2, ?_⟩
  · rw [← hk1, ← hmM]; exact_mod_cast zr_pos h k1
  · linarith
  · have := zr_m_le h k1
    rw [hmM, hk1] at this
    linarith
  · intro i hi
    obtain ⟨k, hk, rfl⟩ := hring i hi
    rw [betaT_block m z hz τ Mb start len hmM hB hk N]
    exact zr_beta h k

/-- `Σ_{t∈τ(univ)} L_t = K`. -/
theorem sum_len_eq (τ : Fin K → ℕ) (start len : ℕ → ℕ)
    (hB : ∀ t ∈ univ.image τ, IsBlock τ start len t) :
    ∑ t ∈ univ.image τ, (len t : ℝ) = K := by
  have hcard : ∀ t ∈ univ.image τ, ((univ.filter (fun k : Fin K => τ k = t)).card : ℝ) = len t := by
    intro t ht
    have hBt := hB t ht
    have hset : univ.filter (fun k : Fin K => τ k = t) =
        univ.filter (fun k : Fin K => start t ≤ (k : ℕ) ∧ (k : ℕ) < start t + len t) := by
      ext k; simp only [mem_filter, mem_univ, true_and, hBt.2 k]
    rw [hset, card_eq_sum_ones, Nat.cast_sum,
      sum_fin_interval (M := ℝ) (start t) (len t) hBt.1 _ (fun _ => 1) (fun _ _ _ => by simp)]
    simp
  rw [← sum_congr rfl hcard, ← Nat.cast_sum, ← card_eq_sum_card_image]
  simp

/-! ## The two classes of `E_mult` and the U4 bound -/

/-- `E_mult` = same-block pairs + cross-block pairs. -/
theorem multEnergy_split2 (m : Fin K → ℕ) (z α : Fin K → ℝ) (τ : Fin K → ℕ) :
    multEnergy m z α =
      ∑ q ∈ univ.filter (fun q : Fin K × Fin K => q.1 < q.2 ∧ τ q.1 = τ q.2),
          pairTerm m z α q.1 q.2
      + ∑ q ∈ univ.filter (fun q : Fin K × Fin K => q.1 < q.2 ∧ τ q.1 ≠ τ q.2),
          pairTerm m z α q.1 q.2 := by
  rw [multEnergy_eq_sum]
  simp only [sum_filter]
  rw [← sum_add_distrib]
  refine sum_congr rfl fun q _ => ?_
  by_cases h1 : q.1 < q.2 <;> by_cases h2 : τ q.1 = τ q.2 <;> simp [h1, h2]

/-- **U4 in `pairTerm` form** (`RBCrossGlue.ZonalRings.cross_le_sqrt` through `natExt`):
`Σ_{a<b, τa≠τb} pairTerm ≤ (2/3) Σ_t M_t + 10√N + 122500`. -/
theorem cross_pairTerm_le {N : ℕ} (m : Fin K → ℕ) (z α : Fin K → ℝ) (h : ZR N m z)
    (τ : Fin K → ℕ) (hτ : Monotone τ) (Mb : ℕ → ℕ) (hmM : ∀ k, m k = Mb (τ k)) :
    ∑ q ∈ univ.filter (fun q : Fin K × Fin K => q.1 < q.2 ∧ τ q.1 ≠ τ q.2),
        pairTerm m z α q.1 q.2 ≤
      2 / 3 * ∑ t ∈ univ.image τ, (Mb t : ℝ) + 10 * Real.sqrt N + 122500 := by
  have hc := h.cross_le_sqrt τ hτ (fun t => (Mb t : ℝ))
    (fun a => by simp only [natExt_fin, hmM]) (fun a b => ringChi (m a) (m b) (α a) (α b))
  simp only [natExt_fin] at hc
  exact hc

/-! ## U★ -/

/-- **U★, energy form.** -/
theorem ustar_energy (m : Fin K → ℕ) (z α : Fin K → ℝ)
    (hz : ∀ k, z k = (Sbelow m k - Sabove m k) / (1 + ∑ i, (m i : ℝ)))
    (hα : ∀ k, α k = (((k : ℕ) % 2 : ℕ) : ℝ) / (2 * m k))
    (τ : Fin K → ℕ) (hτ : Monotone τ) (Mb start len : ℕ → ℕ) (hmM : ∀ k, m k = Mb (τ k))
    (hB : ∀ t ∈ univ.image τ, IsBlock τ start len t)
    {N : ℕ} (hN : N = ∑ k, m k + 2) (h : ZR N m z) :
    zonalEnergy m z + multEnergy m z α ≤
      RouteA.AN N + ∑ k, (m k : ℝ) * RouteB.Strain.Phi (betaF N m z k)
        + (RouteB.Terrace.cplus + 2 / 3) * ∑ t ∈ univ.image τ, (Mb t : ℝ)
        + 1605 * K + 10 * Real.sqrt N + (245003 / 2 - RouteA.CBHS)
        + 1 / 6 * Real.log N := by
  have hm := zr_pos h
  have hN3 : 3 ≤ N := by
    have := h.hN
    have : (3 : ℝ) ≤ N := by linarith
    exact_mod_cast this
  -- U2
  have hzon := zonal_upper_fin m hm z hz hN hN3 fun k => by
    have := (zr_beta h k).2
    unfold RouteB.Terrace.betaPlus at this
    linarith
  -- U3 per block
  have hn1 : (1 : ℝ) ≤ 1 + ∑ i, (m i : ℝ) := by
    have : (0 : ℝ) ≤ ∑ i, (m i : ℝ) := by positivity
    linarith
  have hEin : ∀ t ∈ univ.image τ,
      RouteB.Terrace.Ein (Mb t) (1 + ∑ i, (m i : ℝ)) (u0B m Mb start t) (len t) ≤
        (Mb t : ℝ) * ∑ i ∈ range (len t), RouteB.Strain.bsum
            (RouteB.Terrace.betaT (Mb t) (1 + ∑ i, (m i : ℝ)) N (u0B m Mb start t) i)
          + (Mb t : ℝ) * RouteB.Terrace.cplus + 1500 * (len t : ℝ) := by
    intro t ht
    have hT := terraceHyp_block m z h hN hz τ Mb start len hmM ht (hB t ht)
    have h1 := RouteB.Terrace.terrace_upper hT
    have h2 := mul_le_mul_of_nonneg_right (RouteB.Terrace.C3_le hT hn1)
      (Nat.cast_nonneg (α := ℝ) (len t))
    linarith
  have hS1 := sum_le_sum hEin
  rw [sum_add_distrib, sum_add_distrib, sum_blocks_bsum m hm z hz τ Mb start len hmM hB N,
    ← sum_mul, ← mul_sum, sum_len_eq τ start len hB] at hS1
  rw [← sameBlock_eq_sum_Ein m hm z α hz hα τ Mb start len hmM hB] at hS1
  -- U4
  have hX := cross_pairTerm_le m z α h τ hτ Mb hmM
  -- ψ assembly and the linear term
  have hpsi := psi_assembly m (betaF N m z) hN
  have hlin := A2_add_linear N
  rw [multEnergy_split2 m z α τ]
  linarith


/-- **U★ for `V*_N`.** -/
theorem ustar_Vstar (m : Fin K → ℕ) (z α : Fin K → ℝ)
    (hz : ∀ k, z k = (Sbelow m k - Sabove m k) / (1 + ∑ i, (m i : ℝ)))
    (hα : ∀ k, α k = (((k : ℕ) % 2 : ℕ) : ℝ) / (2 * m k))
    (τ : Fin K → ℕ) (hτ : Monotone τ) (Mb start len : ℕ → ℕ) (hmM : ∀ k, m k = Mb (τ k))
    (hB : ∀ t ∈ univ.image τ, IsBlock τ start len t)
    {N : ℕ} (hN : N = ∑ k, m k + 2) (h : ZR N m z) :
    Vstar N ≤
      RouteA.AN N + ∑ k, (m k : ℝ) * RouteB.Strain.Phi (betaF N m z k)
        + (RouteB.Terrace.cplus + 2 / 3) * ∑ t ∈ univ.image τ, (Mb t : ℝ)
        + 1605 * K + 10 * Real.sqrt N + (245003 / 2 - RouteA.CBHS)
        + 1 / 6 * Real.log N :=
  (Vstar_le_split m z α (zr_pos h) (zr_mem h) (zr_anti h) hN).trans
    (ustar_energy m z α hz hα τ hτ Mb start len hmM hB hN h)

/-! ## Strain corollary (U5) -/

/-- Under `HCS`: `Σ_k m_kΦ(β_k) ≤ Σ_k m_k(β_k − β₀)²` (the β window gives `β_k ≥ 0.487`). -/
theorem sum_Phi_le {N : ℕ} (hCS : RouteB.Strain.HCS) (m : Fin K → ℕ) (z : Fin K → ℝ)
    (h : ZR N m z) :
    ∑ k, (m k : ℝ) * RouteB.Strain.Phi (betaF N m z k) ≤
      ∑ k, (m k : ℝ) * (betaF N m z k - RouteB.Strain.beta0) ^ 2 :=
  sum_le_sum fun k _ => RouteB.Strain.strain_bound0 hCS (zr_beta h k).1 (Nat.cast_nonneg _)

/-- **U★ + U5** (conditional on `HCS`). -/
theorem ustar_strain (hCS : RouteB.Strain.HCS) (m : Fin K → ℕ) (z α : Fin K → ℝ)
    (hz : ∀ k, z k = (Sbelow m k - Sabove m k) / (1 + ∑ i, (m i : ℝ)))
    (hα : ∀ k, α k = (((k : ℕ) % 2 : ℕ) : ℝ) / (2 * m k))
    (τ : Fin K → ℕ) (hτ : Monotone τ) (Mb start len : ℕ → ℕ) (hmM : ∀ k, m k = Mb (τ k))
    (hB : ∀ t ∈ univ.image τ, IsBlock τ start len t)
    {N : ℕ} (hN : N = ∑ k, m k + 2) (h : ZR N m z) :
    Vstar N ≤
      RouteA.AN N + ∑ k, (m k : ℝ) * (betaF N m z k - RouteB.Strain.beta0) ^ 2
        + (RouteB.Terrace.cplus + 2 / 3) * ∑ t ∈ univ.image τ, (Mb t : ℝ)
        + 1605 * K + 10 * Real.sqrt N + (245003 / 2 - RouteA.CBHS)
        + 1 / 6 * Real.log N := by
  have h1 := ustar_Vstar m z α hz hα τ hτ Mb start len hmM hB hN h
  have h2 := sum_Phi_le hCS m z h
  linarith

/-! ## (H1) from zonal heights -/


end RBUStar
end ErrorControl
end Smale7
