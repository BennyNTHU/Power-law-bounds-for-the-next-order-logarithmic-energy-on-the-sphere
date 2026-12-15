import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK16504Kr
namespace BoxTrial.GK16504
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(627092927634167/1125899906842624),(1260137440419395/2251799813685248),(4998995586381251/144115188075855872),(1874623344892969/36028797018963968),(1874623344892969/4503599627370496),(111/256)⟩
/-- archive line 16504: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK16504Kr.gain
end BoxTrial.GK16504
