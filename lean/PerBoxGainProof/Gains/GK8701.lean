import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK8701Kr
namespace BoxTrial.GK8701
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(2139373431170891/4503599627370496),(8605106405892051/18014398509481984),(1874623344892969/4503599627370496),(2030841956967383/4503599627370496),(8748242276167189/36028797018963968),(4686558362232423/18014398509481984)⟩
/-- archive line 8701: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK8701Kr.gain
end BoxTrial.GK8701
