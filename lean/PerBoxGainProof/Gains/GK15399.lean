import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK15399Kr
namespace BoxTrial.GK15399
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(2436952688723937/4503599627370496),(1221452136937499/2251799813685248),0,(4998995586381251/576460752303423488),(4296011832046387/9007199254740992),(8748242276167189/18014398509481984)⟩
/-- archive line 15399: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK15399Kr.gain
end BoxTrial.GK15399
