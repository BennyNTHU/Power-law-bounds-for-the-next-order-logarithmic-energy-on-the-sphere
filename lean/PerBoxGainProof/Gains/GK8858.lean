import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK8858Kr
namespace BoxTrial.GK8858
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(2139373431170891/4503599627370496),(8605106405892051/18014398509481984),(8748242276167189/18014398509481984),(4530339750158009/9007199254740992),(1874623344892969/9007199254740992),(2030841956967383/9007199254740992)⟩
/-- archive line 8858: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK8858Kr.gain
end BoxTrial.GK8858
