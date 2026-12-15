import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15890L011c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15890L011b
namespace BoxTrial.TL15890L011
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (cutBox (⟨(4839683762829273/9007199254740992),(2420027868450607/4503599627370496),0,(4998995586381251/9223372036854775808),(2355483760184525/4503599627370496),(4715849351996375/9007199254740992)⟩ : Box) 1 (4998995586381251/18446744073709551616) false) 2 (589176054522839/1125899906842624) true) 0 (1209967437466311/2251799813685248) true)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
/-- per-box floor of this leaf (K4: staged quad 907562e-15 rounded down) -/
def floorAt : ℚ := 9/10000000000
theorem marginAt : BoxMarginAt target floorAt :=
  taylorMarginAt BoxTrial.P15890L011b.valid BoxTrial.P15890L011c.valid (s := sc) (by decide +kernel)
theorem margin : BoxMargin target := boxMargin_of_at marginAt (by decide +kernel)
theorem quad : BoxTrial.K6.QuadClaim floorAt 0 0 target := BoxTrial.K6.quadClaim_of_at marginAt (by decide +kernel)
theorem gain : BoxTrial.K6.GainClaim 40 target :=
  BoxTrial.K6.gainClaim_of_at (by norm_num) marginAt (by decide +kernel)
end BoxTrial.TL15890L011
