import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15789L101c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15789L101b
namespace BoxTrial.TL15789L101
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (cutBox (⟨(4826292696239387/9007199254740992),(302015267586903/562949953421312),(4998995586381251/1152921504606846976),(4998995586381251/576460752303423488),(4686558362232423/9007199254740992),(2362806507625513/4503599627370496)⟩ : Box) 0 (2414634244407459/4503599627370496) true) 1 (1874623344892969/288230376151711744) false) 2 (1176521422185431/2251799813685248) true)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
/-- per-box floor of this leaf (K4: staged quad 380453197e-15 rounded down) -/
def floorAt : ℚ := 19/50000000
theorem marginAt : BoxMarginAt target floorAt :=
  taylorMarginAt BoxTrial.P15789L101b.valid BoxTrial.P15789L101c.valid (s := sc) (by decide +kernel)
theorem margin : BoxMargin target := boxMargin_of_at marginAt (by decide +kernel)
theorem quad : BoxTrial.K6.QuadClaim floorAt 0 0 target := BoxTrial.K6.quadClaim_of_at marginAt (by decide +kernel)
theorem gain : BoxTrial.K6.GainClaim 40 target :=
  BoxTrial.K6.gainClaim_of_at (by norm_num) marginAt (by decide +kernel)
end BoxTrial.TL15789L101
