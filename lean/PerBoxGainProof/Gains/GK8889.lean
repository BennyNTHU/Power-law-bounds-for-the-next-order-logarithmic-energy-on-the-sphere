import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK8889Kr
namespace BoxTrial.GK8889
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(4350165884154513/9007199254740992),(8747944449517513/18014398509481984),(2030841956967383/4503599627370496),(1054475631502295/2251799813685248),(1562186120744141/9007199254740992),(1874623344892969/9007199254740992)⟩
/-- archive line 8889: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK8889Kr.gain
end BoxTrial.GK8889
