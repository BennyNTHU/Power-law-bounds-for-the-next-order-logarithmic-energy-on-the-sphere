import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15911L10c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15911L10b
namespace BoxTrial.QKTL15911L10
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- K6 quad T step on the packets of `TL15911L10` (archive row 15911); staged required K = 15.41 -/
def target : Box := (cutBox (cutBox (⟨(4844147451692569/9007199254740992),(1211780811067025/2251799813685248),0,(4998995586381251/1152921504606846976),(4686558362232423/9007199254740992),(2362806507625513/4503599627370496)⟩ : Box) 1 (4998995586381251/2305843009213693952) true) 2 (1176521422185431/2251799813685248) false)
def sc : Fin 3 → ℚ := ![(1/20), (1/1), (1/2)]
def fl : ℚ := (63/500000000)
def κ : ℚ := (9/20)
def τ : ℚ := (-313/100000000000)
private theorem pass : (decide (fl ≤ quadLowerK BoxTrial.P15911L10c.jet BoxTrial.P15911L10b.jet target sc 0 dq) &&
    decide (-τ ≤ quadLowerK BoxTrial.P15911L10c.jet BoxTrial.P15911L10b.jet target sc κ dq)) = true := by
  decide +kernel
theorem quad : QuadClaim fl κ τ target := by
  intro d m w hx
  have hs : ∀ i, 0 < sc i := by intro i; fin_cases i <;> simp [sc]
  obtain ⟨h0, h1⟩ := Bool.and_eq_true_iff.mp pass
  have a0 := taylorQuad (b := target) BoxTrial.P15911L10b.valid BoxTrial.P15911L10c.valid hs 0 dq hx
  have a1 := taylorQuad (b := target) BoxTrial.P15911L10b.valid BoxTrial.P15911L10c.valid hs κ dq hx
  have c0 : ((fl : ℚ) : ℝ) ≤ ((quadLowerK BoxTrial.P15911L10c.jet BoxTrial.P15911L10b.jet target sc 0 dq : ℚ) : ℝ) :=
    Rat.cast_le.mpr (of_decide_eq_true h0)
  have c1 : ((-τ : ℚ) : ℝ) ≤ ((quadLowerK BoxTrial.P15911L10c.jet BoxTrial.P15911L10b.jet target sc κ dq : ℚ) : ℝ) :=
    Rat.cast_le.mpr (of_decide_eq_true h1)
  push_cast at a0 c1
  constructor
  · linarith
  · linarith
theorem gain : GainClaim 40 target := gainClaim_of_quad (by norm_num) quad (by decide +kernel)
end BoxTrial.QKTL15911L10
