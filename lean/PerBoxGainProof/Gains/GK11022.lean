import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK11022Kr
namespace BoxTrial.GK11022
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(1182766833455603/2251799813685248),(148589802325833/281474976710656),(4998995586381251/144115188075855872),(1874623344892969/36028797018963968),(2030841956967383/4503599627370496),(1054475631502295/2251799813685248)⟩
/-- archive line 11022: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK11022Kr.gain
end BoxTrial.GK11022
