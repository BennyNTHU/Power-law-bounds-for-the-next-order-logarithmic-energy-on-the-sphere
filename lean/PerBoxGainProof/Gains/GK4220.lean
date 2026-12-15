import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK4220Kr
namespace BoxTrial.GK4220
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(8033754231390201/18014398509481984),(252542716018709/562949953421312),(4530339750158009/9007199254740992),(4686558362232423/9007199254740992),(2030841956967383/9007199254740992),(8748242276167189/36028797018963968)⟩
/-- archive line 4220: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK4220Kr.gain
end BoxTrial.GK4220
