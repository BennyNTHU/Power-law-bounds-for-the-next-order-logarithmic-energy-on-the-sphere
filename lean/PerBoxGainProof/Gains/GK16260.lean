import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK16260Kr
namespace BoxTrial.GK16260
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(4969130739864849/9007199254740992),(1248234270117273/2251799813685248),(4998995586381251/36028797018963968),(1405967508669727/9007199254740992),(1405967508669727/4503599627370496),(1562186120744141/4503599627370496)⟩
/-- archive line 16260: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK16260Kr.gain
end BoxTrial.GK16260
