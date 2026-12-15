import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK14899Kr
namespace BoxTrial.GK14899
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(2436952688723937/4503599627370496),(2448855859026059/4503599627370496),(1874623344892969/18014398509481984),(8748242276167189/72057594037927936),(898257019427881/2251799813685248),(1874623344892969/4503599627370496)⟩
/-- archive line 14899: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK14899Kr.gain
end BoxTrial.GK14899
