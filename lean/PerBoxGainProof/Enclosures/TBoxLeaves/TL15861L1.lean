import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15861L1c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15861L1b
namespace BoxTrial.TL15861L1
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (⟨(1209827947189333/2251799813685248),(4839683762829273/9007199254740992),(4998995586381251/18446744073709551616),(4998995586381251/9223372036854775808),(2355483760184525/4503599627370496),(4715849351996375/9007199254740992)⟩ : Box) 2 (589176054522839/1125899906842624) true)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
/-- per-box floor of this leaf (K4: staged quad 368372e-15 rounded down) -/
def floorAt : ℚ := 9/25000000000
theorem marginAt : BoxMarginAt target floorAt :=
  taylorMarginAt BoxTrial.P15861L1b.valid BoxTrial.P15861L1c.valid (s := sc) (by decide +kernel)
theorem margin : BoxMargin target := boxMargin_of_at marginAt (by decide +kernel)
theorem quad : BoxTrial.K6.QuadClaim floorAt 0 0 target := BoxTrial.K6.quadClaim_of_at marginAt (by decide +kernel)
theorem gain : BoxTrial.K6.GainClaim 40 target :=
  BoxTrial.K6.gainClaim_of_at (by norm_num) marginAt (by decide +kernel)
end BoxTrial.TL15861L1
