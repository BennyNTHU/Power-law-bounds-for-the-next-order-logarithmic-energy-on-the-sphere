import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15838L01000c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15838L01000b
namespace BoxTrial.TL15838L01000
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (cutBox (cutBox (cutBox (⟨(4839683762829273/9007199254740992),(2420585829558519/4503599627370496),0,(4998995586381251/2305843009213693952),(4686558362232423/9007199254740992),(1176521422185431/2251799813685248)⟩ : Box) 1 (4998995586381251/4611686018427387904) false) 2 (2348161012743537/4503599627370496) true) 0 (1210106927743289/2251799813685248) false) 1 (4998995586381251/9223372036854775808) false) 2 (4701203857114399/9007199254740992) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
/-- per-box floor of this leaf (K4: staged quad 11721344e-15 rounded down) -/
def floorAt : ℚ := 11/1000000000
theorem marginAt : BoxMarginAt target floorAt :=
  taylorMarginAt BoxTrial.P15838L01000b.valid BoxTrial.P15838L01000c.valid (s := sc) (by decide +kernel)
theorem margin : BoxMargin target := boxMargin_of_at marginAt (by decide +kernel)
theorem quad : BoxTrial.K6.QuadClaim floorAt 0 0 target := BoxTrial.K6.quadClaim_of_at marginAt (by decide +kernel)
theorem gain : BoxTrial.K6.GainClaim 40 target :=
  BoxTrial.K6.gainClaim_of_at (by norm_num) marginAt (by decide +kernel)
end BoxTrial.TL15838L01000
