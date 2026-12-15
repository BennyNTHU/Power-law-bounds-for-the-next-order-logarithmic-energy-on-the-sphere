import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK8134Kr
namespace BoxTrial.GK8134
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(4159715159320563/9007199254740992),(4183521499924807/9007199254740992),(8748242276167189/18014398509481984),(4530339750158009/9007199254740992),(8748242276167189/36028797018963968),(4686558362232423/18014398509481984)⟩
/-- archive line 8134: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK8134Kr.gain
end BoxTrial.GK8134
