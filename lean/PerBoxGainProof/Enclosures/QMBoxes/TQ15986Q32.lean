import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15986Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15986Q32b
namespace BoxTrial.TQ15986Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(2472662199630303/4503599627370496),(4969130739864849/9007199254740992),0,(4998995586381251/288230376151711744),(1874623344892969/4503599627370496),(111/256)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
/-- per-box floor (K4: staged quad 52753053315e-15 rounded down) -/
def floorAt : ℚ := 13/250000
theorem marginAt : BoxMarginAt target floorAt :=
  taylorMarginAt BoxTrial.P15986Q32b.valid BoxTrial.P15986Q32c.valid (s := sc) (by decide +kernel)
theorem margin : BoxMargin target := boxMargin_of_at marginAt (by decide +kernel)
theorem quad : BoxTrial.K6.QuadClaim floorAt 0 0 target := BoxTrial.K6.quadClaim_of_at marginAt (by decide +kernel)
theorem gain : BoxTrial.K6.GainClaim 40 target :=
  BoxTrial.K6.gainClaim_of_at (by norm_num) marginAt (by decide +kernel)
end BoxTrial.TQ15986Q32
