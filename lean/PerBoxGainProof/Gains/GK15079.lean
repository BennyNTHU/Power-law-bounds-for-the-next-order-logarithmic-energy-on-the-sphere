import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK15079Kr
namespace BoxTrial.GK15079
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(2472662199630303/4503599627370496),(4969130739864849/9007199254740992),(1874623344892969/18014398509481984),(8748242276167189/72057594037927936),(1562186120744141/4503599627370496),(1718404732818555/4503599627370496)⟩
/-- archive line 15079: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK15079Kr.gain
end BoxTrial.GK15079
