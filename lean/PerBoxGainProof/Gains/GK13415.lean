import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK13415Kr
namespace BoxTrial.GK13415
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(1105396226491811/2251799813685248),(8890782493142975/18014398509481984),(4998995586381251/144115188075855872),(1874623344892969/36028797018963968),(165982275329065/281474976710656),(1405967508669727/2251799813685248)⟩
/-- archive line 13415: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK13415Kr.gain
end BoxTrial.GK13415
