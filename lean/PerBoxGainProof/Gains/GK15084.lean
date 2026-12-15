import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK15084Kr
namespace BoxTrial.GK15084
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(2460759029328181/4503599627370496),(2472662199630303/4503599627370496),(1874623344892969/18014398509481984),(8748242276167189/72057594037927936),(1718404732818555/4503599627370496),(898257019427881/2251799813685248)⟩
/-- archive line 15084: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK15084Kr.gain
end BoxTrial.GK15084
