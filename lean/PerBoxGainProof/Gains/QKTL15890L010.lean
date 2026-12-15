import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15890L010c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15890L010b
namespace BoxTrial.QKTL15890L010
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- K6 quad T step on the packets of `TL15890L010` (archive row 15890); staged required K = 16.51 -/
def target : Box := (cutBox (cutBox (cutBox (⟨(4839683762829273/9007199254740992),(2420027868450607/4503599627370496),0,(4998995586381251/9223372036854775808),(2355483760184525/4503599627370496),(4715849351996375/9007199254740992)⟩ : Box) 1 (4998995586381251/18446744073709551616) false) 2 (589176054522839/1125899906842624) true) 0 (1209967437466311/2251799813685248) false)
def sc : Fin 3 → ℚ := ![(1/20), (1/1), (1/2)]
def fl : ℚ := (163/500000000000)
def κ : ℚ := (9/20)
def τ : ℚ := (23/1000000000000)
private theorem pass : (decide (fl ≤ quadLowerK BoxTrial.P15890L010c.jet BoxTrial.P15890L010b.jet target sc 0 dq) &&
    decide (-τ ≤ quadLowerK BoxTrial.P15890L010c.jet BoxTrial.P15890L010b.jet target sc κ dq)) = true := by
  decide +kernel
theorem quad : QuadClaim fl κ τ target := by
  intro d m w hx
  have hs : ∀ i, 0 < sc i := by intro i; fin_cases i <;> simp [sc]
  obtain ⟨h0, h1⟩ := Bool.and_eq_true_iff.mp pass
  have a0 := taylorQuad (b := target) BoxTrial.P15890L010b.valid BoxTrial.P15890L010c.valid hs 0 dq hx
  have a1 := taylorQuad (b := target) BoxTrial.P15890L010b.valid BoxTrial.P15890L010c.valid hs κ dq hx
  have c0 : ((fl : ℚ) : ℝ) ≤ ((quadLowerK BoxTrial.P15890L010c.jet BoxTrial.P15890L010b.jet target sc 0 dq : ℚ) : ℝ) :=
    Rat.cast_le.mpr (of_decide_eq_true h0)
  have c1 : ((-τ : ℚ) : ℝ) ≤ ((quadLowerK BoxTrial.P15890L010c.jet BoxTrial.P15890L010b.jet target sc κ dq : ℚ) : ℝ) :=
    Rat.cast_le.mpr (of_decide_eq_true h1)
  push_cast at a0 c1
  constructor
  · linarith
  · linarith
theorem gain : GainClaim 40 target := gainClaim_of_quad (by norm_num) quad (by decide +kernel)
end BoxTrial.QKTL15890L010
