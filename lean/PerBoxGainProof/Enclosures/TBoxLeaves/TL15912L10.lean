import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15912L10c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15912L10b
namespace BoxTrial.TL15912L10
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (⟨(1211780811067025/2251799813685248),(2425049518421815/4503599627370496),0,(4998995586381251/1152921504606846976),(4686558362232423/9007199254740992),(2362806507625513/4503599627370496)⟩ : Box) 1 (4998995586381251/2305843009213693952) true) 2 (1176521422185431/2251799813685248) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
/-- per-box floor of this leaf (K4: staged quad 305676112e-15 rounded down) -/
def floorAt : ℚ := 3/10000000
theorem marginAt : BoxMarginAt target floorAt :=
  taylorMarginAt BoxTrial.P15912L10b.valid BoxTrial.P15912L10c.valid (s := sc) (by decide +kernel)
theorem margin : BoxMargin target := boxMargin_of_at marginAt (by decide +kernel)
theorem quad : BoxTrial.K6.QuadClaim floorAt 0 0 target := BoxTrial.K6.quadClaim_of_at marginAt (by decide +kernel)
theorem gain : BoxTrial.K6.GainClaim 40 target :=
  BoxTrial.K6.gainClaim_of_at (by norm_num) marginAt (by decide +kernel)
end BoxTrial.TL15912L10
