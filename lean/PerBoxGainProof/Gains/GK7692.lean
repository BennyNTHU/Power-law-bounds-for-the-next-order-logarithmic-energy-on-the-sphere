import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK7692Kr
namespace BoxTrial.GK7692
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(1016122449225897/2251799813685248),(511037017188479/1125899906842624),(1054475631502295/2251799813685248),(8748242276167189/18014398509481984),(1874623344892969/9007199254740992),(8748242276167189/36028797018963968)⟩
/-- archive line 7692: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK7692Kr.gain
end BoxTrial.GK7692
