import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK107Kr
namespace BoxTrial.GK107
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(47140793911201/140737488355328),(3112236172733839/9007199254740992),(4998995586381251/72057594037927936),(4998995586381251/36028797018963968),(1874623344892969/4503599627370496),(8748242276167189/18014398509481984)⟩
/-- archive line 107: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK107Kr.gain
end BoxTrial.GK107
