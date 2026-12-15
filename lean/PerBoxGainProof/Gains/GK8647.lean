import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK8647Kr
namespace BoxTrial.GK8647
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(2127470260868769/4503599627370496),(2139373431170891/4503599627370496),(2030841956967383/4503599627370496),(1054475631502295/2251799813685248),(4998995586381251/36028797018963968),(1562186120744141/9007199254740992)⟩
/-- archive line 8647: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK8647Kr.gain
end BoxTrial.GK8647
