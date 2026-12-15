import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK8786Kr
namespace BoxTrial.GK8786
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(2127470260868769/4503599627370496),(2139373431170891/4503599627370496),(4686558362232423/9007199254740992),(4842776974306837/9007199254740992),(1405967508669727/9007199254740992),(1562186120744141/9007199254740992)⟩
/-- archive line 8786: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK8786Kr.gain
end BoxTrial.GK8786
