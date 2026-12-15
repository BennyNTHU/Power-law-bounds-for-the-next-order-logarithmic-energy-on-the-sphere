import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK140K0
import PerBoxGainProof.Gains.TK140K1
namespace BoxTrial.GK140
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(3112236172733839/9007199254740992),(1603730767575407/4503599627370496),0,(4998995586381251/72057594037927936),(4998995586381251/18014398509481984),(1874623344892969/4503599627370496)⟩
/-- archive line 140: join of 2 tk leaf gain claims -/
theorem gain : GainClaim 40 target := (gainClaim_join 2 (12497488965953127/36028797018963968) BoxTrial.TK140K0.gain BoxTrial.TK140K1.gain)
end BoxTrial.GK140
