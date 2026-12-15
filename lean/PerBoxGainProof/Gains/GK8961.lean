import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK8961Kr
namespace BoxTrial.GK8961
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(1105396226491811/2251799813685248),(8890782493142975/18014398509481984),(1874623344892969/4503599627370496),(2030841956967383/4503599627370496),(2030841956967383/9007199254740992),(8748242276167189/36028797018963968)⟩
/-- archive line 8961: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK8961Kr.gain
end BoxTrial.GK8961
