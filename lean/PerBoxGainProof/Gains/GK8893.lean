import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK8893Kr
namespace BoxTrial.GK8893
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(8747944449517513/18014398509481984),(549722320670375/1125899906842624),(1054475631502295/2251799813685248),(8748242276167189/18014398509481984),(1562186120744141/9007199254740992),(1874623344892969/9007199254740992)⟩
/-- archive line 8893: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK8893Kr.gain
end BoxTrial.GK8893
