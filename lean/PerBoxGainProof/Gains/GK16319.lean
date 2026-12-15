import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK16319Kr
namespace BoxTrial.GK16319
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(627092927634167/1125899906842624),(1260137440419395/2251799813685248),(4998995586381251/288230376151711744),(4998995586381251/144115188075855872),(1562186120744141/4503599627370496),(1718404732818555/4503599627370496)⟩
/-- archive line 16319: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK16319Kr.gain
end BoxTrial.GK16319
