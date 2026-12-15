import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK8747Kr
namespace BoxTrial.GK8747
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(8605106405892051/18014398509481984),(4326359543550269/9007199254740992),(1054475631502295/2251799813685248),(8748242276167189/18014398509481984),(1874623344892969/9007199254740992),(2030841956967383/9007199254740992)⟩
/-- archive line 8747: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK8747Kr.gain
end BoxTrial.GK8747
