import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK16333Kr
namespace BoxTrial.GK16333
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(627092927634167/1125899906842624),(1260137440419395/2251799813685248),(4998995586381251/144115188075855872),(1874623344892969/36028797018963968),(1562186120744141/4503599627370496),(1718404732818555/4503599627370496)⟩
/-- archive line 16333: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK16333Kr.gain
end BoxTrial.GK16333
