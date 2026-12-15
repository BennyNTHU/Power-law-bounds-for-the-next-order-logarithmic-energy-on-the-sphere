import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15017Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15017Q32b
namespace BoxTrial.TQ15017Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(4969130739864849/9007199254740992),(1248234270117273/2251799813685248),(4998995586381251/144115188075855872),(1874623344892969/36028797018963968),(898257019427881/2251799813685248),(1874623344892969/4503599627370496)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
/-- per-box floor (K4: staged quad 94317503715e-15 rounded down) -/
def floorAt : ℚ := 47/500000
theorem marginAt : BoxMarginAt target floorAt :=
  taylorMarginAt BoxTrial.P15017Q32b.valid BoxTrial.P15017Q32c.valid (s := sc) (by decide +kernel)
theorem margin : BoxMargin target := boxMargin_of_at marginAt (by decide +kernel)
theorem quad : BoxTrial.K6.QuadClaim floorAt 0 0 target := BoxTrial.K6.quadClaim_of_at marginAt (by decide +kernel)
theorem gain : BoxTrial.K6.GainClaim 40 target :=
  BoxTrial.K6.gainClaim_of_at (by norm_num) marginAt (by decide +kernel)
end BoxTrial.TQ15017Q32
