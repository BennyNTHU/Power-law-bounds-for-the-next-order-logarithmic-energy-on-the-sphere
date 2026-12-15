import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK11042Kr
namespace BoxTrial.GK11042
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(1194670003757725/2251799813685248),(600310794454393/1125899906842624),(4998995586381251/288230376151711744),(4998995586381251/144115188075855872),(1874623344892969/4503599627370496),(111/256)⟩
/-- archive line 11042: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK11042Kr.gain
end BoxTrial.GK11042
