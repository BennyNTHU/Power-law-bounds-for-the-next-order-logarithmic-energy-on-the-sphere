import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK11656Kr
namespace BoxTrial.GK11656
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(148589802325833/281474976710656),(1194670003757725/2251799813685248),(4998995586381251/36028797018963968),(1562186120744141/9007199254740992),(1562186120744141/4503599627370496),(1718404732818555/4503599627370496)⟩
/-- archive line 11656: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK11656Kr.gain
end BoxTrial.GK11656
