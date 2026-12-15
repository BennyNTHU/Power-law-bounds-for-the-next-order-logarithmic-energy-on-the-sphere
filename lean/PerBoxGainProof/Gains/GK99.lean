import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK99Kr
namespace BoxTrial.GK99
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(5843570895799779/18014398509481984),(47140793911201/140737488355328),0,(4998995586381251/72057594037927936),(1874623344892969/4503599627370496),(8748242276167189/18014398509481984)⟩
/-- archive line 99: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK99Kr.gain
end BoxTrial.GK99
