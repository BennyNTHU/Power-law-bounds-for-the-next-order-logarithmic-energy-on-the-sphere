import Mathlib
import HullGeometry.RouteARate
import UpperBound.RBUpperSplit
import UpperBound.RBLedger
import UpperBound.RBTerrace

/-!
# Route B, node U8 glue: G1, G2, G3, G4, G11

Notes: `tasks/active/RB-U7-notes.md` §4.2 (mismatches M1–M14), §5.2 (glue list), and the section
"§G2/G4/G11 Lean" appended there.  Everything here is stated for a **general** ring configuration
`m : Fin K → ℕ`, `z α : Fin K → ℝ` (north first, as in `RBUpperSplit`), with the block partition
given as data (`τ : Fin K → ℕ`, block populations `Mb`, block starts `start`, lengths `len`).
Nothing depends on the explicit construction `RBConstruct`.

Zonal heights are passed as the hypothesis
`hz : ∀ k, z k = (Sbelow m k - Sabove m k) / (1 + ∑ i, m i)` (satisfied by `RBConstruct.zonalZ m`
by `fun _ => rfl`), the parity stagger as `hα : ∀ k, α k = ((k mod 2) : ℝ) / (2 m_k)` (satisfied by
`RBConstruct.stagger m` by `fun _ => rfl`).

* **G1** `AN_eq_A2`, `A2_add_linear`: `A_N = A₂(N) + ½C_BHS N`, `A₂(N) + ½C_BHS (N − 2) = A_N − C_BHS`.
* **G3** `pairTerm`, `multEnergy_eq_sum`, `multEnergy_split`: `E_mult` = same block + different
  block/`P` + different block/`¬P`; `multEnergy_split_hem` with `P` = same hemisphere for the strict
  convention north `z ≥ 0`, south `z < 0`; `opp_orient`: under `StrictAnti z`, an opposite-hemisphere
  pair `a < b` has `a` north and `b` south (the hypothesis `hQ` of `RBCross.cross_opposite_le`).
* **G2** (M1–M3) `revPop m j = m_{K−1−j}` (south first, `ℕ → ℕ`), `sum_range_rev`,
  `Tb_revPop`, `zr_revPop`, `omegaP_revPop`, `omegaM_revPop`, `betaR_revPop`,
  **`zonalEnergy_eq_Ezonal`**, and **`zonal_upper_fin`** (`RouteB.Ledger.zonal_upper` transported to
  `Fin K`, north first).  `betaF N m z k = m_k²/(πN(1 − z_k²))`; `betaF_eq_uv` gives the
  `M²n²/(πN u(2n − u))` form of `RBConstruct`, `u_zonal`/`v_zonal` the values `u_k = 2S_k + m_k − 1`,
  `2n − u_k = 2S′_k + m_k − 1`; `natSub_one_cast`, `cast_sub_one` (the forms of `n`),
  `pi_mul_beta0` (`s₀ = πβ₀`).
* **G4** (M4, M5) `sum_fin_interval` (interval reindexing), `block_pairs_eq_Ein` (one block),
  `sameBlock_fiberwise`, **`sameBlock_eq_sum_Ein`** (all blocks, zonal heights + stagger):
  `Σ_{a<b, τa=τb} pairTerm = Σ_{t∈τ(univ)} Ein (M_t) n (u0_t) (L_t)`.
* **G11** `ring_psi`, `psi_assembly`, `block_bsum_eq`, **`sum_blocks_bsum`**:
  `Σ_t M_t Σ_{i<L_t} b(betaT_{t,i}) = Σ_k m_k b(β_k)` and
  `Σ_k [m_kπβ_k/12 − ¼m_k log πβ_k] + Σ_k m_k b(β_k) = ½C_BHS(N − 2) + Σ_k m_kΦ(β_k)`.
-/

open Finset

noncomputable section

namespace Smale7
namespace ErrorControl
namespace RBGlue

open RBUpper

/-! ## G1: the linear term -/

/-- `A_N = A₂(N) + ½C_BHS N`. -/
theorem AN_eq_A2 (N : ℕ) :
    RouteA.AN N = RouteB.Ledger.A2 N + RouteA.CBHS / 2 * N := by
  unfold RouteA.AN RouteB.Ledger.A2 RouteA.kappa; ring

/-- `A₂(N) + ½C_BHS(N − 2) = A_N − C_BHS`. -/
theorem A2_add_linear (N : ℕ) :
    RouteB.Ledger.A2 N + RouteA.CBHS / 2 * ((N : ℝ) - 2) = RouteA.AN N - RouteA.CBHS := by
  rw [AN_eq_A2]; ring

/-! ## G3: three-way split of `E_mult` -/

section Split

variable {K : ℕ}

