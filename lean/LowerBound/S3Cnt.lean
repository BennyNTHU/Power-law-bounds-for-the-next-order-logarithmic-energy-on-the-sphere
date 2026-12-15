import Mathlib
import LowerBound.S3Angle
import LowerBound.S3Sph

/-!
# N4 `S3Cnt`: Lemma Cnt, simplified (a defect vertex has a bad triangle in its star)

Tree L3-lean, wave 2 (`tasks/E-in/S3-lean-blueprint.md` §2 N4, §3 S-C; notes `tasks/E-in/W2-cnt-lean.md`).

* `badAtDefect_holds (hsum : SumSphAngleStatement) : BadAtDefectStatement` — if every triangle at `v` is
  good (`|ε_t| ≤ η₁`), then `α_t(v) ∈ π/3 ± 1/10` (N1, `angle_dev_le`), `A_t(v) − α_t(v) ∈ [0, ρ₀²/5]`
  (N2, `sphChordGood_holds`), and `Σ_{t∋v} A_t(v) = 2π` (N3, hypothesis) with `#triAt v = deg v` force
  `deg·(π/3 − 1/10) ≤ 2π ≤ deg·(π/3 + 1/10 + 1/50000)`, i.e. `deg = 6`.
* `stildeGeDefects_holds (hsum : SumSphAngleStatement) : StildeGeDefectsStatement` — `S̃ ≥ (η₁²/3)·M`
  (`c₂ = η₁²/3 = 1/1200`), via `stildeGeDefects_of_badAtDefect` of `S3Statements`.

The only hypothesis is N3's `SumSphAngleStatement` (discharged by `S3Fan` at the assembly).
Standard axioms only.
-/

noncomputable section

open Finset Real
open scoped RealInnerProductSpace EuclideanGeometry

namespace SphericalLogEnergy.Strain

open Smale7.ErrorControl.RouteAGL (triAt MemT region)

/-- A chord triangle with `|ε| ≤ η₁` has all angles within `1/10` of `π/3`. -/
theorem angle_near_pi_div_three {ρ : ℝ} (hρ : 0 < ρ) {u v w : Space}
    (h : strainSq ρ u v w ≤ etaS ^ 2) : |∠ u v w - π / 3| ≤ 1 / 10 := by
  have h1 := angle_dev_le hρ h
  have h2 : √(strainSq ρ u v w) ≤ 1 / 20 := by
    have : √(etaS ^ 2) = 1 / 20 := by rw [Real.sqrt_sq etaS_pos.le]; unfold etaS; norm_num
    rw [← this]; exact Real.sqrt_le_sqrt h
  linarith

/-- The strain of the chord triangle seen from a vertex `v` of `t ∈ T` is `|ε_t|²`. -/
theorem strainSq_at_eq_triSq {N : ℕ} {Z : Fin N → Space} {t : Fin N × Fin N × Fin N}
    (ht : t ∈ T Z) {v : Fin N} (hv : MemT v t) :
    strainSq (rho0 N) (Z (oppPair t v).1) (Z v) (Z (oppPair t v).2) = triSq Z t := by
  obtain ⟨h12, h23⟩ := mem_T_lt ht
  rw [triSq_eq_strainSq]
  rcases hv with rfl | rfl | rfl
  · rw [oppPair_fst]
    exact (strainSq_perm _ _ _ _).1
  · rw [oppPair_snd h12.ne']
  · rw [oppPair_thd (h12.trans h23).ne' h23.ne']
    exact (strainSq_perm _ _ _ _).2

/-- On a good triangle of `T` (`ρ₀ ≤ 1/100`), the spherical angle at each vertex lies in
`[π/3 − 1/10, π/3 + 1/10 + 1/50000]`. -/
theorem sphAngleAt_good_bounds {N : ℕ} {Z : Fin N → Space} (hZ : HullConfig Z)
    (hρ : rho0 N ≤ 1 / 100) {t : Fin N × Fin N × Fin N} (ht : t ∈ T Z)
    (hgood : triSq Z t ≤ etaS ^ 2) {v : Fin N} (hv : MemT v t) :
    π / 3 - 1 / 10 ≤ sphAngleAt Z t v ∧ sphAngleAt Z t v ≤ π / 3 + 1 / 10 + 1 / 50000 := by
  have hρ0 : 0 < rho0 N := rho0_pos (by have := hZ.1; omega)
  have hS : strainSq (rho0 N) (Z (oppPair t v).1) (Z v) (Z (oppPair t v).2) ≤ etaS ^ 2 := by
    rw [strainSq_at_eq_triSq ht hv]; exact hgood
  have ha := abs_le.mp (angle_near_pi_div_three hρ0 hS)
  have hc : chordAngleAt Z t v = ∠ (Z (oppPair t v).1) (Z v) (Z (oppPair t v).2) := rfl
  obtain ⟨hl, hu⟩ := sphChordGood_holds N Z hZ hρ t ht hgood v hv
  have hρ2 : rho0 N ^ 2 ≤ 1 / 10000 := by nlinarith
  have hρ2' : 0 ≤ rho0 N ^ 2 := sq_nonneg _
  rw [← hc] at ha
  constructor <;> nlinarith

/-- **N4, `BadAtDefectStatement`** (given N3's `Σ_{t∋v} A_t(v) = 2π`). -/
theorem badAtDefect_holds (hsum : SumSphAngleStatement) : BadAtDefectStatement := by
  classical
  intro N Z hZ hρ v hdeg
  by_contra hcon
  push Not at hcon
  have hb : ∀ t ∈ triAt Z v, π / 3 - 1 / 10 ≤ sphAngleAt Z t v ∧
      sphAngleAt Z t v ≤ π / 3 + 1 / 10 + 1 / 50000 := fun t ht =>
    sphAngleAt_good_bounds hZ hρ (Finset.mem_filter.mp ht).1 (hcon t ht)
      (Finset.mem_filter.mp ht).2
  have hs := hsum N Z hZ v
  have hlo : ((triAt Z v).card : ℝ) * (π / 3 - 1 / 10) ≤ 2 * π := by
    rw [← hs, ← nsmul_eq_mul]
    exact Finset.card_nsmul_le_sum _ _ _ fun t ht => (hb t ht).1
  have hhi : 2 * π ≤ ((triAt Z v).card : ℝ) * (π / 3 + 1 / 10 + 1 / 50000) := by
    rw [← hs, ← nsmul_eq_mul]
    exact Finset.sum_le_card_nsmul _ _ _ fun t ht => (hb t ht).2
  rw [deg_eq_card_triAt hZ v] at hlo hhi
  have hpi1 := Real.pi_gt_three
  have hpi2 := Real.pi_lt_four
  rcases Nat.lt_or_gt_of_ne hdeg with h | h
  · have h5 : (deg Z v : ℝ) ≤ 5 := by exact_mod_cast Nat.lt_succ_iff.mp h
    nlinarith
  · have h7 : (7 : ℝ) ≤ deg Z v := by exact_mod_cast h
    nlinarith

/-- **N4 (Lemma Cnt), `StildeGeDefectsStatement`**: `S̃ ≥ (η₁²/3)·M` (given N3). -/
theorem stildeGeDefects_holds (hsum : SumSphAngleStatement) : StildeGeDefectsStatement :=
  stildeGeDefects_of_badAtDefect (badAtDefect_holds hsum)

end SphericalLogEnergy.Strain
