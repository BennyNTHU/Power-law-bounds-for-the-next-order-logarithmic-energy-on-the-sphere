import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK8302Kr
namespace BoxTrial.GK8302
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(2139373431170891/4503599627370496),(8605106405892051/18014398509481984),(1718404732818555/4503599627370496),(1874623344892969/4503599627370496),(1874623344892969/9007199254740992),(8748242276167189/36028797018963968)⟩
/-- archive line 8302: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK8302Kr.gain
end BoxTrial.GK8302