/-- The pair term of `E_mult`: `-½ gcd(m_a, m_b) log(1 - 2ρ_ab cos χ_ab + ρ_ab²)`.  Unfolding it
gives exactly the summand of `RBCross.cross_same_le` / `cross_opposite_le` with
`ρ a b = ringRho (z a) (z b) (m a) (m b)`, `χ a b = ringChi (m a) (m b) (α a) (α b)`. -/
def pairTerm (m : Fin K → ℕ) (z α : Fin K → ℝ) (a b : Fin K) : ℝ :=
  -(1 / 2) * ((Nat.gcd (m a) (m b) : ℝ) *
    Real.log (1 - 2 * ringRho (z a) (z b) (m a) (m b) *
      Real.cos (ringChi (m a) (m b) (α a) (α b)) + ringRho (z a) (z b) (m a) (m b) ^ 2))

/-- `E_mult = Σ_{a<b} pairTerm a b` (M4: the `-½` moved inside). -/
theorem multEnergy_eq_sum (m : Fin K → ℕ) (z α : Fin K → ℝ) :
    multEnergy m z α =
      ∑ q ∈ univ.filter (fun q : Fin K × Fin K => q.1 < q.2), pairTerm m z α q.1 q.2 := by
  rw [multEnergy, mul_sum]; rfl


end Split

/-! ## G2: the Ledger reversal bridge (M1–M3) -/

section Reversal

variable {K : ℕ}

/-- South-first populations (`RBLedger` convention, M1): `revPop m j = m_{K−1−j}` for `j < K`. -/
def revPop (m : Fin K → ℕ) (j : ℕ) : ℕ := if h : j < K then m (Fin.rev ⟨j, h⟩) else 0

/-- `β_k = m_k²/(πN(1 − z_k²))` on the north-first side. -/
def betaF (N : ℕ) (m : Fin K → ℕ) (z : Fin K → ℝ) (k : Fin K) : ℝ :=
  (m k : ℝ) ^ 2 / (Real.pi * N * (1 - z k ^ 2))

/-- Points above position `j` (north pole included), for a natural-number position `j`. -/
def SaboveN (m : Fin K → ℕ) (j : ℕ) : ℝ :=
  1 + ∑ i ∈ univ.filter (fun i : Fin K => (i : ℕ) < j), (m i : ℝ)

theorem revPop_rev (m : Fin K → ℕ) (k : Fin K) : revPop m (k.rev : ℕ) = m k := by
  unfold revPop
  rw [dif_pos k.rev.isLt, Fin.eta, Fin.rev_rev]

/-- Reversal of a range sum. -/
theorem sum_range_rev {M : Type*} [AddCommMonoid M] (g : ℕ → M) :
    ∑ j ∈ range K, g j = ∑ k : Fin K, g (k.rev : ℕ) := by
  rw [← Fin.sum_univ_eq_sum_range g K]
  exact (Equiv.sum_comp Fin.revPerm (fun k : Fin K => g k)).symm

theorem sum_revPop (m : Fin K → ℕ) : ∑ j ∈ range K, revPop m j = ∑ k, m k := by
  rw [sum_range_rev]; exact sum_congr rfl fun k _ => revPop_rev m k

/-- The number of points strictly below ring `k`: Ledger `Tb` = U1 `Sbelow`. -/
theorem Tb_revPop (m : Fin K → ℕ) (k : Fin K) :
    (RouteB.Ledger.Tb (revPop m) (k.rev : ℕ) : ℝ) = Sbelow m k := by
  unfold RouteB.Ledger.Tb Sbelow
  push_cast
  congr 1
  have hlt : (k.rev : ℕ) < K := k.rev.isLt
  have h1 : ∑ j ∈ range (k.rev : ℕ), (revPop m j : ℝ) =
      ∑ j ∈ range K, if j < (k.rev : ℕ) then (revPop m j : ℝ) else 0 := by
    rw [← sum_filter]
    congr 1
    ext j; simp only [mem_range, mem_filter]; omega
  rw [h1, sum_range_rev, sum_filter]
  refine sum_congr rfl fun i _ => ?_
  rw [revPop_rev]
  have : ((i.rev : ℕ) < (k.rev : ℕ)) ↔ k < i := by
    rw [Fin.val_rev, Fin.val_rev, Fin.lt_def]; omega
  simp only [this]

/-- M2: the Ledger form of `n`. -/
theorem natSub_one_cast (m : Fin K → ℕ) {N : ℕ} (hN : N = ∑ k, m k + 2) :
    ((N - 1 : ℕ) : ℝ) = 1 + ∑ i, (m i : ℝ) := by
  rw [hN, show ∑ k, m k + 2 - 1 = ∑ k, m k + 1 by omega]; push_cast; ring

