import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK7999Kr
namespace BoxTrial.GK7999
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(2115567090566647/4503599627370496),(2127470260868769/4503599627370496),(1054475631502295/2251799813685248),(8748242276167189/18014398509481984),(2030841956967383/9007199254740992),(8748242276167189/36028797018963968)⟩
/-- archive line 7999: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK7999Kr.gain
end BoxTrial.GK7999
