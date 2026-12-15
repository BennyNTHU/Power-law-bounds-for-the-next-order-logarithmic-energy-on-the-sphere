import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK7729Kr
namespace BoxTrial.GK7729
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(4135908818716319/9007199254740992),(4159715159320563/9007199254740992),(1054475631502295/2251799813685248),(8748242276167189/18014398509481984),(8748242276167189/36028797018963968),(4998995586381251/18014398509481984)⟩
/-- archive line 7729: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK7729Kr.gain
end BoxTrial.GK7729
