import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15794L010c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15794L010b
namespace BoxTrial.TL15794L010
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (cutBox (⟨(302015267586903/562949953421312),(2417610036982989/4503599627370496),0,(4998995586381251/1152921504606846976),(4686558362232423/9007199254740992),(2362806507625513/4503599627370496)⟩ : Box) 1 (4998995586381251/2305843009213693952) false) 2 (1176521422185431/2251799813685248) true) 0 (4833732177678213/9007199254740992) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
/-- per-box floor of this leaf (K4: staged quad 178785567e-15 rounded down) -/
def floorAt : ℚ := 17/100000000
theorem marginAt : BoxMarginAt target floorAt :=
  taylorMarginAt BoxTrial.P15794L010b.valid BoxTrial.P15794L010c.valid (s := sc) (by decide +kernel)
theorem margin : BoxMargin target := boxMargin_of_at marginAt (by decide +kernel)
theorem quad : BoxTrial.K6.QuadClaim floorAt 0 0 target := BoxTrial.K6.quadClaim_of_at marginAt (by decide +kernel)
theorem gain : BoxTrial.K6.GainClaim 40 target :=
  BoxTrial.K6.gainClaim_of_at (by norm_num) marginAt (by decide +kernel)
end BoxTrial.TL15794L010
