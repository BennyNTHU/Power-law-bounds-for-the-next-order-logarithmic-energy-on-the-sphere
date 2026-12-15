import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK14813Kr
namespace BoxTrial.GK14813
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(2436952688723937/4503599627370496),(2460759029328181/4503599627370496),(1874623344892969/18014398509481984),(4998995586381251/36028797018963968),(4998995586381251/18014398509481984),(1405967508669727/4503599627370496)⟩
/-- archive line 14813: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK14813Kr.gain
end BoxTrial.GK14813
