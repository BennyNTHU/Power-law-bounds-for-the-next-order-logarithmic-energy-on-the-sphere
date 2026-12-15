import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK13800Kr
namespace BoxTrial.GK13800
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(2371485252062267/4503599627370496),(148589802325833/281474976710656),0,(4998995586381251/288230376151711744),(4998995586381251/9007199254740992),(2538552446209229/4503599627370496)⟩
/-- archive line 13800: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK13800Kr.gain
end BoxTrial.GK13800
