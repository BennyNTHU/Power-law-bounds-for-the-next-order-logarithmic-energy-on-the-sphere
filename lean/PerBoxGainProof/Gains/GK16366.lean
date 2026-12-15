import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK16366Kr
namespace BoxTrial.GK16366
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(158261128196307/281474976710656),(1272040610721517/2251799813685248),(1874623344892969/36028797018963968),(4998995586381251/72057594037927936),(1718404732818555/4503599627370496),(1874623344892969/4503599627370496)⟩
/-- archive line 16366: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK16366Kr.gain
end BoxTrial.GK16366
