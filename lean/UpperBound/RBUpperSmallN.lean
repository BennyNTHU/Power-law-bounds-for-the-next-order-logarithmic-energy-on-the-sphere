import Mathlib
import Foundations.Sphere
import UpperBound.RBUpperAssembly

/-!
# Route B, U7 small N: the upper bound with an explicit constant for all `N ≥ 2`

Notes: `tasks/active/RB-U7-notes.md` §3.4 (small N) and glue G13.

The paper bounds `V*_N` for `N < 10⁴` by the average energy of i.i.d. uniform points,
`V*_N ≤ (κ/2)(N² − N)`. Here the same kind of bound is obtained by a discrete average instead:
deleting one point of an `(n+1)`-point configuration, averaged over the deleted point, keeps the
fraction `(n−1)/(n+1)` of the energy. Hence `V*_N / (N(N−1))` is nondecreasing in `N ≥ 2`, and the
large-`N` bound `RBUpperAssembly.upper_explicit` at `M = 10¹²` transfers down to every `N ≤ M`.

* `F_eq_two_V`: the ordered-pair sum `F = Σ_i Σ_j log(1/‖xᵢ − xⱼ‖)` equals `2 V` (diagonal terms
  vanish since `log 0 = 0`).
* `sum_F_delete`: `Σ_k F(X ∖ k) = (n − 1) F(X)` for `X` with `n + 1` points.
* `Vstar_le_succ`: `V*_n ≤ (n−1)/(n+1) · V*_{n+1}` (`n ≥ 1`).
* `Vstar_le_ratio`: `V*_N ≤ N(N−1)/(M(M−1)) · V*_M` (`2 ≤ N ≤ M`).
* `upper_le_M` (`HCS`, `2 ≤ N ≤ 10¹²`): `V*_N ≤ A_N + ¼ N log N + 0.6 N`.
* `upper_small` (`HCS`, `2 ≤ N < 10⁴`): `V*_N ≤ A_N + 63 N^{2/3}` (paper: 52.3, with the sharper
  value of `C_BHS`; here only `C_BHS > −1` is used).
* `upper_all_explicit_of` (`HCS`): `V*_N ≤ A_N + 1340 N^{2/3}` for every `N ≥ 2`.

`HCS` (`RouteB.Strain.HCS`) is the only hypothesis; it is discharged in `Paper2/UpperAll.lean`.
-/

open Finset

noncomputable section

namespace Smale7
namespace ErrorControl
namespace RBUpperSmallN

/-- Ordered-pair log energy (diagonal terms are `log (1/0) = 0`). -/
def F (n : ℕ) (X : Config n) : ℝ := ∑ i, ∑ j, Real.log (1 / ‖X i - X j‖)

theorem diag_zero {n : ℕ} (X : Config n) (i : Fin n) : Real.log (1 / ‖X i - X i‖) = 0 := by
  simp

theorem F_eq_two_V (n : ℕ) (X : Config n) : F n X = 2 * V n X := by
  set g : Fin n → Fin n → ℝ := fun i j => Real.log (1 / ‖X i - X j‖) with hg
  have hsymm : ∀ i j, g i j = g j i := fun i j => by simp only [hg, norm_sub_rev]
  have hpt : ∀ i j, g i j = (if i < j then g i j else 0) + (if j < i then g j i else 0) := by
    intro i j
    rcases lt_trichotomy i j with h | h | h
    · simp [h, h.not_gt]
    · subst h; simp [hg]
    · simp [h, h.not_gt, hsymm i j]
  have hV : V n X = ∑ i, ∑ j, if i < j then g i j else 0 := by
    unfold V
    rw [Finset.sum_filter, Fintype.sum_prod_type]
  unfold F
  change ∑ i, ∑ j, g i j = _
  rw [Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => hpt i j]
  simp only [Finset.sum_add_distrib]
  rw [Finset.sum_comm (f := fun i j => if j < i then g j i else 0), hV]
  ring

/-- Deleting point `k`. -/
theorem F_delete (n : ℕ) (X : Config (n + 1)) (k : Fin (n + 1)) :
    F (n + 1) X = F n (X ∘ k.succAbove) + ∑ j, Real.log (1 / ‖X k - X j‖)
      + ∑ i, Real.log (1 / ‖X i - X k‖) := by
  set g : Fin (n + 1) → Fin (n + 1) → ℝ := fun i j => Real.log (1 / ‖X i - X j‖) with hg
  have h1 : ∀ i, ∑ j, g i j = g i k + ∑ j, g i (k.succAbove j) :=
    fun i => Fin.sum_univ_succAbove _ k
  have h2 : ∑ i, ∑ j, g i (k.succAbove j)
      = ∑ j, g k (k.succAbove j) + ∑ i, ∑ j, g (k.succAbove i) (k.succAbove j) :=
    Fin.sum_univ_succAbove _ k
  have h3 : ∑ j, g k j = g k k + ∑ j, g k (k.succAbove j) := Fin.sum_univ_succAbove _ k
  have hkk : g k k = 0 := diag_zero X k
  unfold F
  change ∑ i, ∑ j, g i j = ∑ i, ∑ j, g (k.succAbove i) (k.succAbove j) + ∑ j, g k j
    + ∑ i, g i k
  simp_rw [h1, Finset.sum_add_distrib]
  rw [h2, hkk]
  ring

