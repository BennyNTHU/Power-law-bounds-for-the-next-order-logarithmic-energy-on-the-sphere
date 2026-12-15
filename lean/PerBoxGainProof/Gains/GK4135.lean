import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK4135Kr
namespace BoxTrial.GK4135
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(252542716018709/562949953421312),(1016122449225897/2251799813685248),(1054475631502295/2251799813685248),(8748242276167189/18014398509481984),(1562186120744141/9007199254740992),(1874623344892969/9007199254740992)⟩
/-- archive line 4135: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK4135Kr.gain
end BoxTrial.GK4135
