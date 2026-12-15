import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK8738Kr
namespace BoxTrial.GK8738
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(8605106405892051/18014398509481984),(4326359543550269/9007199254740992),(1874623344892969/4503599627370496),(2030841956967383/4503599627370496),(4686558362232423/18014398509481984),(4998995586381251/18014398509481984)⟩
/-- archive line 8738: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK8738Kr.gain
end BoxTrial.GK8738