/-- M2: the `RBConstruct` form of `n`. -/
theorem cast_sub_one (m : Fin K → ℕ) {N : ℕ} (hN : N = ∑ k, m k + 2) :
    (N : ℝ) - 1 = 1 + ∑ i, (m i : ℝ) := by
  rw [hN]; push_cast; ring


/-- `S′_k = N − S_k − m_k`: Ledger `Sab` = U1 `Sabove`. -/
theorem Sab_revPop (m : Fin K → ℕ) {N : ℕ} (hN : N = ∑ k, m k + 2) (k : Fin K) :
    RouteB.Ledger.Sab N (revPop m) (k.rev : ℕ) = Sabove m k := by
  have h3 := Sabove_add_Sbelow m k
  have hNR : (N : ℝ) = ∑ i, (m i : ℝ) + 2 := by rw [hN]; push_cast; ring
  unfold RouteB.Ledger.Sab
  rw [Tb_revPop, revPop_rev, hNR]; linarith

/-- M2: the Ledger zonal height of ring `K−1−k` is `z_k` (zonal heights). -/
theorem zr_revPop (m : Fin K → ℕ) (z : Fin K → ℝ)
    (hz : ∀ k, z k = (Sbelow m k - Sabove m k) / (1 + ∑ i, (m i : ℝ)))
    {N : ℕ} (hN : N = ∑ k, m k + 2) (k : Fin K) :
    RouteB.Ledger.zr N (revPop m) (k.rev : ℕ) = z k := by
  have h3 := Sabove_add_Sbelow m k
  have hn : (0 : ℝ) < 1 + ∑ i, (m i : ℝ) := by positivity
  unfold RouteB.Ledger.zr
  rw [Tb_revPop, revPop_rev, natSub_one_cast m hN, hz k]
  field_simp
  linarith

theorem omegaP_revPop (m : Fin K → ℕ) (k : Fin K) :
    RouteB.Ledger.omegaP (revPop m) (k.rev : ℕ) = omegaPlus m k := by
  unfold RouteB.Ledger.omegaP omegaPlus
  rw [Tb_revPop, revPop_rev]; ring

theorem omegaM_revPop (m : Fin K → ℕ) {N : ℕ} (hN : N = ∑ k, m k + 2) (k : Fin K) :
    RouteB.Ledger.omegaM N (revPop m) (k.rev : ℕ) = omegaMinus m k := by
  unfold RouteB.Ledger.omegaM omegaMinus
  rw [Sab_revPop m hN, revPop_rev]; ring

/-- M3: Ledger `betaR` of ring `K−1−k` is `betaF` of ring `k`. -/
theorem betaR_revPop (m : Fin K → ℕ) (z : Fin K → ℝ)
    (hz : ∀ k, z k = (Sbelow m k - Sabove m k) / (1 + ∑ i, (m i : ℝ)))
    {N : ℕ} (hN : N = ∑ k, m k + 2) (k : Fin K) :
    RouteB.Ledger.betaR N (revPop m) (k.rev : ℕ) = betaF N m z k := by
  unfold RouteB.Ledger.betaR betaF
  rw [zr_revPop m z hz hN, revPop_rev]

/-- **G2.** At zonal heights, U1's `zonalEnergy` (north first, `Fin K`) equals U2's `Ezonal`
(south first, `ℕ → ℕ`) of the reversed populations. -/
theorem zonalEnergy_eq_Ezonal (m : Fin K → ℕ) (z : Fin K → ℝ)
    (hz : ∀ k, z k = (Sbelow m k - Sabove m k) / (1 + ∑ i, (m i : ℝ)))
    {N : ℕ} (hN : N = ∑ k, m k + 2) :
    zonalEnergy m z = RouteB.Ledger.Ezonal N K (revPop m) := by
  unfold RouteB.Ledger.Ezonal zonalEnergy
  rw [sum_range_rev, sum_range_rev, natSub_one_cast m hN]
  simp only [zr_revPop m z hz hN, omegaP_revPop, omegaM_revPop m hN, revPop_rev]

/-- **G2, consumer form of U2.** `RouteB.Ledger.zonal_upper` transported to a north-first ring
configuration at zonal heights: if `N = Σ m + 2 ≥ 3`, `m_k ≥ 1` and `β_k ≤ 1.36` for all `k`, then
`E_zonal ≤ A₂(N) + (1/6) log N + 3/2 + Σ_k [m_kπβ_k/12 − ¼ m_k log(πβ_k)] + 105 K`. -/
theorem zonal_upper_fin (m : Fin K → ℕ) (hm : ∀ k, 0 < m k) (z : Fin K → ℝ)
    (hz : ∀ k, z k = (Sbelow m k - Sabove m k) / (1 + ∑ i, (m i : ℝ)))
    {N : ℕ} (hN : N = ∑ k, m k + 2) (hN3 : 3 ≤ N) (hβ : ∀ k, betaF N m z k ≤ 1.36) :
    zonalEnergy m z ≤ RouteB.Ledger.A2 N + 1 / 6 * Real.log (N : ℝ) + 3 / 2
      + ∑ k, ((m k : ℝ) * Real.pi * betaF N m z k / 12
          - 1 / 4 * (m k : ℝ) * Real.log (Real.pi * betaF N m z k))
      + 105 * K := by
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
  have h := RouteB.Ledger.zonal_upper N K (revPop m) hN3 hpos hsum hβ'
  rw [← zonalEnergy_eq_Ezonal m z hz hN, sum_range_rev] at h
  simp only [betaR_revPop m z hz hN, revPop_rev] at h
  exact h

