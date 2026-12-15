import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK10560Kr
namespace BoxTrial.GK10560
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(4635841971405437/9007199254740992),(1170863663153481/2251799813685248),(4998995586381251/72057594037927936),(1874623344892969/18014398509481984),(1718404732818555/4503599627370496),(1874623344892969/4503599627370496)⟩
/-- archive line 10560: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK10560Kr.gain
end BoxTrial.GK10560
