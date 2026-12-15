import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK7901Kr
namespace BoxTrial.GK7901
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(4159715159320563/9007199254740992),(4183521499924807/9007199254740992),(2030841956967383/4503599627370496),(1054475631502295/2251799813685248),(4998995586381251/36028797018963968),(1562186120744141/9007199254740992)⟩
/-- archive line 7901: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK7901Kr.gain
end BoxTrial.GK7901
