import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK2579Kr
namespace BoxTrial.GK2579
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(3112236172733839/9007199254740992),(6319697707884653/18014398509481984),(4998995586381251/18014398509481984),(1405967508669727/4503599627370496),(4998995586381251/9007199254740992),(165982275329065/281474976710656)⟩
/-- archive line 2579: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK2579Kr.gain
end BoxTrial.GK2579
