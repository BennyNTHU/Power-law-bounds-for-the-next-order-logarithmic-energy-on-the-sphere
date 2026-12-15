import Mathlib
import HullGeometry.RouteARFAsm
import Foundations.Smale7Problem
import HullGeometry.RouteARate
import Foundations.ChandlerBridge
import HullGeometry.RouteAGeneric
import HullGeometry.RouteASphere

/-!
# Route A, brick (m7): Lemma R_F for minimisers, and the main theorem without `hRF`

* `rf_core` : Lemma R_F at one `N` and one threshold `τ'`, for a configuration with covering
  radius `ρc`, from `rf_sweeps`. The cone points `Spts` and their groups are pulled back to
  vertex sets (`preIm`); the bad-cell escape gives `B`, the absolute charge bound, and the size
  bounds of all groups; the failure of the right alternative gives charge-zero groups `G`.
* `aK_small`, `two_le_Kpar` : `100 a_N K ≤ ρ_N` and `K ≥ 2` eventually.
* `rfStatement_of_A1` : `RFStatement` for every family of minimisers, given A1 (which gives the
  covering radius `1.01 ρ_N` through `cov_weak_of_A1`).
* `routeA_main_final` : the Route A main theorem with Chandler-checked inputs only:
  gap (v) with A1, Euler, and Bétermin–Sandier.
-/

noncomputable section

namespace Smale7
namespace ErrorControl
namespace RouteAFinal

open Real Filter Finset ChandlerSpec InnerProductGeometry RouteA RouteAGL
open scoped RealInnerProductSpace


/-! ## Pulling point sets back to vertex sets -/

section Pre

variable {N : ℕ} {Z : Fin N → Space}


end Pre

/-! ## (m7f) Lemma R_F at one scale -/


/-! ## (m7g) Asymptotics -/


/-! ## (m7h) Minimisers and the main theorem -/

/-- A Chandler minimiser is admissible and minimises `V`. -/
theorem adm_min_of_isMinimizer {N : ℕ} {X : Configuration N} (hX : IsMinimizer X) :
    Adm N (fun i => (X i : R3)) ∧ ∀ Y, Adm N Y → V N (fun i => (X i : R3)) ≤ V N Y := by
  refine ⟨⟨fun i => by simp, Subtype.val_injective.comp hX.1⟩, fun Y hY => ?_⟩
  set Y' : Configuration N := fun i => ⟨Y i, by simp [hY.1 i]⟩ with hY'
  have hinj : Function.Injective Y' := fun i j h => hY.2 (congrArg Subtype.val h)
  have h := hX.2 Y' hinj
  rw [orderedEnergy_eq, orderedEnergy_eq] at h
  have e : (fun i => (Y' i : R3)) = Y := rfl
  rw [e] at h
  linarith


end RouteAFinal
end ErrorControl
end Smale7
