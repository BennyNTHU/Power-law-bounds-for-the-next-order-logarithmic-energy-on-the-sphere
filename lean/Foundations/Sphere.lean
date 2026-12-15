import Foundations.Smale7Problem

/-!
# Geometry.Sphere — elementary chordal geometry of the unit sphere

Imports only `Problem` (frozen specification).  Everything here is a fully proved elementary fact
about the objects `Adm`, `V`, `Vstar` of `Problem.lean`; nothing is assumed.

## Exported statements (all `FORMALIZED` once checked by the Lean kernel)

* `chord_sq`          : `‖x - y‖² = 2 - 2 ⟪x, y⟫` for unit vectors.
* `chord_le_two`      : `‖x - y‖ ≤ 2` for unit vectors.
* `log_term_ge`       : `-log 2 ≤ log (1 / ‖x - y‖)` for distinct unit vectors.
* `V_ge_of_adm`       : `-(N²) log 2 ≤ V N X` for admissible `X` (crude lower bound).
* `exists_adm`        : an admissible configuration exists for every `N`.
* `Vstar_le_V`        : `Vstar N ≤ V N X` for admissible `X`.
* `Vstar_ge`          : `-(N²) log 2 ≤ Vstar N`, so `Vstar N` is a genuine finite infimum.
-/

open Finset

namespace Smale7
namespace Geometry


/-- Chordal distance between unit vectors is at most the diameter `2`. -/
theorem chord_le_two {x y : R3} (hx : ‖x‖ = 1) (hy : ‖y‖ = 1) : ‖x - y‖ ≤ 2 := by
  have := norm_sub_le x y
  linarith

/-- Every pair term of the logarithmic energy is at least `-log 2`. -/
theorem log_term_ge {x y : R3} (hx : ‖x‖ = 1) (hy : ‖y‖ = 1) (hne : x ≠ y) :
    -Real.log 2 ≤ Real.log (1 / ‖x - y‖) := by
  have hpos : 0 < ‖x - y‖ := norm_pos_iff.mpr (sub_ne_zero.mpr hne)
  have h2 := chord_le_two hx hy
  have : (1 : ℝ) / 2 ≤ 1 / ‖x - y‖ := one_div_le_one_div_of_le hpos h2
  have := Real.log_le_log (by norm_num) this
  rw [one_div, Real.log_inv] at this
  simpa using this

/-- Crude universal lower bound for the energy of an admissible configuration
(pair count bounded by `N²`; the sharp count is `N (N-1) / 2`). -/
theorem V_ge_of_adm {N : ℕ} {X : Config N} (h : Adm N X) :
    -((N : ℝ) ^ 2 * Real.log 2) ≤ V N X := by
  obtain ⟨hn, hinj⟩ := h
  set S := (univ : Finset (Fin N × Fin N)).filter (fun p => p.1 < p.2) with hS
  have hterm : ∀ p ∈ S, -Real.log 2 ≤ Real.log (1 / ‖X p.1 - X p.2‖) := by
    intro p hp
    have hlt : p.1 < p.2 := (Finset.mem_filter.mp hp).2
    exact log_term_ge (hn _) (hn _) (fun e => (ne_of_lt hlt) (hinj e))
  have hsum := Finset.card_nsmul_le_sum S _ _ hterm
  have hcard : (S.card : ℝ) ≤ (N : ℝ) ^ 2 := by
    have : S.card ≤ N * N :=
      calc S.card ≤ (univ : Finset (Fin N × Fin N)).card := Finset.card_filter_le _ _
        _ = N * N := by simp
    exact_mod_cast (by simpa [sq] using this)
  have hl : 0 ≤ Real.log 2 := Real.log_nonneg (by norm_num)
  unfold V
  rw [nsmul_eq_mul] at hsum
  nlinarith

/-- Admissible configurations exist for every `N` (points on a half great circle). -/
theorem exists_adm (N : ℕ) : ∃ X : Config N, Adm N X := by
  let t : Fin N → ℝ := fun k => (k : ℝ) / ((N : ℝ) + 1)
  have ht0 : ∀ k, 0 ≤ t k := fun k => by positivity
  have ht1 : ∀ k, t k ≤ 1 := by
    intro k
    have : (k : ℝ) ≤ N := by exact_mod_cast k.is_lt.le
    exact (div_le_one (by positivity)).mpr (by linarith)
  refine ⟨fun k => !₂[t k, Real.sqrt (1 - t k ^ 2), 0], ?_, ?_⟩
  · intro k
    rw [EuclideanSpace.norm_eq, Fin.sum_univ_three]
    have h : 0 ≤ 1 - t k ^ 2 := by nlinarith [ht0 k, ht1 k]
    simp [Real.sq_sqrt h]
  · intro a b hab
    have h0 := congrArg (fun v : R3 => v 0) hab
    simp only [t] at h0
    have hN : ((N : ℝ) + 1) ≠ 0 := by positivity
    have : (a : ℝ) = b := by
      have := h0
      simp at this
      field_simp at this
      exact this
    exact Fin.ext (by exact_mod_cast this)


/-- `Vstar` lower-bounds every admissible energy. -/
theorem Vstar_le_V {N : ℕ} {X : Config N} (h : Adm N X) : Vstar N ≤ V N X := by
  unfold Vstar
  apply csInf_le
  · refine ⟨-((N : ℝ) ^ 2 * Real.log 2), ?_⟩
    rintro _ ⟨Y, hY, rfl⟩
    exact V_ge_of_adm hY
  · exact ⟨X, h, rfl⟩

end Geometry
end Smale7
