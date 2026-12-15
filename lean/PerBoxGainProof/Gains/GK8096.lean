import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK8096Kr
namespace BoxTrial.GK8096
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(2115567090566647/4503599627370496),(2127470260868769/4503599627370496),(4686558362232423/9007199254740992),(4842776974306837/9007199254740992),(1405967508669727/9007199254740992),(1562186120744141/9007199254740992)⟩
/-- archive line 8096: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK8096Kr.gain
end BoxTrial.GK8096
