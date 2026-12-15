import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK11782Kr
namespace BoxTrial.GK11782
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(1170863663153481/2251799813685248),(588407624152271/1125899906842624),(4998995586381251/36028797018963968),(1405967508669727/9007199254740992),(1874623344892969/4503599627370496),(2030841956967383/4503599627370496)⟩
/-- archive line 11782: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK11782Kr.gain
end BoxTrial.GK11782
