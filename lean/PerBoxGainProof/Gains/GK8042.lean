import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK8042Kr
namespace BoxTrial.GK8042
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(4183521499924807/9007199254740992),(8414655681058101/18014398509481984),(4686558362232423/9007199254740992),(4842776974306837/9007199254740992),(4998995586381251/36028797018963968),(1405967508669727/9007199254740992)⟩
/-- archive line 8042: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK8042Kr.gain
end BoxTrial.GK8042
