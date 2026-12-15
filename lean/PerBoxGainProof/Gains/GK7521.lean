import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK7521Kr
namespace BoxTrial.GK7521
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(8414655681058101/18014398509481984),(2127470260868769/4503599627370496),(1718404732818555/4503599627370496),(1874623344892969/4503599627370496),(1874623344892969/9007199254740992),(8748242276167189/36028797018963968)⟩
/-- archive line 7521: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK7521Kr.gain
end BoxTrial.GK7521
