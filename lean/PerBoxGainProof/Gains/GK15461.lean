import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK15461Kr
namespace BoxTrial.GK15461
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(76712732630535/140737488355328),(2460759029328181/4503599627370496),(4998995586381251/288230376151711744),(4998995586381251/144115188075855872),(4296011832046387/9007199254740992),(8748242276167189/18014398509481984)⟩
/-- archive line 15461: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK15461Kr.gain
end BoxTrial.GK15461
