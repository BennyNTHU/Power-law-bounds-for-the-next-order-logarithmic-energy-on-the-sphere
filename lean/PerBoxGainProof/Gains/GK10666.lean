import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK10666Kr
namespace BoxTrial.GK10666
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(1182766833455603/2251799813685248),(148589802325833/281474976710656),(1874623344892969/18014398509481984),(8748242276167189/72057594037927936),(1718404732818555/4503599627370496),(1874623344892969/4503599627370496)⟩
/-- archive line 10666: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK10666Kr.gain
end BoxTrial.GK10666
