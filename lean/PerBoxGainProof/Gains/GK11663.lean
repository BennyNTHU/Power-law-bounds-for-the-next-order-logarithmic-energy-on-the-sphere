import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK11663Kr
namespace BoxTrial.GK11663
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(148589802325833/281474976710656),(1194670003757725/2251799813685248),(1405967508669727/9007199254740992),(1562186120744141/9007199254740992),(1718404732818555/4503599627370496),(1874623344892969/4503599627370496)⟩
/-- archive line 11663: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK11663Kr.gain
end BoxTrial.GK11663