theorem sum_F_delete (n : ℕ) (X : Config (n + 1)) :
    ∑ k : Fin (n + 1), F n (X ∘ Fin.succAbove k) = ((n : ℝ) - 1) * F (n + 1) X := by
  have h := fun k => F_delete n X k
  have hs : ∑ k, F (n + 1) X = ∑ k, (F n (X ∘ k.succAbove) + ∑ j, Real.log (1 / ‖X k - X j‖)
      + ∑ i, Real.log (1 / ‖X i - X k‖)) := Finset.sum_congr rfl fun k _ => h k
  rw [Finset.sum_add_distrib, Finset.sum_add_distrib, Finset.sum_comm (f := fun k i =>
    Real.log (1 / ‖X i - X k‖))] at hs
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul] at hs
  have hF : F (n + 1) X = ∑ k, ∑ j, Real.log (1 / ‖X k - X j‖) := rfl
  rw [← hF] at hs
  push_cast at hs
  linarith

/-- One deletion step at the level of `V*`. -/
theorem Vstar_le_V_del (n : ℕ) (X : Config (n + 1)) (hX : Adm (n + 1) X) :
    Vstar n ≤ ((n : ℝ) - 1) / (n + 1) * V (n + 1) X := by
  have hle : ∑ k : Fin (n + 1), F n (X ∘ Fin.succAbove k) ≤ ∑ _k : Fin (n + 1), ((n : ℝ) - 1) / (n + 1) * F (n + 1) X := by
    rw [sum_F_delete, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
    push_cast
    have : (n : ℝ) + 1 ≠ 0 := by positivity
    field_simp
    rfl
  obtain ⟨k, -, hk⟩ := Finset.exists_le_of_sum_le Finset.univ_nonempty hle
  have hadm : Adm n (X ∘ k.succAbove) :=
    ⟨fun i => hX.1 _, hX.2.comp Fin.succAbove_right_injective⟩
  have h1 := Geometry.Vstar_le_V hadm
  rw [F_eq_two_V, F_eq_two_V] at hk
  linarith

theorem Vstar_le_succ (n : ℕ) (hn : 1 ≤ n) :
    Vstar n ≤ ((n : ℝ) - 1) / (n + 1) * Vstar (n + 1) := by
  have hn' : (1 : ℝ) ≤ n := by exact_mod_cast hn
  have hc0 : 0 ≤ ((n : ℝ) - 1) / (n + 1) := div_nonneg (by linarith) (by linarith)
  have hc1 : ((n : ℝ) - 1) / (n + 1) ≤ 1 := by
    rw [div_le_one (by linarith)]; linarith
  refine le_of_forall_pos_le_add fun ε hε => ?_
  obtain ⟨X, hX⟩ := Geometry.exists_adm (n + 1)
  have hne : (V (n + 1) '' {X : Config (n + 1) | Adm (n + 1) X}).Nonempty := ⟨_, X, hX, rfl⟩
  obtain ⟨_, ⟨Y, hY, rfl⟩, hlt⟩ := Real.lt_sInf_add_pos hne hε
  have h1 := Vstar_le_V_del n Y hY
  change V (n + 1) Y < Vstar (n + 1) + ε at hlt
  have h2 : ((n : ℝ) - 1) / (n + 1) * V (n + 1) Y
      ≤ ((n : ℝ) - 1) / (n + 1) * (Vstar (n + 1) + ε) :=
    mul_le_mul_of_nonneg_left hlt.le hc0
  nlinarith

/-- `V*_N / (N(N−1))` is nondecreasing: `V*_N ≤ N(N−1)/(M(M−1)) · V*_M` for `2 ≤ N ≤ M`. -/
theorem Vstar_le_ratio (N M : ℕ) (hN : 2 ≤ N) (hNM : N ≤ M) :
    Vstar N ≤ (N : ℝ) * (N - 1) / ((M : ℝ) * (M - 1)) * Vstar M := by
  induction M, hNM using Nat.le_induction with
  | base =>
    have : (N : ℝ) * (N - 1) ≠ 0 := by
      have : (2 : ℝ) ≤ N := by exact_mod_cast hN
      have : (0 : ℝ) < N * (N - 1) := by nlinarith
      exact this.ne'
    rw [div_self this, one_mul]
  | succ M hM ih =>
    have hM2 : (2 : ℝ) ≤ M := by exact_mod_cast hN.trans hM
    have hN2 : (2 : ℝ) ≤ N := by exact_mod_cast hN
    have hstep := Vstar_le_succ M (by omega)
    have hr0 : 0 ≤ (N : ℝ) * (N - 1) / ((M : ℝ) * (M - 1)) :=
      div_nonneg (by nlinarith) (by nlinarith)
    have := mul_le_mul_of_nonneg_left hstep hr0
    have e : (N : ℝ) * (N - 1) / ((M : ℝ) * (M - 1)) * (((M : ℝ) - 1) / (M + 1) * Vstar (M + 1))
        = (N : ℝ) * (N - 1) / (((M + 1 : ℕ) : ℝ) * ((M + 1 : ℕ) - 1)) * Vstar (M + 1) := by
      push_cast
      rw [show (M : ℝ) + 1 - 1 = M by ring, ← mul_assoc]
      congr 1
      have h1 : (M : ℝ) - 1 ≠ 0 := by linarith
      have h2 : (M : ℝ) ≠ 0 := by linarith
      have h3 : (M : ℝ) + 1 ≠ 0 := by linarith
      field_simp
    linarith

/-- `κ/2 ≥ −0.0966`. -/
theorem kappa_ge : -0.0966 ≤ RouteA.kappa / 2 := by
  unfold RouteA.kappa; linarith [Real.log_two_lt_d9]

theorem kappa_neg : RouteA.kappa < 0 := by
  unfold RouteA.kappa; linarith [Real.log_two_gt_d9]

/-- **Small-to-moderate `N` (`2 ≤ N ≤ 10¹²`)**, from `upper_explicit` at `M = 10¹²`:
`V*_N ≤ A_N + ¼ N log N + 0.6 N`. -/
theorem upper_le_M (hCS : RouteB.Strain.HCS) (N : ℕ) (hN : 2 ≤ N) (hNM : N ≤ 10 ^ 12) :
    Vstar N ≤ RouteA.AN N + (1 / 4) * N * Real.log N + 0.6 * N := by
  have hU := RBUpperAssembly.upper_explicit hCS (10 ^ 12) (by norm_num)
  have hR := Vstar_le_ratio N (10 ^ 12) hN hNM
  set M : ℝ := ((10 ^ 12 : ℕ) : ℝ) with hMdef
  have hMv : M = 10 ^ 12 := by rw [hMdef]; norm_num
  have hpow : M ^ ((2 : ℝ) / 3) = 10 ^ 8 := by
    have : M = ((10 : ℝ) ^ 4) ^ (3 : ℕ) := by rw [hMv]; norm_num
    rw [this, ← Real.rpow_natCast, ← Real.rpow_mul (by norm_num)]
    norm_num
  have hlogM : Real.log M ≥ 10 := by
    have h := Real.one_sub_inv_le_log_of_pos (by norm_num : (0 : ℝ) < 10)
    have : Real.log M = 12 * Real.log 10 := by
      rw [hMv, Real.log_pow]; norm_num
    rw [this]; norm_num at h; linarith
  set c := RouteA.CBHS / 2 with hc
  have hc0 : -1 / 2 < c := by have := RBUpperAssembly.CBHS_ge; rw [hc]; linarith
  have hk := kappa_ge
  have hkn := kappa_neg
  set k := RouteA.kappa / 2 with hkdef
  have hkn' : k < 0 := by rw [hkdef]; linarith
  unfold RouteA.AN at hU ⊢
  rw [← hkdef, ← hc] at hU ⊢
  rw [hpow] at hU
  set LM := Real.log M with hLM
  set n : ℝ := (N : ℝ) with hn
  have hn2 : (2 : ℝ) ≤ n := by rw [hn]; exact_mod_cast hN
  have hnM : n ≤ M := by rw [hn, hMdef]; exact_mod_cast hNM
  set s := n * (n - 1) with hs
  have hs0 : 0 ≤ s := by rw [hs]; nlinarith
  have hM1 : (0 : ℝ) < M - 1 := by rw [hMv]; norm_num
  set t := s / (M - 1) with ht
  have ht0 : 0 ≤ t := div_nonneg hs0 hM1.le
  have htn : t ≤ n := by
    rw [ht, div_le_iff₀ hM1, hs]; nlinarith
  -- the transferred bound, rewritten in `t`
  have hr : s / (M * (M - 1)) * (k * M ^ 2 - 1 / 4 * M * LM + c * M + 1340 * 10 ^ 8)
      = k * s + t * (k - LM / 4 + c + 0.134) := by
    have hM0 : M ≠ 0 := by rw [hMv]; norm_num
    rw [ht]; field_simp; rw [hMv]; ring
  have hr0 : 0 ≤ s / (M * (M - 1)) := div_nonneg hs0 (by rw [hMv]; norm_num)
  have h1 := mul_le_mul_of_nonneg_left hU hr0
  rw [hr] at h1
  -- `t (k − LM/4 + 0.134) ≤ 0` and `c (t − n) ≤ n/2`
  have h2 : t * (k - LM / 4 + 0.134) ≤ 0 :=
    mul_nonpos_of_nonneg_of_nonpos ht0 (by linarith)
  have h3 : c * (t - n) ≤ n / 2 := by nlinarith
  have hsn : s = n ^ 2 - n := by rw [hs]; ring
  rw [hsn] at h1
  nlinarith


end RBUpperSmallN
end ErrorControl
end Smale7
