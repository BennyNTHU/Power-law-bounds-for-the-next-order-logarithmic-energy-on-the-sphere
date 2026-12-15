import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK10920Kr
namespace BoxTrial.GK10920
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(1170863663153481/2251799813685248),(588407624152271/1125899906842624),(1874623344892969/36028797018963968),(4998995586381251/72057594037927936),(4686558362232423/9007199254740992),(4842776974306837/9007199254740992)⟩
/-- archive line 10920: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK10920Kr.gain
end BoxTrial.GK10920
