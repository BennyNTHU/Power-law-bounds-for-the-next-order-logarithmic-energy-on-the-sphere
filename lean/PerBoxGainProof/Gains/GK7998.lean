import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK7998Kr
namespace BoxTrial.GK7998
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(2115567090566647/4503599627370496),(2127470260868769/4503599627370496),(1054475631502295/2251799813685248),(8748242276167189/18014398509481984),(1874623344892969/9007199254740992),(2030841956967383/9007199254740992)⟩
/-- archive line 7998: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK7998Kr.gain
end BoxTrial.GK7998
