import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK10839Kr
namespace BoxTrial.GK10839
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(291228019500605/562949953421312),(1170863663153481/2251799813685248),0,(4998995586381251/144115188075855872),(4530339750158009/9007199254740992),(4686558362232423/9007199254740992)⟩
/-- archive line 10839: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK10839Kr.gain
end BoxTrial.GK10839
