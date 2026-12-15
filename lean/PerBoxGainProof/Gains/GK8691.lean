import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK8691Kr
namespace BoxTrial.GK8691
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(2127470260868769/4503599627370496),(2139373431170891/4503599627370496),(1874623344892969/4503599627370496),(2030841956967383/4503599627370496),(1874623344892969/9007199254740992),(2030841956967383/9007199254740992)⟩
/-- archive line 8691: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK8691Kr.gain
end BoxTrial.GK8691
