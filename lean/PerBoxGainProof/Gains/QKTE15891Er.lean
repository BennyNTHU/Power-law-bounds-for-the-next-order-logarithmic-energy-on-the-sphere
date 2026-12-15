import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Enclosures.SplitBoxes.PE15891Erc
import PerBoxGainProof.Enclosures.SplitBoxes.PE15891Erb
namespace BoxTrial.QKTE15891Er
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- K6 quad T step on the packets of `TE15891Er` (archive row 15891); staged required K = 17.56 -/
def target : Box := (⟨(2420027868450607/4503599627370496),(1210106927743289/2251799813685248),0,(4998995586381251/9223372036854775808),(2355483760184525/4503599627370496),(4715849351996375/9007199254740992)⟩ : Box)
def sc : Fin 3 → ℚ := ![(1/10), (1/1), (1/1)]
def fl : ℚ := (47/25000000000)
def κ : ℚ := (2/5)
def τ : ℚ := (241/10000000000000)
private theorem pass : (decide (fl ≤ quadLowerK BoxTrial.PE15891Erc.jet BoxTrial.PE15891Erb.jet target sc 0 dq) &&
    decide (-τ ≤ quadLowerK BoxTrial.PE15891Erc.jet BoxTrial.PE15891Erb.jet target sc κ dq)) = true := by
  decide +kernel
theorem quad : QuadClaim fl κ τ target := by
  intro d m w hx
  have hs : ∀ i, 0 < sc i := by intro i; fin_cases i <;> simp [sc]
  obtain ⟨h0, h1⟩ := Bool.and_eq_true_iff.mp pass
  have a0 := taylorQuad (b := target) BoxTrial.PE15891Erb.valid BoxTrial.PE15891Erc.valid hs 0 dq hx
  have a1 := taylorQuad (b := target) BoxTrial.PE15891Erb.valid BoxTrial.PE15891Erc.valid hs κ dq hx
  have c0 : ((fl : ℚ) : ℝ) ≤ ((quadLowerK BoxTrial.PE15891Erc.jet BoxTrial.PE15891Erb.jet target sc 0 dq : ℚ) : ℝ) :=
    Rat.cast_le.mpr (of_decide_eq_true h0)
  have c1 : ((-τ : ℚ) : ℝ) ≤ ((quadLowerK BoxTrial.PE15891Erc.jet BoxTrial.PE15891Erb.jet target sc κ dq : ℚ) : ℝ) :=
    Rat.cast_le.mpr (of_decide_eq_true h1)
  push_cast at a0 c1
  constructor
  · linarith
  · linarith
theorem gain : GainClaim 40 target := gainClaim_of_quad (by norm_num) quad (by decide +kernel)
end BoxTrial.QKTE15891Er
