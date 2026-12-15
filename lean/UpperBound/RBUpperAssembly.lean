import Mathlib
import UpperBound.RBUStar
import UpperBound.RBConstruct

/-!
# Route B, U8(f): the upper bound `V*_N ≤ A_N + C N^{2/3}`

Notes: `tasks/active/RB-U7-notes.md` §5.2 (glue table, G5/G9/G10/G12/G13) and
§ U8(f) assembly (Lean) (this file).

`RBUStar.ustar_strain` (configuration-level U★ under `HCS`) is instantiated on the explicit
configuration `X_N` of `RBConstruct` (`pops N`, zonal heights `zonalZ`, parity stagger
`stagger`), `N ≥ 10⁴`.

* **Blocks (G5).** For any list of blocks `bl : List (ℕ × ℕ)` of pairs `(L, M)`:
  `pre bl t = Σ_{j<t} L_j` (first ring of block `t`), `lenB`, `MB`, and the block index
  `tau bl k = min {t | k < pre bl (t+1) ∨ |bl| ≤ t}`.  `tau_monotone`, `tau_isBlock`
  (`RBGlue.IsBlock`), `expand_getD` (`m = M ∘ τ`), `sum_image_MB_le` (`Σ_{t∈τ(univ)} M_t ≤ Σ_bl M`).
  Blocks with `L = 0` (a possible empty band run) are simply never hit by `tau`.
* **Strain (G9).** `strain_eq`: `Σ_k m_k(betaF − β₀)² = ringSum (strainRing N) 1 (pops N)`, so
  `strain_total` applies.
* **Constants.** `CBHS_ge : −1 < C_BHS` (from `Γ(1/3) ≤ 3`, convexity of `Γ`), `cplus_le`.
* **`upper_terms`** (`HCS`, `N ≥ 10⁴`):
  `V*_N − A_N ≤ 135 N^{2/3} + 4344 √N + 244 N^{1/6} + 122503`.
* **`upper_explicit`** (`HCS`, `N ≥ 10⁴`): `V*_N ≤ A_N + 1340 N^{2/3}`.
* **`upper`**: `∃ C N₀, ∀ N ≥ N₀, V*_N ≤ A_N + C N^{2/3}` (`C = 1340`, `N₀ = 10⁴`).
* **`upper_all`** (G13): `∃ C, ∀ N ≥ 2, V*_N ≤ A_N + C N^{2/3}` (finite sum over `N < 10⁴`;
  `C` not explicit).

`HCS` (`RouteB.Strain.HCS`, `ψ(β₀) = C_BHS/2`) is the only hypothesis.
-/

open Finset

noncomputable section

namespace Smale7
namespace ErrorControl
namespace RBUpperAssembly

open RBUpper RBGlue RBUStar RBConstruct

/-! ## G5: blocks of a list `(L, M)` as `RBGlue.IsBlock` data -/

section Blocks

variable (bl : List (ℕ × ℕ))

/-- Index of the first ring of block `t`: `Σ_{j<t} L_j`. -/
def pre (t : ℕ) : ℕ := ∑ j ∈ range t, (bl.getD j (0, 0)).1

/-- Length `L_t` of block `t` (`0` beyond the list). -/
def lenB (t : ℕ) : ℕ := (bl.getD t (0, 0)).1

/-- Population `M_t` of block `t` (`0` beyond the list). -/
def MB (t : ℕ) : ℕ := (bl.getD t (0, 0)).2

theorem pre_succ (t : ℕ) : pre bl (t + 1) = pre bl t + lenB bl t := by
  unfold pre lenB; rw [sum_range_succ]

theorem pre_mono : Monotone (pre bl) :=
  monotone_nat_of_le_succ fun t => by rw [pre_succ]; omega

theorem lenB_ge {t : ℕ} (ht : bl.length ≤ t) : lenB bl t = 0 := by
  unfold lenB; rw [List.getD_eq_default _ _ ht]

