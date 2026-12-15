import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK13449Kr
namespace BoxTrial.GK13449
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(4350165884154513/9007199254740992),(8747944449517513/18014398509481984),0,(4998995586381251/144115188075855872),(1405967508669727/2251799813685248),(742038407353467/1125899906842624)⟩
/-- archive line 13449: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK13449Kr.gain
end BoxTrial.GK13449
