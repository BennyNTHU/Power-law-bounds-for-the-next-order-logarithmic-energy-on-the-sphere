import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK11026Kr
namespace BoxTrial.GK11026
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(1182766833455603/2251799813685248),(148589802325833/281474976710656),(1874623344892969/36028797018963968),(4998995586381251/72057594037927936),(1054475631502295/2251799813685248),(8748242276167189/18014398509481984)⟩
/-- archive line 11026: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK11026Kr.gain
end BoxTrial.GK11026