theorem pre_cons (c : ℕ × ℕ) (t : ℕ) : pre (c :: bl) (t + 1) = c.1 + pre bl t := by
  unfold pre
  rw [sum_range_succ']
  simp only [List.getD_cons_succ, List.getD_cons_zero]
  ring

theorem expand_cons' (c : ℕ × ℕ) : expand (c :: bl) = List.replicate c.1 c.2 ++ expand bl := by
  simp [expand]

theorem pre_length : pre bl bl.length = (expand bl).length := by
  induction bl with
  | nil => simp [pre, expand]
  | cons c bl ih =>
    rw [List.length_cons, pre_cons, ih, expand_cons']
    simp

theorem pre_le (t : ℕ) : pre bl t ≤ (expand bl).length := by
  rw [← pre_length]
  rcases le_total t bl.length with h | h
  · exact pre_mono bl h
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le h
    induction d with
    | zero => simp
    | succ d ih =>
      rw [← add_assoc, pre_succ, lenB_ge bl (by omega), add_zero]
      exact ih (by omega)

/-- Ring `pre t + i` (`i < L_t`) has population `M_t`. -/
theorem expand_getD : ∀ (bl : List (ℕ × ℕ)) (t i : ℕ), i < lenB bl t →
    (expand bl).getD (pre bl t + i) 0 = MB bl t
  | [], t, i, hi => by simp [lenB] at hi
  | c :: bl, 0, i, hi => by
    simp only [lenB, List.getD_cons_zero] at hi
    rw [expand_cons', show pre (c :: bl) 0 = 0 by simp [pre], zero_add]
    simp only [MB, List.getD_cons_zero]
    exact getD_replicate_append _ _ _ _ hi
  | c :: bl, t + 1, i, hi => by
    simp only [lenB, List.getD_cons_succ] at hi
    rw [expand_cons', pre_cons, add_assoc, getD_replicate_append_right]
    simp only [MB, List.getD_cons_succ]
    exact expand_getD bl t i hi

theorem exists_blk (k : ℕ) : ∃ t, k < pre bl (t + 1) ∨ bl.length ≤ t :=
  ⟨bl.length, Or.inr le_rfl⟩

/-- Block index of ring `k`. -/
def tau (k : ℕ) : ℕ := Nat.find (exists_blk bl k)

theorem tau_spec {k : ℕ} (hk : k < (expand bl).length) :
    pre bl (tau bl k) ≤ k ∧ k < pre bl (tau bl k) + lenB bl (tau bl k) := by
  rw [← pre_succ]
  constructor
  · rcases Nat.eq_zero_or_pos (tau bl k) with h0 | hpos
    · rw [h0]; simp [pre]
    · have hlt : tau bl k - 1 < tau bl k := by omega
      have hmin := Nat.find_min (exists_blk bl k) (m := tau bl k - 1) hlt
      push Not at hmin
      have e : tau bl k - 1 + 1 = tau bl k := by omega
      rw [e] at hmin
      exact hmin.1
  · rcases Nat.find_spec (exists_blk bl k) with h | h
    · exact h
    · change bl.length ≤ tau bl k at h
      have := pre_le bl (tau bl k + 1)
      have h2 : pre bl bl.length ≤ pre bl (tau bl k + 1) := pre_mono bl (by omega)
      rw [pre_length] at h2
      omega

theorem tau_lt {k : ℕ} (hk : k < (expand bl).length) : tau bl k < bl.length := by
  by_contra h
  push Not at h
  have := tau_spec bl hk
  rw [lenB_ge bl h] at this
  omega

theorem tau_eq_iff {k : ℕ} (hk : k < (expand bl).length) (t : ℕ) :
    tau bl k = t ↔ pre bl t ≤ k ∧ k < pre bl t + lenB bl t := by
  obtain ⟨h1, h2⟩ := tau_spec bl hk
  constructor
  · rintro rfl; exact ⟨h1, h2⟩
  · rintro ⟨h3, h4⟩
    rw [← pre_succ] at h2 h4
    by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · have := pre_mono bl (show tau bl k + 1 ≤ t by omega); omega
    · have := pre_mono bl (show t + 1 ≤ tau bl k by omega); omega

theorem tau_mono {k k' : ℕ} (hkk : k ≤ k') (hk' : k' < (expand bl).length) :
    tau bl k ≤ tau bl k' := by
  have h := (tau_spec bl hk').2
  rw [← pre_succ] at h
  exact Nat.find_min' (exists_blk bl k) (Or.inl (by omega))

variable {K : ℕ} (hK : K = (expand bl).length)
include hK

theorem tau_monotone : Monotone (fun k : Fin K => tau bl k) := fun a b hab =>
  tau_mono bl (Fin.le_def.mp hab) (by rw [← hK]; exact b.isLt)

theorem tau_isBlock (t : ℕ) : IsBlock (fun k : Fin K => tau bl k) (pre bl) (lenB bl) t := by
  refine ⟨?_, fun k => tau_eq_iff bl (by rw [← hK]; exact k.isLt) t⟩
  rw [← pre_succ, hK]; exact pre_le bl _

theorem tau_image_sub : univ.image (fun k : Fin K => tau bl k) ⊆ range bl.length := by
  intro t ht
  obtain ⟨k, -, rfl⟩ := mem_image.mp ht
  exact mem_range.mpr (tau_lt bl (by rw [← hK]; exact k.isLt))

end Blocks

theorem sum_range_MB : ∀ bl : List (ℕ × ℕ),
    ∑ t ∈ range bl.length, (MB bl t : ℝ) = (bl.map (fun b => (b.2 : ℝ))).sum
  | [] => by simp
  | c :: bl => by
    rw [List.length_cons, sum_range_succ', List.map_cons, List.sum_cons, ← sum_range_MB bl]
    simp only [MB, List.getD_cons_succ, List.getD_cons_zero]
    ring

theorem sum_image_MB_le (bl : List (ℕ × ℕ)) {K : ℕ} (hK : K = (expand bl).length) :
    ∑ t ∈ univ.image (fun k : Fin K => tau bl k), (MB bl t : ℝ) ≤
      (bl.map (fun b => (b.2 : ℝ))).sum := by
  rw [← sum_range_MB]
  exact sum_le_sum_of_subset_of_nonneg (tau_image_sub bl hK) (fun _ _ _ => Nat.cast_nonneg _)

/-! ## The configuration `X_N` -/

/-- Shorthand: the populations of `X_N` on `Fin K`. -/
abbrev mN (N : ℕ) : Fin (pops N).length → ℕ := popFun (pops N)

theorem hK_pops (N : ℕ) : (pops N).length = (expand (blocksLM N)).length := by
  rw [← pops_eq_expand]

theorem mN_eq (N : ℕ) (k : Fin (pops N).length) : (mN N k : ℝ) = ((pops N).getD k 0 : ℝ) := by
  simp only [mN, popFun, List.getD_eq_getElem _ _ k.2]; rfl

theorem hmM_pops (N : ℕ) (k : Fin (pops N).length) :
    mN N k = MB (blocksLM N) (tau (blocksLM N) k) := by
  have hk : (k : ℕ) < (expand (blocksLM N)).length := by rw [← hK_pops]; exact k.isLt
  obtain ⟨h1, h2⟩ := tau_spec _ hk
  have := expand_getD (blocksLM N) (tau (blocksLM N) k) (k - pre (blocksLM N) (tau (blocksLM N) k))
    (by omega)
  rw [show pre (blocksLM N) (tau (blocksLM N) k) + (k - pre (blocksLM N) (tau (blocksLM N) k)) = k
    by omega, ← pops_eq_expand] at this
  rw [← this]
  simp only [mN, popFun, List.getD_eq_getElem _ _ k.2]; rfl

theorem hN_pops (N : ℕ) (hN : 2 ≤ N) : N = ∑ k, mN N k + 2 := by
  rw [mN, popFun_sum, pops_sum N hN]; omega

/-! ## G9: the strain sum of U★ is `ringSum (strainRing N) 1 (pops N)` -/

theorem strain_eq (N : ℕ) (hN : 2 ≤ N) :
    ∑ k, (mN N k : ℝ) * (betaF N (mN N) (zonalZ (mN N)) k - RouteB.Strain.beta0) ^ 2 =
      ringSum (strainRing N) 1 (pops N) := by
  have hNs := hN_pops N hN
  have hNr : (2 : ℝ) ≤ N := by exact_mod_cast hN
  have hn : (N : ℝ) - 1 ≠ 0 := by linarith
  rw [ringSum_getD, ← Fin.sum_univ_eq_sum_range]
  refine sum_congr rfl fun k _ => ?_
  have hu := u_zonal (mN N) (zonalZ (mN N)) (fun _ => rfl) k
  rw [← cast_sub_one (mN N) hNs] at hu
  have hS := Sabove_popFun (pops N) k
  have hm := mN_eq N k
  unfold strainRing
  rw [betaF_eq_uv N (mN N) (zonalZ (mN N)) hn k, hu, hS, hm]
  unfold betaU
  push_cast
  ring_nf

/-! ## Constants -/

/-- `Γ(1/3) ≤ 3` (convexity of `Γ` on `[1, 2]`, `Γ(4/3) = Γ(1/3)/3`). -/
theorem Gamma_third_le : Real.Gamma (1 / 3) ≤ 3 := by
  have hc := Real.convexOn_Gamma.2 (by norm_num : (1 : ℝ) ∈ Set.Ioi 0)
    (by norm_num : (2 : ℝ) ∈ Set.Ioi 0) (by norm_num : (0 : ℝ) ≤ 2 / 3)
    (by norm_num : (0 : ℝ) ≤ 1 / 3) (by norm_num : (2 / 3 : ℝ) + 1 / 3 = 1)
  simp only [smul_eq_mul, Real.Gamma_one, Real.Gamma_two] at hc
  have e : (2 / 3 : ℝ) * 1 + 1 / 3 * 2 = 1 / 3 + 1 := by norm_num
  rw [e, Real.Gamma_add_one (by norm_num)] at hc
  linarith

/-- `C_BHS > −1` (numerically `C_BHS ≈ −0.0556`). -/
theorem CBHS_ge : -1 < RouteA.CBHS := by
  have hG0 : 0 < Real.Gamma (1 / 3) := Real.Gamma_pos_of_pos (by norm_num)
  have hG := Gamma_third_le
  have hpi : (1.77 : ℝ) ≤ Real.sqrt Real.pi :=
    Real.le_sqrt_of_sq_le (by linarith [Real.pi_gt_d2])
  have hy : 0 < Real.sqrt Real.pi / Real.Gamma (1 / 3) := by positivity
  have h1 := Real.one_sub_inv_le_log_of_pos hy
  have hinv : (Real.sqrt Real.pi / Real.Gamma (1 / 3))⁻¹ ≤ 3 / 1.77 := by
    rw [inv_div, div_le_div_iff₀ (by positivity) (by norm_num)]
    nlinarith
  have h2 := Real.one_sub_inv_le_log_of_pos (by norm_num : (0 : ℝ) < 2 / 3)
  have h3 := Real.log_two_gt_d9
  norm_num at h2
  unfold RouteA.CBHS
  linarith

theorem cplus_le : RouteB.Terrace.cplus ≤ 0.0584 := by
  unfold RouteB.Terrace.cplus; norm_num

theorem cplus_nonneg : 0 ≤ RouteB.Terrace.cplus := by
  unfold RouteB.Terrace.cplus; norm_num

/-! ## U8(f) -/

/-- **U★ on `X_N`, term by term** (`HCS`, `N ≥ 10⁴`):
`V*_N − A_N ≤ 135 N^{2/3} + 4344 √N + 244 N^{1/6} + 122503`. -/
theorem upper_terms (hCS : RouteB.Strain.HCS) (N : ℕ) (hN : 10000 ≤ N) :
    Vstar N ≤ RouteA.AN N + 135 * (N : ℝ) ^ ((2 : ℝ) / 3) + 4344 * Real.sqrt N
      + 244 * (N : ℝ) ^ ((1 : ℝ) / 6) + 122503 := by
  have hN2 : 2 ≤ N := by omega
  set bl := blocksLM N
  have hK := hK_pops N
  have hU := ustar_strain hCS (mN N) (zonalZ (mN N)) (stagger (mN N)) (fun _ => rfl) (fun _ => rfl)
    (fun k => tau bl k) (tau_monotone bl hK) (MB bl) (pre bl) (lenB bl) (hmM_pops N)
    (fun t _ => tau_isBlock bl hK t) (hN_pops N hN2) (pops_zonalRings N hN)
  rw [strain_eq N hN2] at hU
  -- strain
  have hS := strain_total N hN
  have hnorth := (north_bounds N hN2).2
  -- blocks
  have hB1 := sum_image_MB_le bl hK
  rw [blocks_M_sum] at hB1
  have hB2 := blockSum_le N hN2
  have hB0 : 0 ≤ ∑ t ∈ univ.image (fun k : Fin (pops N).length => tau bl k), (MB bl t : ℝ) :=
    sum_nonneg fun _ _ => Nat.cast_nonneg _
  have hcB : RouteB.Terrace.cplus + 2 / 3 ≤ 0.7251 := by linarith [cplus_le]
  have hcB0 : 0 ≤ RouteB.Terrace.cplus + 2 / 3 := by linarith [cplus_nonneg]
  have hBB := mul_le_mul hcB (hB1.trans hB2) hB0 (by norm_num)
  -- rings
  have hK2 := rings_le N hN
  -- constant, log
  have hC := CBHS_ge
  have hNr : (10000 : ℝ) ≤ N := by exact_mod_cast hN
  have hNpos : (0 : ℝ) < N := by linarith
  have hlog : 1 / 6 * Real.log N ≤ (N : ℝ) ^ ((1 : ℝ) / 6) := by
    rw [← Real.log_rpow hNpos]
    have := Real.log_le_sub_one_of_pos (Real.rpow_pos_of_pos hNpos ((1 : ℝ) / 6))
    linarith
  linarith

/-- **U8(f), explicit** (`HCS`, `N ≥ 10⁴`): `V*_N ≤ A_N + 1340 N^{2/3}`. -/
theorem upper_explicit (hCS : RouteB.Strain.HCS) (N : ℕ) (hN : 10000 ≤ N) :
    Vstar N ≤ RouteA.AN N + 1340 * (N : ℝ) ^ ((2 : ℝ) / 3) := by
  have h := upper_terms hCS N hN
  obtain ⟨ht1, hsq, h23⟩ := rpow_six N (by omega)
  rw [hsq, h23] at h
  rw [h23]
  set x := (N : ℝ) ^ ((1 : ℝ) / 6)
  have hx6 : x ^ 6 = N := by
    simp only [x]
    rw [← Real.rpow_natCast, ← Real.rpow_mul (Nat.cast_nonneg N)]; norm_num
  have hNr : (10000 : ℝ) ≤ N := by exact_mod_cast hN
  have hx : (4.64 : ℝ) ≤ x := by
    by_contra hc
    push Not at hc
    have := pow_lt_pow_left₀ hc (by linarith) (by norm_num : (6 : ℕ) ≠ 0)
    norm_num at this
    linarith
  have hx3 : 4.64 * x ^ 3 ≤ x ^ 4 := by
    have : 0 ≤ x ^ 3 := by positivity
    nlinarith
  have hx1 : 99.8 * x ≤ x ^ 4 := by
    have h2 : 4.64 * x ≤ x ^ 2 := by nlinarith
    have h3 : 4.64 * x ^ 2 ≤ x ^ 3 := by nlinarith
    nlinarith
  have hx0 : 463 ≤ x ^ 4 := by nlinarith
  linarith


end RBUpperAssembly
end ErrorControl
end Smale7
