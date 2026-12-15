import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK8009Kr
namespace BoxTrial.GK8009
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(2115567090566647/4503599627370496),(2127470260868769/4503599627370496),(1054475631502295/2251799813685248),(8748242276167189/18014398509481984),(8748242276167189/36028797018963968),(4686558362232423/18014398509481984)⟩
/-- archive line 8009: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK8009Kr.gain
end BoxTrial.GK8009
