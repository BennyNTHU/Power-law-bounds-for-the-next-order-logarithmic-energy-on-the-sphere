import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK8002Kr
namespace BoxTrial.GK8002
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(8414655681058101/18014398509481984),(2115567090566647/4503599627370496),(2030841956967383/4503599627370496),(1054475631502295/2251799813685248),(8748242276167189/36028797018963968),(4998995586381251/18014398509481984)⟩
/-- archive line 8002: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK8002Kr.gain
end BoxTrial.GK8002
