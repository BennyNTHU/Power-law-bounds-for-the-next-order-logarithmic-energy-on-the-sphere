import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15812L10010c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15812L10010b
namespace BoxTrial.QKTL15812L10010
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- K6 quad T step on the packets of `TL15812L10010` (archive row 15812); staged required K = 17.15 -/
def target : Box := (cutBox (cutBox (cutBox (cutBox (cutBox (⟨(2417610036982989/4503599627370496),(1209548966635377/2251799813685248),0,(4998995586381251/2305843009213693952),(2362806507625513/4503599627370496),(593142542720041/1125899906842624)⟩ : Box) 0 (4836707970253743/9007199254740992) true) 1 (4998995586381251/4611686018427387904) false) 2 (4735376678505677/9007199254740992) false) 0 (2418725959198813/4503599627370496) true) 2 (295655927929897/562949953421312) false)
def sc : Fin 3 → ℚ := ![(1/10), (1/1), (1/2)]
def fl : ℚ := (93/10000000000)
def κ : ℚ := (9/20)
def τ : ℚ := (21/20000000000)
private theorem pass : (decide (fl ≤ quadLowerK BoxTrial.P15812L10010c.jet BoxTrial.P15812L10010b.jet target sc 0 dq) &&
    decide (-τ ≤ quadLowerK BoxTrial.P15812L10010c.jet BoxTrial.P15812L10010b.jet target sc κ dq)) = true := by
  decide +kernel
theorem quad : QuadClaim fl κ τ target := by
  intro d m w hx
  have hs : ∀ i, 0 < sc i := by intro i; fin_cases i <;> simp [sc]
  obtain ⟨h0, h1⟩ := Bool.and_eq_true_iff.mp pass
  have a0 := taylorQuad (b := target) BoxTrial.P15812L10010b.valid BoxTrial.P15812L10010c.valid hs 0 dq hx
  have a1 := taylorQuad (b := target) BoxTrial.P15812L10010b.valid BoxTrial.P15812L10010c.valid hs κ dq hx
  have c0 : ((fl : ℚ) : ℝ) ≤ ((quadLowerK BoxTrial.P15812L10010c.jet BoxTrial.P15812L10010b.jet target sc 0 dq : ℚ) : ℝ) :=
    Rat.cast_le.mpr (of_decide_eq_true h0)
  have c1 : ((-τ : ℚ) : ℝ) ≤ ((quadLowerK BoxTrial.P15812L10010c.jet BoxTrial.P15812L10010b.jet target sc κ dq : ℚ) : ℝ) :=
    Rat.cast_le.mpr (of_decide_eq_true h1)
  push_cast at a0 c1
  constructor
  · linarith
  · linarith
theorem gain : GainClaim 40 target := gainClaim_of_quad (by norm_num) quad (by decide +kernel)
end BoxTrial.QKTL15812L10010
