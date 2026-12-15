import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK8651Kr
namespace BoxTrial.GK8651
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(2139373431170891/4503599627370496),(8605106405892051/18014398509481984),(1054475631502295/2251799813685248),(8748242276167189/18014398509481984),(4998995586381251/36028797018963968),(1562186120744141/9007199254740992)⟩
/-- archive line 8651: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK8651Kr.gain
end BoxTrial.GK8651
