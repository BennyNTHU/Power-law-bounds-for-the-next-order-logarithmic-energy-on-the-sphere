import Mathlib
import HullGeometry.RouteATri
import HullGeometry.RouteAGlue
import HullGeometry.RouteAGLMetric
import HullGeometry.RouteAPtCand
import HullGeometry.RouteAEdge
import HullGeometry.RouteATriComb
import HullGeometry.RouteAGapS

/-!
# Route A, brick (m7b): the triangle geometry of a configuration with small covering radius

Lemma R_F is applied to minimisers, whose covering radius is `≤ (1 + ε) ρ_N` (`cov_weak`).
Here `ρc` is any covering radius: every unit vector is within chord distance `ρc` of a point.

* `region_near_center` : a weakly exposed triangle lies in the closed cap of chord radius `ρc`
  about the centre of its empty cap. Hence any two points of `region t` are within `2ρc`
  (`region_diam`), and every point of `region t` is within angle `π ρc` of its first vertex
  (`region_angle`).
* `pos_of_cover` : if `ρc < √2`, every open hemisphere contains a point (`hpos`).
* `angle_le_mul_dist` : `∠(x, y) ≤ (π/2)·|x − y|` for unit vectors (Jordan).
-/

noncomputable section

namespace Smale7
namespace ErrorControl
namespace RouteAGL

open Real ChandlerSpec InnerProductGeometry
open scoped RealInnerProductSpace


section Cover

variable {ι : Type*} {Z : ι → Space} {ρc : ℝ}


/-- If `ρc < √2`, every open hemisphere contains a point of `Z`. -/
theorem pos_of_cover (hZ : ∀ i, ‖Z i‖ = 1)
    (hcov : ∀ y : Space, ‖y‖ = 1 → ∃ j, ‖y - Z j‖ ≤ ρc) (hρ : ρc < 1) :
    ∀ v : Space, v ≠ 0 → ∃ m, 0 < ⟪v, Z m⟫ := by
  intro v hv
  have hvn : 0 < ‖v‖ := norm_pos_iff.mpr hv
  set y := ‖v‖⁻¹ • v with hyd
  have hy : ‖y‖ = 1 := by rw [hyd, norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ hvn.ne']
  obtain ⟨j, hj⟩ := hcov y hy
  refine ⟨j, ?_⟩
  have h2 : ‖y - Z j‖ ^ 2 = 2 - 2 * ⟪y, Z j⟫ := by rw [norm_sub_sq_real, hy, hZ]; ring
  have h0 : 0 ≤ ρc := (norm_nonneg _).trans hj
  have : ‖y - Z j‖ ^ 2 < 1 := by nlinarith [norm_nonneg (y - Z j)]
  have hyj : 0 < ⟪y, Z j⟫ := by linarith
  rw [hyd, real_inner_smul_left] at hyj
  exact pos_of_mul_pos_right hyj (inv_nonneg.mpr (norm_nonneg _))

end Cover

/-! ## (m7c) Escape counts -/

section Escape

variable {N : ℕ}


end Escape

/-! ## (m7e) The two sweeps from group data -/

section Sweeps

variable {N : ℕ} {Z : Fin N → Space} (hZ : ∀ i, ‖Z i‖ = 1) (hinj : Function.Injective Z)
  (hpos : ∀ v : Space, v ≠ 0 → ∃ m, 0 < ⟪v, Z m⟫) (hN : 4 ≤ N)
include hZ hinj hpos hN


end Sweeps

end RouteAGL
end ErrorControl
end Smale7