/-- M3: `β_k = m_k² n²/(πN u_k (2n − u_k))` with `u_k = n(1 − z_k)` (the form used by
`RBConstruct.terrace_consumer`, `goodU_consumer`, with `n = N − 1`). -/
theorem betaF_eq_uv (N : ℕ) (m : Fin K → ℕ) (z : Fin K → ℝ) {n : ℝ} (hn : n ≠ 0) (k : Fin K) :
    betaF N m z k = (m k : ℝ) ^ 2 * n ^ 2 /
      (Real.pi * N * (n * (1 - z k)) * (2 * n - n * (1 - z k))) := by
  have e : (n * (1 - z k)) * (2 * n - n * (1 - z k)) = n ^ 2 * (1 - z k ^ 2) := by ring
  unfold betaF
  rw [mul_assoc (Real.pi * N), e]
  field_simp

/-- At zonal heights, `u_k = n(1 − z_k) = 2S_k + m_k − 1`. -/
theorem u_zonal (m : Fin K → ℕ) (z : Fin K → ℝ)
    (hz : ∀ k, z k = (Sbelow m k - Sabove m k) / (1 + ∑ i, (m i : ℝ))) (k : Fin K) :
    (1 + ∑ i, (m i : ℝ)) * (1 - z k) = 2 * Sabove m k + m k - 1 := by
  have h3 := Sabove_add_Sbelow m k
  have hn : (0 : ℝ) < 1 + ∑ i, (m i : ℝ) := by positivity
  rw [hz k]; field_simp; linarith

/-- At zonal heights, `2n − u_k = n(1 + z_k) = 2S′_k + m_k − 1`. -/
theorem v_zonal (m : Fin K → ℕ) (z : Fin K → ℝ)
    (hz : ∀ k, z k = (Sbelow m k - Sabove m k) / (1 + ∑ i, (m i : ℝ))) (k : Fin K) :
    2 * (1 + ∑ i, (m i : ℝ)) - (1 + ∑ i, (m i : ℝ)) * (1 - z k) = 2 * Sbelow m k + m k - 1 := by
  have h3 := Sabove_add_Sbelow m k
  rw [u_zonal m z hz k]; linarith

end Reversal

/-! ## G4: in-block pairs and `Ein` (M4, M5) -/

section Blocks

variable {K : ℕ}

/-- Reindexing a sum over the interval `[k0, k0 + l)` of `Fin K` by the local index. -/
theorem sum_fin_interval {M : Type*} [AddCommMonoid M] (k0 l : ℕ) (hK : k0 + l ≤ K)
    (f : Fin K → M) (g : ℕ → M)
    (hfg : ∀ k : Fin K, k0 ≤ (k : ℕ) → (k : ℕ) < k0 + l → f k = g ((k : ℕ) - k0)) :
    ∑ k ∈ univ.filter (fun k : Fin K => k0 ≤ (k : ℕ) ∧ (k : ℕ) < k0 + l), f k =
      ∑ i ∈ range l, g i := by
  set G : ℕ → M := fun j => if k0 ≤ j ∧ j < k0 + l then g (j - k0) else 0 with hG
  have h1 : ∑ k ∈ univ.filter (fun k : Fin K => k0 ≤ (k : ℕ) ∧ (k : ℕ) < k0 + l), f k =
      ∑ k : Fin K, G k := by
    rw [sum_filter]
    refine sum_congr rfl fun k _ => ?_
    simp only [hG]
    split_ifs with h
    · exact hfg k h.1 h.2
    · rfl
  rw [h1, Fin.sum_univ_eq_sum_range G K, hG, ← sum_filter]
  have h2 : (range K).filter (fun j => k0 ≤ j ∧ j < k0 + l) = Ico k0 (k0 + l) := by
    ext j; simp only [mem_filter, mem_range, mem_Ico]; omega
  rw [h2, sum_Ico_eq_sum_range, Nat.add_sub_cancel_left]
  refine sum_congr rfl fun i _ => ?_
  rw [Nat.add_sub_cancel_left]

