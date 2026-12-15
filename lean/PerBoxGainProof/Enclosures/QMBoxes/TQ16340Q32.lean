import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Enclosures.TaylorBoxes.R16.P16340Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R16.P16340Q32b
namespace BoxTrial.TQ16340Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(627092927634167/1125899906842624),(1260137440419395/2251799813685248),(4998995586381251/144115188075855872),(1874623344892969/36028797018963968),(1718404732818555/4503599627370496),(1874623344892969/4503599627370496)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
/-- per-box floor (K4: staged quad 133513324572e-15 rounded down) -/
def floorAt : ℚ := 13/100000
theorem marginAt : BoxMarginAt target floorAt :=
  taylorMarginAt BoxTrial.P16340Q32b.valid BoxTrial.P16340Q32c.valid (s := sc) (by decide +kernel)
theorem margin : BoxMargin target := boxMargin_of_at marginAt (by decide +kernel)
theorem quad : BoxTrial.K6.QuadClaim floorAt 0 0 target := BoxTrial.K6.quadClaim_of_at marginAt (by decide +kernel)
theorem gain : BoxTrial.K6.GainClaim 40 target :=
  BoxTrial.K6.gainClaim_of_at (by norm_num) marginAt (by decide +kernel)
end BoxTrial.TQ16340Q32
