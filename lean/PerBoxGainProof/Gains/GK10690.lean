import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK10690Kr
namespace BoxTrial.GK10690
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(600310794454393/1125899906842624),(4826292696239387/9007199254740992),(8748242276167189/72057594037927936),(4998995586381251/36028797018963968),(1562186120744141/4503599627370496),(1718404732818555/4503599627370496)⟩
/-- archive line 10690: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK10690Kr.gain
end BoxTrial.GK10690