/-- **G4, one block.** A block `τ⁻¹(t) = [k0, k0 + L)` of rings of equal population `Mn`, at
heights `z_{k0+i} = zT Mn n u0 i` with the global parity stagger: the in-block pair sum of `E_mult`
is `RouteB.Terrace.Ein Mn n u0 L`. -/
theorem block_pairs_eq_Ein (m : Fin K → ℕ) (z α : Fin K → ℝ) (τ : Fin K → ℕ) (t k0 L Mn : ℕ)
    (n u0 : ℝ) (hK : k0 + L ≤ K) (hI : ∀ k : Fin K, τ k = t ↔ k0 ≤ (k : ℕ) ∧ (k : ℕ) < k0 + L)
    (hMn0 : 0 < Mn) (hn : 0 < n)
    (hm : ∀ k : Fin K, τ k = t → m k = Mn)
    (hz : ∀ k : Fin K, τ k = t → z k = RouteB.Terrace.zT Mn n u0 ((k : ℕ) - k0))
    (hα : ∀ k : Fin K, τ k = t → α k = (((k : ℕ) % 2 : ℕ) : ℝ) / (2 * Mn))
    (hu : ∀ i < L, 0 < RouteB.Terrace.uT Mn u0 i)
    (hv : ∀ i < L, 0 < RouteB.Terrace.vT Mn n u0 i) :
    ∑ q ∈ univ.filter (fun q : Fin K × Fin K => q.1 < q.2 ∧ τ q.1 = t ∧ τ q.2 = t),
        pairTerm m z α q.1 q.2 = RouteB.Terrace.Ein Mn n u0 L := by
  have hterm : ∀ a b : Fin K, a < b → τ a = t → τ b = t →
      pairTerm m z α a b = (Mn : ℝ) * RouteB.Terrace.Fs ((-1) ^ (((b : ℕ) - k0) - ((a : ℕ) - k0)))
        (RouteB.Terrace.XT Mn n u0 ((a : ℕ) - k0) ((b : ℕ) - k0)) := by
    intro a b hab ha hb
    have ha' := (hI a).mp ha
    have hb' := (hI b).mp hb
    have hab0 := Fin.lt_def.mp hab
    have hab' : (a : ℕ) - k0 < (b : ℕ) - k0 := by omega
    have key := RouteB.Terrace.multEnergy_pair_eq (M := (Mn : ℝ)) hab' hn
      (hu _ (by omega)) (hv _ (by omega)) (hu _ (by omega)) (hv _ (by omega)) hMn0 rfl k0
    rw [show k0 + ((a : ℕ) - k0) = (a : ℕ) by omega,
      show k0 + ((b : ℕ) - k0) = (b : ℕ) by omega] at key
    unfold pairTerm
    rw [hα a ha, hα b hb, hz a ha, hz b hb, hm a ha, hm b hb, ← key]
    ring
  have hinner : ∀ b : Fin K,
      (∑ a : Fin K, if a < b ∧ τ a = t ∧ τ b = t then pairTerm m z α a b else 0) =
        if k0 ≤ (b : ℕ) ∧ (b : ℕ) < k0 + L then
          ∑ i ∈ range ((b : ℕ) - k0), (Mn : ℝ) * RouteB.Terrace.Fs ((-1) ^ (((b : ℕ) - k0) - i))
            (RouteB.Terrace.XT Mn n u0 i ((b : ℕ) - k0))
        else 0 := by
    intro b
    by_cases hb : τ b = t
    · have hb' := (hI b).mp hb
      rw [if_pos hb', ← sum_filter]
      have hset : univ.filter (fun a : Fin K => a < b ∧ τ a = t ∧ τ b = t) =
          univ.filter (fun a : Fin K => k0 ≤ (a : ℕ) ∧ (a : ℕ) < k0 + ((b : ℕ) - k0)) := by
        ext a
        simp only [mem_filter, mem_univ, true_and, hI a, Fin.lt_def, hb, and_true]
        omega
      rw [hset]
      refine sum_fin_interval k0 ((b : ℕ) - k0) (by omega) _ _ fun a h1 h2 => ?_
      have ha : τ a = t := (hI a).mpr ⟨h1, by omega⟩
      exact hterm a b (Fin.lt_def.mpr (by omega)) ha hb
    · have hb' : ¬ (k0 ≤ (b : ℕ) ∧ (b : ℕ) < k0 + L) := fun h => hb ((hI b).mpr h)
      rw [if_neg hb']
      exact sum_eq_zero fun a _ => by simp [hb]
  rw [sum_filter, Fintype.sum_prod_type_right]
  simp only [hinner]
  rw [← sum_filter]
  exact sum_fin_interval k0 L hK _ _ fun b _ _ => rfl

/-- Splitting the same-block pairs by block. -/
theorem sameBlock_fiberwise (τ : Fin K → ℕ) (F : Fin K → Fin K → ℝ) :
    ∑ q ∈ univ.filter (fun q : Fin K × Fin K => q.1 < q.2 ∧ τ q.1 = τ q.2), F q.1 q.2 =
      ∑ t ∈ univ.image τ,
        ∑ q ∈ univ.filter (fun q : Fin K × Fin K => q.1 < q.2 ∧ τ q.1 = t ∧ τ q.2 = t),
          F q.1 q.2 := by
  rw [← sum_fiberwise_of_maps_to (g := fun q : Fin K × Fin K => τ q.1) (t := univ.image τ)
    (fun q _ => mem_image_of_mem τ (mem_univ _))]
  refine sum_congr rfl fun t _ => ?_
  rw [filter_filter]
  refine sum_congr ?_ fun _ _ => rfl
  ext q
  simp only [mem_filter, mem_univ, true_and]
  constructor
  · rintro ⟨⟨h1, h2⟩, h3⟩; exact ⟨h1, h3, h2.symm.trans h3⟩
  · rintro ⟨h1, h2, h3⟩; exact ⟨⟨h1, h2.trans h3.symm⟩, h2⟩

/-- Block `t` is the interval `[start t, start t + len t)` of `Fin K`. -/
def IsBlock (τ : Fin K → ℕ) (start len : ℕ → ℕ) (t : ℕ) : Prop :=
  start t + len t ≤ K ∧ ∀ k : Fin K, τ k = t ↔ start t ≤ (k : ℕ) ∧ (k : ℕ) < start t + len t

/-- `u₀` of block `t` at zonal heights: `u₀ = 2S_{start} + M_t − 1`. -/
def u0B (m : Fin K → ℕ) (Mb start : ℕ → ℕ) (t : ℕ) : ℝ :=
  2 * SaboveN m (start t) + (Mb t : ℝ) - 1

theorem Sabove_ge_one' (m : Fin K → ℕ) (k : Fin K) : 1 ≤ Sabove m k := by
  unfold Sabove; have : 0 ≤ ∑ i ∈ univ.filter (· < k), (m i : ℝ) := by positivity
  linarith

theorem Sbelow_ge_one' (m : Fin K → ℕ) (k : Fin K) : 1 ≤ Sbelow m k := by
  unfold Sbelow; have : 0 ≤ ∑ i ∈ univ.filter (k < ·), (m i : ℝ) := by positivity
  linarith

/-- Inside a block, `S_k = S_{start} + (k − start) M_t`. -/
theorem Sabove_block (m : Fin K → ℕ) (τ : Fin K → ℕ) (Mb start len : ℕ → ℕ)
    (hmM : ∀ k, m k = Mb (τ k)) {t : ℕ} (hB : IsBlock τ start len t) {k : Fin K} (hk : τ k = t) :
    Sabove m k = SaboveN m (start t) + (((k : ℕ) - start t : ℕ) : ℝ) * Mb t := by
  have hk' := (hB.2 k).mp hk
  have hsplit : ∑ i ∈ univ.filter (· < k), (m i : ℝ) =
      ∑ i ∈ univ.filter (fun i : Fin K => (i : ℕ) < start t), (m i : ℝ) +
        ∑ i ∈ univ.filter (fun i : Fin K =>
          start t ≤ (i : ℕ) ∧ (i : ℕ) < start t + ((k : ℕ) - start t)), (m i : ℝ) := by
    simp only [sum_filter]
    rw [← sum_add_distrib]
    refine sum_congr rfl fun i _ => ?_
    have hik : (i < k) ↔ (i : ℕ) < k := Fin.lt_def
    by_cases h1 : (i : ℕ) < start t
    · rw [if_pos (hik.mpr (by omega)), if_pos h1, if_neg (by omega), add_zero]
    · by_cases h2 : (i : ℕ) < k
      · rw [if_pos (hik.mpr h2), if_neg h1, if_pos (by omega), zero_add]
      · rw [if_neg (fun h => h2 (hik.mp h)), if_neg h1, if_neg (by omega), add_zero]
  have hblk : ∑ i ∈ univ.filter (fun i : Fin K =>
      start t ≤ (i : ℕ) ∧ (i : ℕ) < start t + ((k : ℕ) - start t)), (m i : ℝ) =
      ∑ _j ∈ range ((k : ℕ) - start t), (Mb t : ℝ) := by
    refine sum_fin_interval (start t) ((k : ℕ) - start t) (by omega) _ _ fun i h1 h2 => ?_
    rw [hmM i, (hB.2 i).mpr ⟨h1, by omega⟩]
  unfold Sabove SaboveN
  rw [hsplit, hblk, sum_const, card_range, nsmul_eq_mul]
  ring

/-- **Zonal heights on a block (M2).** For `k` in block `t` (local index `i = k − start t`),
with `n = 1 + Σ m`: `u_i = 2S_k + m_k − 1`, `v_i = 2S′_k + m_k − 1`, and `z_k = zT M_t n u₀ i`. -/
theorem zonal_block (m : Fin K → ℕ) (z : Fin K → ℝ)
    (hz : ∀ k, z k = (Sbelow m k - Sabove m k) / (1 + ∑ i, (m i : ℝ)))
    (τ : Fin K → ℕ) (Mb start len : ℕ → ℕ) (hmM : ∀ k, m k = Mb (τ k)) {t : ℕ}
    (hB : IsBlock τ start len t) {k : Fin K} (hk : τ k = t) :
    RouteB.Terrace.uT (Mb t) (u0B m Mb start t) ((k : ℕ) - start t) =
        2 * Sabove m k + m k - 1 ∧
      RouteB.Terrace.vT (Mb t) (1 + ∑ i, (m i : ℝ)) (u0B m Mb start t) ((k : ℕ) - start t) =
        2 * Sbelow m k + m k - 1 ∧
      z k = RouteB.Terrace.zT (Mb t) (1 + ∑ i, (m i : ℝ)) (u0B m Mb start t)
        ((k : ℕ) - start t) := by
  have hu : RouteB.Terrace.uT (Mb t) (u0B m Mb start t) ((k : ℕ) - start t) =
      2 * Sabove m k + m k - 1 := by
    unfold RouteB.Terrace.uT u0B
    rw [Sabove_block m τ Mb start len hmM hB hk, hmM k, hk]
    ring
  have hn : (0 : ℝ) < 1 + ∑ i, (m i : ℝ) := by positivity
  refine ⟨hu, ?_, ?_⟩
  · unfold RouteB.Terrace.vT
    rw [hu, ← u_zonal m z hz k, ← v_zonal m z hz k]
  · unfold RouteB.Terrace.zT
    rw [hu, ← u_zonal m z hz k]
    field_simp
    ring

/-- **G4, all blocks.** For a ring configuration at zonal heights with the global parity stagger,
populations constant on blocks (`m k = Mb (τ k)`) and every block an interval (`IsBlock`):
`Σ_{a<b, τa=τb} pairTerm = Σ_{t ∈ τ(univ)} Ein M_t n u₀_t L_t`, `n = 1 + Σ m`. -/
theorem sameBlock_eq_sum_Ein (m : Fin K → ℕ) (hm : ∀ k, 0 < m k) (z α : Fin K → ℝ)
    (hz : ∀ k, z k = (Sbelow m k - Sabove m k) / (1 + ∑ i, (m i : ℝ)))
    (hα : ∀ k, α k = (((k : ℕ) % 2 : ℕ) : ℝ) / (2 * m k))
    (τ : Fin K → ℕ) (Mb start len : ℕ → ℕ) (hmM : ∀ k, m k = Mb (τ k))
    (hB : ∀ t ∈ univ.image τ, IsBlock τ start len t) :
    ∑ q ∈ univ.filter (fun q : Fin K × Fin K => q.1 < q.2 ∧ τ q.1 = τ q.2),
        pairTerm m z α q.1 q.2 =
      ∑ t ∈ univ.image τ,
        RouteB.Terrace.Ein (Mb t) (1 + ∑ i, (m i : ℝ)) (u0B m Mb start t) (len t) := by
  rw [sameBlock_fiberwise]
  refine sum_congr rfl fun t ht => ?_
  have hBt := hB t ht
  obtain ⟨k1, -, hk1⟩ := mem_image.mp ht
  have hMt : 0 < Mb t := by rw [← hk1, ← hmM]; exact hm k1
  have hn : (0 : ℝ) < 1 + ∑ i, (m i : ℝ) := by positivity
  -- local positivity of `u`, `v`
  have huv : ∀ i < len t, 0 < RouteB.Terrace.uT (Mb t) (u0B m Mb start t) i ∧
      0 < RouteB.Terrace.vT (Mb t) (1 + ∑ i, (m i : ℝ)) (u0B m Mb start t) i := by
    intro i hi
    have hlt : start t + i < K := by have := hBt.1; omega
    have hk : τ ⟨start t + i, hlt⟩ = t := (hBt.2 _).mpr ⟨by simp, by simp; omega⟩
    obtain ⟨h1, h2, -⟩ := zonal_block m z hz τ Mb start len hmM hBt hk
    simp only [Nat.add_sub_cancel_left] at h1 h2
    have hm1 : (1 : ℝ) ≤ m ⟨start t + i, hlt⟩ := by exact_mod_cast hm _
    have := Sabove_ge_one' m ⟨start t + i, hlt⟩
    have := Sbelow_ge_one' m ⟨start t + i, hlt⟩
    exact ⟨by rw [h1]; linarith, by rw [h2]; linarith⟩
  refine block_pairs_eq_Ein m z α τ t (start t) (len t) (Mb t) _ _ hBt.1 hBt.2 hMt hn
    (fun k hk => by rw [hmM k, hk])
    (fun k hk => (zonal_block m z hz τ Mb start len hmM hBt hk).2.2)
    (fun k hk => by rw [hα k, hmM k, hk])
    (fun i hi => (huv i hi).1) (fun i hi => (huv i hi).2)

/-! ## G11: ψ reindexing -/

/-- Per ring: zonal local term + in-terrace `b`-term `= m ψ(β)`. -/
theorem ring_psi (m β : ℝ) :
    (m * Real.pi * β / 12 - 1 / 4 * m * Real.log (Real.pi * β)) + m * RouteB.Strain.bsum β =
      m * RouteB.Strain.psi β := by
  unfold RouteB.Strain.psi; ring

/-- **G11, sum form.** `Σ_k [m_kπβ_k/12 − ¼m_k log πβ_k] + Σ_k m_k b(β_k) =
½C_BHS(N − 2) + Σ_k m_kΦ(β_k)` for `N = Σ m + 2` and any `β`. -/
theorem psi_assembly (m : Fin K → ℕ) (β : Fin K → ℝ) {N : ℕ} (hN : N = ∑ k, m k + 2) :
    ∑ k, ((m k : ℝ) * Real.pi * β k / 12 - 1 / 4 * (m k : ℝ) * Real.log (Real.pi * β k))
      + ∑ k, (m k : ℝ) * RouteB.Strain.bsum (β k) =
      RouteA.CBHS / 2 * ((N : ℝ) - 2) + ∑ k, (m k : ℝ) * RouteB.Strain.Phi (β k) := by
  rw [← sum_add_distrib]
  rw [sum_congr rfl fun k _ => ring_psi (m k : ℝ) (β k)]
  rw [RouteB.Strain.sum_psi_split univ (fun k => (m k : ℝ)) β]
  congr 2
  rw [hN]; push_cast; ring

/-- **G11, block reindexing.** At zonal heights with blocks as in `sameBlock_eq_sum_Ein`, the
`b`-terms of `terrace_upper` summed over blocks are the per-ring `b`-terms at `β_k = betaF`:
`Σ_t M_t Σ_{i<L_t} b(betaT M_t n N u₀_t i) = Σ_k m_k b(β_k)`. -/
theorem sum_blocks_bsum (m : Fin K → ℕ) (hm : ∀ k, 0 < m k) (z : Fin K → ℝ)
    (hz : ∀ k, z k = (Sbelow m k - Sabove m k) / (1 + ∑ i, (m i : ℝ)))
    (τ : Fin K → ℕ) (Mb start len : ℕ → ℕ) (hmM : ∀ k, m k = Mb (τ k))
    (hB : ∀ t ∈ univ.image τ, IsBlock τ start len t) (N : ℕ) :
    ∑ t ∈ univ.image τ, (Mb t : ℝ) * ∑ i ∈ range (len t),
        RouteB.Strain.bsum (RouteB.Terrace.betaT (Mb t) (1 + ∑ i, (m i : ℝ)) N
          (u0B m Mb start t) i) =
      ∑ k, (m k : ℝ) * RouteB.Strain.bsum (betaF N m z k) := by
  rw [← sum_fiberwise_of_maps_to (s := univ) (g := τ) (t := univ.image τ)
    (fun k _ => mem_image_of_mem τ (mem_univ _))
    (fun k => (m k : ℝ) * RouteB.Strain.bsum (betaF N m z k))]
  refine sum_congr rfl fun t ht => ?_
  have hBt := hB t ht
  have hn : (0 : ℝ) < 1 + ∑ i, (m i : ℝ) := by positivity
  have hset : univ.filter (fun k : Fin K => τ k = t) =
      univ.filter (fun k : Fin K => start t ≤ (k : ℕ) ∧ (k : ℕ) < start t + len t) := by
    ext k; simp only [mem_filter, mem_univ, true_and, hBt.2 k]
  rw [hset, mul_sum]
  symm
  refine sum_fin_interval (start t) (len t) hBt.1 _ _ fun k h1 h2 => ?_
  have hk : τ k = t := (hBt.2 k).mpr ⟨h1, h2⟩
  obtain ⟨hu, hv, hzk⟩ := zonal_block m z hz τ Mb start len hmM hBt hk
  have hm1 : (1 : ℝ) ≤ m k := by exact_mod_cast hm k
  have := Sabove_ge_one' m k
  have := Sbelow_ge_one' m k
  rw [RouteB.Terrace.betaT_eq hn (by rw [hu]; linarith) (by rw [hv]; linarith), ← hzk]
  unfold betaF
  rw [hmM k, hk]

end Blocks

end RBGlue
end ErrorControl
end Smale7
