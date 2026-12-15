import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK10988Kr
namespace BoxTrial.GK10988
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(148589802325833/281474976710656),(1194670003757725/2251799813685248),0,(4998995586381251/288230376151711744),(111/256),(2030841956967383/4503599627370496)⟩
/-- archive line 10988: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK10988Kr.gain
end BoxTrial.GK10988
