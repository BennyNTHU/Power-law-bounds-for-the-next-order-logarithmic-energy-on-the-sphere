import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK10876Kr
namespace BoxTrial.GK10876
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(1170863663153481/2251799813685248),(588407624152271/1125899906842624),0,(4998995586381251/144115188075855872),(8748242276167189/18014398509481984),(4530339750158009/9007199254740992)⟩
/-- archive line 10876: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK10876Kr.gain
end BoxTrial.GK10876
