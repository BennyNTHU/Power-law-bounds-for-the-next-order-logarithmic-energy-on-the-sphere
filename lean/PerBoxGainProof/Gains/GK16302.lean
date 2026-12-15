import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK16302Kr
namespace BoxTrial.GK16302
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(1260137440419395/2251799813685248),(158261128196307/281474976710656),0,(4998995586381251/144115188075855872),(1405967508669727/4503599627370496),(1562186120744141/4503599627370496)⟩
/-- archive line 16302: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK16302Kr.gain
end BoxTrial.GK16302
