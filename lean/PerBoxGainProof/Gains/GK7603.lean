import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK7603Kr
namespace BoxTrial.GK7603
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(2115567090566647/4503599627370496),(2127470260868769/4503599627370496),(2030841956967383/4503599627370496),(8748242276167189/18014398509481984),(1874623344892969/18014398509481984),(4998995586381251/36028797018963968)⟩
/-- archive line 7603: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK7603Kr.gain
end BoxTrial.GK7603
