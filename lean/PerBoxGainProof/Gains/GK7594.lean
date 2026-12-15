import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK7594Kr
namespace BoxTrial.GK7594
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(4183521499924807/9007199254740992),(8414655681058101/18014398509481984),(2030841956967383/4503599627370496),(8748242276167189/18014398509481984),(1874623344892969/18014398509481984),(4998995586381251/36028797018963968)⟩
/-- archive line 7594: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK7594Kr.gain
end BoxTrial.GK7594
