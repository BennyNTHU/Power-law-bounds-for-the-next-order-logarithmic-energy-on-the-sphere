import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Enclosures.TaylorBoxes.R01.P1822Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R01.P1822Q32b
namespace BoxTrial.TQ1822Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(3112236172733839/9007199254740992),(1603730767575407/4503599627370496),(4998995586381251/72057594037927936),(4998995586381251/36028797018963968),(4998995586381251/9007199254740992),(1405967508669727/2251799813685248)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
/-- per-box floor (K4: staged quad 24790485241395e-15 rounded down) -/
def floorAt : ℚ := 3/125
theorem marginAt : BoxMarginAt target floorAt :=
  taylorMarginAt BoxTrial.P1822Q32b.valid BoxTrial.P1822Q32c.valid (s := sc) (by decide +kernel)
theorem margin : BoxMargin target := boxMargin_of_at marginAt (by decide +kernel)
theorem quad : BoxTrial.K6.QuadClaim floorAt 0 0 target := BoxTrial.K6.quadClaim_of_at marginAt (by decide +kernel)
theorem gain : BoxTrial.K6.GainClaim 40 target :=
  BoxTrial.K6.gainClaim_of_at (by norm_num) marginAt (by decide +kernel)
end BoxTrial.TQ1822Q32
