import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK8814Kr
namespace BoxTrial.GK8814
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(4326359543550269/9007199254740992),(4350165884154513/9007199254740992),(4530339750158009/9007199254740992),(4686558362232423/9007199254740992),(4998995586381251/36028797018963968),(1562186120744141/9007199254740992)⟩
/-- archive line 8814: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK8814Kr.gain
end BoxTrial.GK8814
