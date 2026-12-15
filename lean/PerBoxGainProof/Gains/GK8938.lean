import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK8938Kr
namespace BoxTrial.GK8938
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(8747944449517513/18014398509481984),(549722320670375/1125899906842624),(1874623344892969/4503599627370496),(2030841956967383/4503599627370496),(8748242276167189/36028797018963968),(4686558362232423/18014398509481984)⟩
/-- archive line 8938: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK8938Kr.gain
end BoxTrial.GK8938
