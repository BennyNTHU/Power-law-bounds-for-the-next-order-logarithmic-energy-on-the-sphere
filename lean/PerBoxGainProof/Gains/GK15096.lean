import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK15096Kr
namespace BoxTrial.GK15096
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(1248234270117273/2251799813685248),(627092927634167/1125899906842624),(1562186120744141/18014398509481984),(1874623344892969/18014398509481984),(1562186120744141/4503599627370496),(1718404732818555/4503599627370496)⟩
/-- archive line 15096: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK15096Kr.gain
end BoxTrial.GK15096
