import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK13433Kr
namespace BoxTrial.GK13433
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(1105396226491811/2251799813685248),(8890782493142975/18014398509481984),(4998995586381251/72057594037927936),(1874623344892969/18014398509481984),(4998995586381251/9007199254740992),(165982275329065/281474976710656)⟩
/-- archive line 13433: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK13433Kr.gain
end BoxTrial.GK13433
