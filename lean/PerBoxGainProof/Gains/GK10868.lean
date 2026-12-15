import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK10868Kr
namespace BoxTrial.GK10868
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(291228019500605/562949953421312),(1170863663153481/2251799813685248),(4998995586381251/144115188075855872),(1874623344892969/36028797018963968),(4842776974306837/9007199254740992),(4998995586381251/9007199254740992)⟩
/-- archive line 10868: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK10868Kr.gain
end BoxTrial.GK10868
