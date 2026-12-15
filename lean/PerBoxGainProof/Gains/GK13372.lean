import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK13372Kr
namespace BoxTrial.GK13372
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(8605106405892051/18014398509481984),(4350165884154513/9007199254740992),0,(4998995586381251/144115188075855872),(1405967508669727/2251799813685248),(742038407353467/1125899906842624)⟩
/-- archive line 13372: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK13372Kr.gain
end BoxTrial.GK13372
