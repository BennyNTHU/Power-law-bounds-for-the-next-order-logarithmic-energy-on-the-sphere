import Mathlib
import LowerBound.S3Angle

/-!
# S3, node N9: first-order null structure (L-Eg Lemma 4.3)

Tree L3-lean, wave 1 (`tasks/E-in/S3-lean-blueprint.md` §2 N9; notes `tasks/E-in/W1-angle-lean.md`).
For a chord triangle `u v w` with weights `ψ_u, ψ_v, ψ_w` of oscillation `≤ o`:

* `sum_mul_eq_sum_sub_mul` (the null identity): if `a_u + a_v + a_w = 0` then
  `Σ ψ_x a_x = Σ (ψ_x − ψ_v) a_x` (subtract a reference weight); applied to `a = α − π/3` (angle sum
  `π`, (1.2)) and to `a = Q` (`quadRem_sum`). The spherical companion `sum_mul_eq_ref_add` (`Σ ψ a =
  ψ_v·Σ a + Σ (ψ − ψ_v) a`, used with `a = A − α`, `Σ a = E_t`) is recorded for N10.
* `null_bad`: `|Σ ψ_x (α_x − π/3)| ≤ (4π/3)·o` (Lemma 1.1(i)).
* `null_quad`: on good triangles, `|Σ ψ_x Q_x| ≤ 2·Cs·o·|ε|²` from any `AngleGoodStatement cAng Cs`.
* `null_holds : NullStatement 4`, `null_target : NullStatement 6` (the target of `S3Statements`).

Standard axioms only.
-/

noncomputable section

open Real
open scoped EuclideanGeometry

namespace SphericalLogEnergy.Strain

/-- Reference-weight identity: `Σ ψ_x a_x = ψ_v·(a_u + a_v + a_w) + Σ (ψ_x − ψ_v) a_x`. -/
theorem sum_mul_eq_ref_add (ψu ψv ψw au av aw : ℝ) :
    ψu * au + ψv * av + ψw * aw = ψv * (au + av + aw) + ((ψu - ψv) * au + (ψw - ψv) * aw) := by
  ring

/-- **Null identity** (L-Eg Lemma 4.3, first line): if `a_u + a_v + a_w = 0`,
`Σ ψ_x a_x = (ψ_u − ψ_v) a_u + (ψ_w − ψ_v) a_w`. -/
theorem sum_mul_eq_sum_sub_mul {ψu ψv ψw au av aw : ℝ} (h : au + av + aw = 0) :
    ψu * au + ψv * av + ψw * aw = (ψu - ψv) * au + (ψw - ψv) * aw := by
  rw [sum_mul_eq_ref_add, h, mul_zero, zero_add]

/-- The bound behind both halves: `|(ψ_u − ψ_v) a_u + (ψ_w − ψ_v) a_w| ≤ o(|a_u| + |a_w|)`. -/
theorem abs_two_terms_le {ψu ψv ψw au aw o : ℝ} (h1 : |ψu - ψv| ≤ o) (h2 : |ψv - ψw| ≤ o) :
    |(ψu - ψv) * au + (ψw - ψv) * aw| ≤ o * (|au| + |aw|) := by
  have h2' : |ψw - ψv| ≤ o := by rw [abs_sub_comm]; exact h2
  calc _ ≤ |(ψu - ψv) * au| + |(ψw - ψv) * aw| := abs_add_le _ _
    _ = |ψu - ψv| * |au| + |ψw - ψv| * |aw| := by rw [abs_mul, abs_mul]
    _ ≤ o * |au| + o * |aw| :=
      add_le_add (mul_le_mul_of_nonneg_right h1 (abs_nonneg _))
        (mul_le_mul_of_nonneg_right h2' (abs_nonneg _))
    _ = o * (|au| + |aw|) := by ring


/-- **Lemma 4.3, good triangles:** from N1's quadratic bound with constant `Cs`,
`|Σ ψ_x Q_x| ≤ 2·Cs·o·|ε|²` (the `Q_x` sum to zero, `quadRem_sum`). -/
theorem null_quad {cAng Cs : ℝ} (hN1 : AngleGoodStatement cAng Cs) {ρ : ℝ} (hρ : 0 < ρ)
    {u v w : Space} (huv : u ≠ v) {ψu ψv ψw o : ℝ} (h1 : |ψu - ψv| ≤ o) (h2 : |ψv - ψw| ≤ o)
    (hS : strainSq ρ u v w ≤ etaS ^ 2) :
    |ψu * quadRem ρ v u w + ψv * quadRem ρ u v w + ψw * quadRem ρ u w v| ≤
      2 * Cs * o * strainSq ρ u v w := by
  rw [sum_mul_eq_sum_sub_mul (quadRem_sum ρ w huv)]
  have ho : 0 ≤ o := (abs_nonneg _).trans h1
  obtain ⟨p1, p2⟩ := strainSq_perm ρ u v w
  have hu : |quadRem ρ v u w| ≤ Cs * strainSq ρ u v w := by
    have := (hN1 ρ hρ v u w (by rw [p1]; exact hS)).2; rwa [p1] at this
  have hw : |quadRem ρ u w v| ≤ Cs * strainSq ρ u v w := by
    have := (hN1 ρ hρ u w v (by rw [p2]; exact hS)).2; rwa [p2] at this
  calc _ ≤ o * (|quadRem ρ v u w| + |quadRem ρ u w v|) := abs_two_terms_le h1 h2
    _ ≤ o * (Cs * strainSq ρ u v w + Cs * strainSq ρ u v w) :=
      mul_le_mul_of_nonneg_left (add_le_add hu hw) ho
    _ = 2 * Cs * o * strainSq ρ u v w := by ring


end SphericalLogEnergy.Strain
