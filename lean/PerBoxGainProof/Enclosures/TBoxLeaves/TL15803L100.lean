import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15803L100c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15803L100b
namespace BoxTrial.TL15803L100
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (cutBox (⟨(4836707970253743/9007199254740992),(1209548966635377/2251799813685248),0,(4998995586381251/2305843009213693952),(1176521422185431/2251799813685248),(4715849351996375/9007199254740992)⟩ : Box) 0 (2418725959198813/4503599627370496) true) 1 (4998995586381251/4611686018427387904) false) 2 (2355483760184525/4503599627370496) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
/-- per-box floor of this leaf (K4: staged quad 13943557e-15 rounded down) -/
def floorAt : ℚ := 13/1000000000
theorem marginAt : BoxMarginAt target floorAt :=
  taylorMarginAt BoxTrial.P15803L100b.valid BoxTrial.P15803L100c.valid (s := sc) (by decide +kernel)
theorem margin : BoxMargin target := boxMargin_of_at marginAt (by decide +kernel)
theorem quad : BoxTrial.K6.QuadClaim floorAt 0 0 target := BoxTrial.K6.quadClaim_of_at marginAt (by decide +kernel)
theorem gain : BoxTrial.K6.GainClaim 40 target :=
  BoxTrial.K6.gainClaim_of_at (by norm_num) marginAt (by decide +kernel)
end BoxTrial.TL15803L100
