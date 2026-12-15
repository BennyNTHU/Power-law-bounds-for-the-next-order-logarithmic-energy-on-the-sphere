import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK8917Kr
namespace BoxTrial.GK8917
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(549722320670375/1125899906842624),(1105396226491811/2251799813685248),(1054475631502295/2251799813685248),(8748242276167189/18014398509481984),(1562186120744141/9007199254740992),(1874623344892969/9007199254740992)⟩
/-- archive line 8917: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK8917Kr.gain
end BoxTrial.GK8917
