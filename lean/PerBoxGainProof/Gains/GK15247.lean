import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK15247Kr
namespace BoxTrial.GK15247
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(607750275893219/1125899906842624),(2436952688723937/4503599627370496),(4998995586381251/576460752303423488),(4998995586381251/288230376151711744),(4296011832046387/9007199254740992),(8748242276167189/18014398509481984)⟩
/-- archive line 15247: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK15247Kr.gain
end BoxTrial.GK15247
