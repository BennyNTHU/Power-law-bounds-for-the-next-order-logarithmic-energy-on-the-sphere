import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK13470Kr
namespace BoxTrial.GK13470
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(549722320670375/1125899906842624),(1105396226491811/2251799813685248),(4998995586381251/288230376151711744),(4998995586381251/144115188075855872),(1405967508669727/2251799813685248),(742038407353467/1125899906842624)⟩
/-- archive line 13470: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK13470Kr.gain
end BoxTrial.GK13470
