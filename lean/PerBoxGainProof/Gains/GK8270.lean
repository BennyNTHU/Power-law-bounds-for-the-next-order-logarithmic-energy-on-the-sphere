import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK8270Kr
namespace BoxTrial.GK8270
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(2127470260868769/4503599627370496),(8605106405892051/18014398509481984),(1718404732818555/4503599627370496),(1874623344892969/4503599627370496),(1562186120744141/9007199254740992),(1874623344892969/9007199254740992)⟩
/-- archive line 8270: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK8270Kr.gain
end BoxTrial.GK8270
