import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11404Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11404Q32b
namespace BoxTrial.TQ11404Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(1194670003757725/2251799813685248),(2395291592666511/4503599627370496),(4998995586381251/144115188075855872),(1874623344892969/36028797018963968),(2226115222060401/4503599627370496),(4530339750158009/9007199254740992)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
/-- per-box floor (K4: staged quad 22155569269e-15 rounded down) -/
def floorAt : ℚ := 11/500000
theorem marginAt : BoxMarginAt target floorAt :=
  taylorMarginAt BoxTrial.P11404Q32b.valid BoxTrial.P11404Q32c.valid (s := sc) (by decide +kernel)
theorem margin : BoxMargin target := boxMargin_of_at marginAt (by decide +kernel)
theorem quad : BoxTrial.K6.QuadClaim floorAt 0 0 target := BoxTrial.K6.quadClaim_of_at marginAt (by decide +kernel)
theorem gain : BoxTrial.K6.GainClaim 40 target :=
  BoxTrial.K6.gainClaim_of_at (by norm_num) marginAt (by decide +kernel)
end BoxTrial.TQ11404Q32
