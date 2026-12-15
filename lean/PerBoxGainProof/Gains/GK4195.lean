import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK4195Kr
namespace BoxTrial.GK4195
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(3993070775090857/9007199254740992),(8033754231390201/18014398509481984),(8748242276167189/18014398509481984),(4530339750158009/9007199254740992),(1874623344892969/9007199254740992),(8748242276167189/36028797018963968)⟩
/-- archive line 4195: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK4195Kr.gain
end BoxTrial.GK4195
