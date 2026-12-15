import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK10902Kr
namespace BoxTrial.GK10902
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(1170863663153481/2251799813685248),(588407624152271/1125899906842624),0,(4998995586381251/288230376151711744),(4686558362232423/9007199254740992),(4842776974306837/9007199254740992)⟩
/-- archive line 10902: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK10902Kr.gain
end BoxTrial.GK10902
